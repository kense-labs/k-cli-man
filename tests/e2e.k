import std;
import cli_man from "..";

fn main() {
    let d = cli_man::write_man("kfmt", 1, "format K sources");
    assert(d.ok && d.section == 1 && starts_with(d.content[..], ".TH kfmt 1\n"));
    assert(ends_with(d.content[..], ".SH SYNOPSIS\nkfmt\n"));

    let e = cli_man::write_man("kfmt", 0, "format");
    assert(!e.ok && e.rc == 2);
    assert(cli_man::man_diagnostic(e.rc) == "invalid_man_section");
    print("E2E OK");
}
