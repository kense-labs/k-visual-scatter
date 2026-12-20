import std;
import visual_scatter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vp_i in 0..2 {
        for mx_i in 0..2 {
            for y_i in 0..3 {
                for w_i in 0..2 {
                    let vp = vp_i * 100;
                    let mx = if mx_i == 0 { 0 } else { 100 };
                    let y = if y_i == 0 { 0 } else if y_i == 1 { 25 } else { 100 };
                    let wt = if w_i == 0 { -1 } else { 5 };
                    let exp = vp > 0 && mx > 0 && wt >= 0;
                    let r = visual_scatter::place_points(50, y, 0, mx, 0, 100, wt, vp, vp);
                    let epy = vp - (y * vp) / 100;
                    let post = if exp {
                        r.rc == 0 && r.py == epy && r.px >= 0 && r.px <= vp && r.radius >= 2 && r.radius <= 24
                    } else {
                        r.rc == 1 && r.radius == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
