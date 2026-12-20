import std;
import desktop_menubar from "..";

fn main() {
    var mb = desktop_menubar::MenuBar { window_open: true, max_top: 6, top_count: 0, gen: 0 };
    let r = desktop_menubar::set_menu(mb, 4);
    assert(r.ok && r.gen == 1 && r.top_count == 4);

    let ov = desktop_menubar::set_menu(mb, 10);
    assert(!ov.ok && ov.rc == 2 && mb.top_count == 4);
    assert(desktop_menubar::menubar_diagnostic(ov.rc) == "invalid_menubar_item_count");

    mb.window_open = false;
    let cl = desktop_menubar::set_menu(mb, 2);
    assert(!cl.ok && cl.rc == 1);
    assert(desktop_menubar::menubar_diagnostic(0) == "ok");
    assert(desktop_menubar::menubar_diagnostic(1) == "window_closed");
    assert(desktop_menubar::menubar_diagnostic(2) == "invalid_menubar_item_count");
    assert(desktop_menubar::menubar_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
