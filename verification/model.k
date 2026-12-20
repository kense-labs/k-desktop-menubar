import std;
import desktop_menubar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..2 {
        for mt_i in 0..2 {
            for cnt_i in 0..6 {
                let mt = if mt_i == 0 { 4 } else { 8 };
                let cnt = if cnt_i == 0 { -1 } else if cnt_i == 1 { 0 } else if cnt_i == 2 { 1 } else if cnt_i == 3 { 4 } else if cnt_i == 4 { 6 } else { 12 };
                var mb = desktop_menubar::MenuBar { window_open: op == 1, max_top: mt, top_count: 2, gen: 1 };
                let exp = op == 1 && cnt >= 1 && cnt <= mt;
                let r = desktop_menubar::set_menu(mb, cnt);
                let post = if exp {
                    r.rc == 0 && mb.top_count == cnt && mb.gen == 2
                } else {
                    r.rc > 0 && mb.top_count == 2 && mb.gen == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
