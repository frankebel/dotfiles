---
name: git
description: >-
  Git conventions.
  Use whenever writing a commit message or pull request, rebasing, tagging,
  or checking that a test fails without a fix.
---

# Git

`CONTRIBUTING.md` in the repository root wins where it conflicts with these rules.

## Baseline for a fix

- Take the baseline from the commit the branch started from,
  never from `HEAD` and never from `main`,
  when checking that a test fails without the fix:

  ```sh
  cp src/FILE.jl /tmp/FILE.jl
  git show "$(git merge-base main HEAD)":src/FILE.jl > src/FILE.jl
  # run the test, then
  cp /tmp/FILE.jl src/FILE.jl && diff -q src/FILE.jl /tmp/FILE.jl
  ```

  `HEAD` is the baseline only while the fix is unstaged,
  and silently becomes the fixed state once it is committed,
  which makes the check pass for the wrong reason.
  `main` moves on as other work merges,
  so it can carry changes to the same file.
  Copy the file instead of reaching for `git restore`,
  whose second call restores from the index
  and therefore destroys a fix that is not yet staged.

## Rebase and tags

- Set `GIT_SEQUENCE_EDITOR` and `GIT_EDITOR` when scripting `rebase -i`,
  and pass `-m` to `git tag`,
  which `tag.gpgsign` makes annotated and therefore editor-opening.
  `GIT_EDITOR=true` writes an empty message, which git rejects.
- Do not create backup tags or branches before a rebase:
  `ORIG_HEAD` and the reflog already hold the old state,
  and `rebase.updateRefs` would move a backup branch along with the rebase.

## Commit messages and pull requests

- Write a suggested commit message to `commit.md` in the repository root,
  and commit with `git commit -F commit.md`.
- Write a suggested pull request to `pr.md` in the repository root,
  laid out like a commit message:
  the title on the first line, a blank line, then the body.
  Open it with

  ```sh
  gh pr create --title "$(head -n 1 pr.md)" --body "$(tail -n +3 pr.md)"
  ```

- Never stage `commit.md` or `pr.md`.
  Trash `commit.md` after the commit and `pr.md` after the pull request is opened.
- Follow [Conventional Commits](https://www.conventionalcommits.org):
  `type(scope): subject`.
  In a Julia package, the scope is the submodule the change lives in,
  spelled like the module (`Solvers`, not `solvers`);
  leave it out for the top-level module,
  and never use a file name.
- Put code names (functions, types, variables, operators) in backticks,
  in commit headers and bodies alike:
  ``fix: handle empty input in `parse` ``.
- Write no Unicode super- or subscripts in commit messages:
  `4f5/2`, not `4f₅/₂`.
- Keep commits atomic: one logical change per commit.
- Say in the header what the change achieves, in at most 72 characters:
  `feat(cli): resume interrupted downloads`,
  not ``refactor(cli): replace `requests` with `httpx` ``.
  Name the mechanics only when behavior stays the same, as in a pure refactor.
- Explain in the body why the change was made:
  the problem, and why this solution when that is not obvious.
  Keep it to one or two sentences unless the reason needs more,
  and never restate what the diff already shows.
  Write the header only when it leaves no question open, as for a typo or a version update.
  The body serves a future reader of `git log`,
  not the reviewer of the current conversation.
  Leave out what belongs in the pull request or the changelog.
- Recheck the message against the whole diff when the scope of the change grows.
- Break commit and pull request bodies like Markdown:
  one sentence per line, broken at commas or phrase boundaries,
  never wrapped at a fixed column such as 72.
  Run the two checks of the markdown skill on the message file before committing.
- Title a pull request like a commit header.
  Keep its body short:
  one or two sentences on what was wrong or missing,
  then at most three bullets on what changed.
  Leave out what the commit list already shows,
  such as refactors, helper fixes, or benchmarks,
  unless a reviewer needs it to judge the change.
