import std;
import cli_man from "..";

fn main() {
    let d = cli_man::write_man("kfmt", 1, "format K sources");
    assert(d.ok && d.section == 1 && starts_with(d.content[..], ".TH kfmt 1\n"));
    assert(ends_with(d.content[..], ".SH SYNOPSIS\nkfmt\n"));

    let e = cli_man::write_man("kfmt", 0, "format");
    assert(!e.ok && e.rc == 2);
    assert(cli_man::man_diagnostic(e.rc) == "invalid_man_section");
    assert(cli_man::man_diagnostic(3) == "empty_summary");
    assert(cli_man::man_diagnostic(99) == "unknown_error");
    let e1 = cli_man::write_man("", 1, "sum");
    assert(!e1.ok && e1.rc == 1);
    let e3 = cli_man::write_man("kfmt", 1, "");
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
