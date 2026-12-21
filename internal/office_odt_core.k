namespace office_odt_core;

inline fn match_at(s: const u8[:], pos: i64, pat: const u8[:]) -> bool {
    if pos + pat.len > s.len { return false; }
    for i in 0..pat.len { let k = pos + i; if k < 0 || k >= s.len || s[k] != pat[i] { return false; } }
    return true;
}
