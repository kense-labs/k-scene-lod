namespace scene_lod;

import std;
import .internal.scene_lod_core;

struct LodResult {
    ok:        bool = false,
    rc:        i64  = 0,
    level:     i64  = 0,
    max_level: i64  = 0,
}

inline fn lod_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_distance"; }
    if rc == 2 { return "empty_threshold_table"; }
    if rc == 3 { return "non_monotonic_lod_thresholds"; }
    return "unknown_error";
}

inline fn select_level(thresholds: const i64[:], dist: i64) -> LodResult {
    if dist < 0 {
        return LodResult { ok: false, rc: 1, .. };
    }
    if thresholds.len == 0 {
        return LodResult { ok: false, rc: 2, .. };
    }
    if thresholds[0] <= 0 {
        return LodResult { ok: false, rc: 3, .. };
    }
    for i in 1..thresholds.len {
        if thresholds[i] <= thresholds[i - 1] {
            return LodResult { ok: false, rc: 3, .. };
        }
    }
    let lv = scene_lod_core::pick_lod(thresholds, dist);
    return LodResult { ok: true, rc: 0, level: lv, max_level: thresholds.len };
}
