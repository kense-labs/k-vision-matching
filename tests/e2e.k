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

    let nom = vision_matching::match_pairs(3, gal[..], 0);
    assert(nom.ok && !nom.matched && nom.best_idx == -1 && nom.best_dist == 1);
    assert(vision_matching::matching_diagnostic(0) == "ok");
    print("E2E OK");
}
