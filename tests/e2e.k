import std;
import build_provenance from "..";

fn main() {
    let p3 = build_provenance::attest_build("kense-ci", 991, true, true, true);
    assert(p3.ok && p3.slsa_level == 3);
    let p1 = build_provenance::attest_build("local", 991, true, false, false);
    assert(p1.ok && p1.slsa_level == 1);

    let e = build_provenance::attest_build("kense-ci", 991, false, true, true);
    assert(!e.ok && e.rc == 2);
    assert(build_provenance::provenance_diagnostic(e.rc) == "unpinned_source_revision");
    print("E2E OK");
}
