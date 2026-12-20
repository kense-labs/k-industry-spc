import std;
import industry_spc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sigs:  const i64[2] = [0, 10];
    let samps: const i64[8] = [60, 70, 85, 100, 115, 130, 135, 150];
    for si in 0..2 {
        for xi in 0..8 {
            let exp = sigs[si] > 0;
            let r = industry_spc::control_limits(100, sigs[si], samps[xi]);
            let win = samps[xi] >= 70 && samps[xi] <= 130;
            let post = if exp { r.rc == 0 && r.ucl == 130 && r.lcl == 70 && r.in_control == win } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
