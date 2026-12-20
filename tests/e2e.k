import std;
import office_odt from "..";

fn main() {
    let r = office_odt::read_text("<text:h>Title</text:h><text:p>Body</text:p>");
    assert(r.ok && r.headings == 1 && r.paragraphs == 1);

    let bad = office_odt::read_text("<text:p>x</text:p><text:script>");
    assert(!bad.ok && bad.rc == 2);
    assert(office_odt::odt_diagnostic(bad.rc) == "unsupported_odt_script");

    let empty = office_odt::read_text("<office:body/>");
    assert(!empty.ok && empty.rc == 1);
    assert(office_odt::odt_diagnostic(0) == "ok");
    assert(office_odt::odt_diagnostic(1) == "no_text_blocks_found");
    assert(office_odt::odt_diagnostic(2) == "unsupported_odt_script");
    assert(office_odt::odt_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
