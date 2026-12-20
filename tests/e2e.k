import std;
import scene_lod from "..";

fn main() {
    let th: i64[3] = [10, 50, 100];
    let r = scene_lod::select_level(th[..], 45);
    assert(r.ok && r.level == 1 && r.max_level == 3);

    let dup: i64[3] = [10, 10, 100];
    let e = scene_lod::select_level(dup[..], 20);
    assert(!e.ok && e.rc == 3);
    assert(scene_lod::lod_diagnostic(e.rc) == "non_monotonic_lod_thresholds");
    print("E2E OK");
}
