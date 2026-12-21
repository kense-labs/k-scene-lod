namespace scene_lod_core;

import std;

inline fn pick_lod(thresholds: const i64[:], dist: i64) -> i64 {
    for i in 0..thresholds.len {
        if dist < thresholds[i] {
            return i;
        }
    }
    return thresholds.len;
}
