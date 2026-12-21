namespace office_odt;

import std;
import .internal.office_odt_core;

struct OdtDoc {
    ok:         bool = false,
    rc:         i64  = 0,
    headings:   i64  = 0,
    paragraphs: i64  = 0,
}

inline fn odt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "no_text_blocks_found"; }
    if rc == 2 { return "unsupported_odt_script"; }
    return "unknown_error";
}

inline fn read_text(xml: const u8[:]) -> OdtDoc {
    var headings:   i64 = 0;
    var paragraphs: i64 = 0;
    for i in 0..xml.len {
        if office_odt_core::match_at(xml, i, "<text:script>") {
            return OdtDoc { ok: false, rc: 2, .. };
        }
        if office_odt_core::match_at(xml, i, "<text:h>") { headings += 1; }
        if office_odt_core::match_at(xml, i, "<text:p>") { paragraphs += 1; }
    }
    if headings == 0 && paragraphs == 0 {
        return OdtDoc { ok: false, rc: 1, .. };
    }
    return OdtDoc { ok: true, rc: 0, headings: headings, paragraphs: paragraphs };
}
