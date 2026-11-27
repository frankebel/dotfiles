-- Preview a directory with priority:
-- readme
-- first image
-- eza listing
local M = {}

local IMAGE = {
  bmp = true,
  gif = true,
  jpeg = true,
  jpg = true,
  png = true,
  tif = true,
  tiff = true,
  webp = true,
}

local function find_readme(dir)
  for _, f in ipairs(fs.read_dir(dir, {}) or {}) do
    if not f.cha.is_dir and f.name:lower():find("^readme") then
      return dir:join(f.name)
    end
  end
end

local function first_image(dir)
  local image
  for _, f in ipairs(fs.read_dir(dir, {}) or {}) do
    local ext = (f.name:match("%.([^.]+)$") or ""):lower()
    if IMAGE[ext] and not f.cha.is_dir and f.name:sub(1, 1) ~= "." and (not image or f.name < image) then
      image = f.name
    end
  end
  return image and dir:join(image)
end

-- a command's colored stdout and stderr, or the error that kept it from starting
local function run(cmd, args)
  local out, err = Command(cmd):arg(args):output()
  return out and out.stdout .. out.stderr or tostring(err) .. "\n"
end

function M:peek(job)
  local dir = Url(job.file.path) -- not `job.file.url`: it carries the `search://` scheme in search results
  local readme = find_readme(dir)
  local text
  if readme then
    text = run("bat", { "--color=always", "--style=plain", "--tabs=2", tostring(readme) })
  else
    local image = first_image(dir)
    if image then
      local _, err = ya.image_show(image, job.area)
      return ya.preview_widget(job, err)
    end
    text = run("eza", { "--color=always", "--icons=always", "--group-directories-first", tostring(dir) })
  end
  ya.preview_widget(job, ui.Text.parse(text):area(job.area):wrap(ui.Wrap.YES):scroll(0, job.skip))
end

function M:seek(job)
  require("code"):seek(job)
end

return M
