namespace office_odt_core;

fn match_at(s: const u8[:], pos: i64, pat: const u8[:]) -> bool {
    if pos + pat.len > s.len { return false; }
    for i in 0..pat.len { if s[pos + i] != pat[i] { return false; } }
    return true;
}
