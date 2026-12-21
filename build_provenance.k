namespace build_provenance;

import std;
import .internal.build_provenance_core;

struct Provenance {
    ok:         bool = false,
    rc:         i64  = 0,
    slsa_level: i64  = 0,
}

inline fn provenance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_builder_or_subject_digest"; }
    if rc == 2 { return "unpinned_source_revision"; }
    return "unknown_error";
}

inline fn attest_build(builder_id: const u8[:], subject_digest: i64, pinned_src: bool, hermetic: bool, signed_builder: bool) -> Provenance {
    if builder_id.len == 0 || subject_digest <= 0 {
        return Provenance { ok: false, rc: 1, slsa_level: 0 };
    }
    if !pinned_src {
        return Provenance { ok: false, rc: 2, slsa_level: 0 };
    }
    let level = build_provenance_core::slsa_level(hermetic, signed_builder);
    return Provenance { ok: true, rc: 0, slsa_level: level };
}
