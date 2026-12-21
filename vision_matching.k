namespace vision_matching;

import std;
import .internal.vision_matching_core;

struct MatchResult {
    ok:        bool = false,
    rc:        i64  = 0,
    matched:   bool = false,
    best_idx:  i64  = -1,
    best_dist: i64  = 0,
}

inline fn matching_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty gallery or invalid max_dist (0..8)";
}

inline fn match_pairs(query_desc: i64, gallery: const i64[:], max_dist: i64) -> MatchResult {
    if gallery.len < 1 || max_dist < 0 || max_dist > 8 {
        return MatchResult { ok: false, rc: 1, .. };
    }
    var best_i: i64 = 0;
    var best_d: i64 = 9;
    for i in 0..gallery.len {
        let d = vision_matching_core::hamming8(query_desc, gallery[i]);
        if d < best_d {
            best_d = d;
            best_i = i;
        }
    }
    if best_d <= max_dist {
        return MatchResult { ok: true, rc: 0, matched: true, best_idx: best_i, best_dist: best_d };
    }
    return MatchResult { ok: true, rc: 0, matched: false, best_idx: -1, best_dist: best_d };
}
