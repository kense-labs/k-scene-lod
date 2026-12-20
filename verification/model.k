import std;
import scene_lod from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let good:  i64[3] = [10, 50, 100];
    let dup:   i64[3] = [10, 10, 100];
    let dists: i64[4] = [-1, 5, 50, 120];
    for ti in 0..2 {
        for di in 0..4 {
            let d = dists[di];
            let res = if ti == 0 {
                scene_lod::select_level(good[..], d)
            } else {
                scene_lod::select_level(dup[..], d)
            };
            let exp = (ti == 0) && (d >= 0);
            let post = if exp {
                res.rc == 0 && res.level >= 0 && res.level <= 3
            } else {
                res.rc > 0 && res.max_level == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
