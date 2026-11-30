# Global watcher: put the program status (OSC 7501) symbol of a kitty OS window
# in front of its title, for the hyprland/workspaces module of waybar.
from typing import Any

from kitty.boss import Boss
from kitty.fast_data_types import set_os_window_title
from kitty.program_status import combined_status_symbol
from kitty.window import Window

titles: dict[int, str] = {}  # the title this watcher set, per OS window


def on_tab_bar_dirty(boss: Boss, window: Window, data: dict[str, Any]) -> None:
    # called on every status, title, focus and window list change of the OS window
    tm = data['tab_manager']
    symbol = combined_status_symbol(w.program_status for tab in tm for w in tab)
    active = tm.active_window
    title = symbol + active.title if symbol and active is not None else ''
    if title != titles.get(tm.os_window_id, ''):  # skip unchanged titles, each one wakes waybar
        set_os_window_title(tm.os_window_id, title)  # '' restores kitty's own title
        titles[tm.os_window_id] = title
