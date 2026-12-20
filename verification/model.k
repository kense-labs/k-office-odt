import std;
import office_odt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 6;
        let xml: const u8[:] = if m == 0 { "" }
            else if m == 1 { "<body/>" }
            else if m == 2 { "<text:h>T" }
            else if m == 3 { "<text:p>A<text:p>B" }
            else if m == 4 { "<text:h>T<text:p>A" }
            else { "<text:p>A<text:script>" };
        let exp = m >= 2 && m <= 4;
        let eh = if m == 2 || m == 4 { 1 } else { 0 };
        let ep = if m == 3 { 2 } else if m == 4 { 1 } else { 0 };
        let r = office_odt::read_text(xml);
        let post = if exp {
            r.rc == 0 && r.headings == eh && r.paragraphs == ep
        } else {
            r.rc > 0 && r.headings == 0 && r.paragraphs == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
