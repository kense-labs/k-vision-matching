import std;
import vision_matching from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let gal = [0, 15, 255];
    for md in -1..5 {
        for q_i in 0..2 {
            let q: i64 = if q_i == 0 { 0 } else { 3 }; // dist to 0 is 0 or 2
            let res = vision_matching::match_pairs(q, gal[..], md);
            let expected = md >= 0 && md <= 8;
            let bd: i64 = if q_i == 0 { 0 } else { 2 };
            let post = if expected {
                res.rc == 0 && res.best_dist == bd && res.matched == (bd <= md)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
