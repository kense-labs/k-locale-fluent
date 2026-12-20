import std;
import locale_fluent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t_i in 0..4 {
        for a_i in 0..4 {
            let tmpl: const u8[:] = if t_i == 0 { "" } else if t_i == 1 { "hi {x" } else if t_i == 2 { "hi {u}!" } else { "ok" };
            let arg:  const u8[:] = if a_i == 0 { "A" } else if a_i == 1 { "Bob" } else if a_i == 2 { "" } else { "Kense" };
            let exp = t_i >= 2;
            let er = if t_i == 2 { 1 } else { 0 };
            let r = locale_fluent::format_pattern(tmpl, arg);
            let post = if exp {
                let elen = if t_i == 2 { 4 + arg.len } else { 2 };
                r.rc == 0 && r.interpolations == er && r.output.len == elen
            } else {
                r.rc > 0 && r.output.len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
