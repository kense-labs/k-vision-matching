namespace vision_matching_core;

import std;

inline fn hamming8(a: i64, b: i64) -> i64 {
    let x = (a ^ b) & 255;
    var c: i64 = 0;
    for bit in 0..8 {
        if ((x >> bit) & 1) != 0 { c += 1; }
    }
    return c;
}
