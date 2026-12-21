namespace desktop_menubar;

import std;
import .internal.desktop_menubar_core;

struct MenuBar {
    window_open: bool = true,
    max_top:     i64  = 8,
    top_count:   i64  = 0,
    gen:         i64  = 0,
}

struct MenuBarResult {
    ok:        bool = false,
    rc:        i64  = 0,
    gen:       i64  = 0,
    top_count: i64  = 0,
}

inline fn menubar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "window_closed"; }
    if rc == 2 { return "invalid_menubar_item_count"; }
    return "unknown_error";
}

inline fn set_menu(bar: MenuBar&, item_count: i64) -> MenuBarResult {
    if !bar.window_open {
        return MenuBarResult { ok: false, rc: 1, gen: bar.gen, top_count: bar.top_count };
    }
    if item_count <= 0 || item_count > bar.max_top {
        return MenuBarResult { ok: false, rc: 2, gen: bar.gen, top_count: bar.top_count };
    }
    bar.top_count = item_count;
    bar.gen = desktop_menubar_core::next_gen(bar.gen);
    return MenuBarResult { ok: true, rc: 0, gen: bar.gen, top_count: bar.top_count };
}
