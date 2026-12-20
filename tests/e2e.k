import std;
import vision_matching from "..";

fn main() {
    let gal = [0, 255, 7];
    let r = vision_matching::match_pairs(3, gal[..], 1);
    // hamming(3=0b11, 7=0b111) == 1
    assert(r.ok && r.matched && r.best_idx == 2 && r.best_dist == 1);

    let bad = vision_matching::match_pairs(3, gal[..], 9);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_matching::matching_diagnostic(bad.rc) == "empty gallery or invalid max_dist (0..8)");
    print("E2E OK");
}
