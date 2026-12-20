import std;
import build_provenance from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for bi in 0..2 {
        for dig in 0..2 {
            for pin in 0..2 {
                for herm in 0..2 {
                    for sig in 0..2 {
                        let bid = if bi == 1 { "ci" } else { "" };
                        let exp = bi == 1 && dig == 1 && pin == 1;
                        let want_lvl = if herm == 1 && sig == 1 { 3 } else if sig == 1 { 2 } else { 1 };
                        let r = build_provenance::attest_build(bid, dig * 7, pin == 1, herm == 1, sig == 1);
                        let post = if exp { r.rc == 0 && r.slsa_level == want_lvl } else { r.rc > 0 && r.slsa_level == 0 };
                        law(idx, exp, r.ok, post);
                        idx += 1;
                    }
                }
            }
        }
    }
}
