namespace build_provenance_core;

import std;

inline fn slsa_level(hermetic: bool, signed_builder: bool) -> i64 {
    if hermetic && signed_builder { return 3; }
    if signed_builder { return 2; }
    return 1;
}
