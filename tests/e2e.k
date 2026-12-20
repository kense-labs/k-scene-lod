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
    assert(scene_lod::lod_diagnostic(0) == "ok");
    assert(scene_lod::lod_diagnostic(1) == "negative_distance");
    assert(scene_lod::lod_diagnostic(2) == "empty_threshold_table");
    assert(scene_lod::lod_diagnostic(3) == "non_monotonic_lod_thresholds");
    assert(scene_lod::lod_diagnostic(99) == "unknown_error");
    let cov_r_1 = scene_lod::select_level(th[..], -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_emp: i64[0] = [];
    let cov_e2 = scene_lod::select_level(cov_emp[..], 10);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_z0: i64[2] = [0, 50];
    let cov_e3 = scene_lod::select_level(cov_z0[..], 10);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    let cov_far = scene_lod::select_level(th[..], 200);
    assert(cov_far.ok && cov_far.level == 3);
    print("E2E OK");
}
