namespace cli_man;

import std;
import .internal.cli_man_core;

struct ManDoc {
    ok:      bool      = false,
    rc:      i64       = 0,
    section: i64       = 0,
    content: u8[..255] = "",
}

inline fn man_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_command_name"; }
    if rc == 2 { return "invalid_man_section"; }
    if rc == 3 { return "empty_summary"; }
    return "unknown_error";
}

inline fn write_man(cmd: const u8[:], section: i64, summary: const u8[:]) -> ManDoc {
    if !cli_man_core::valid_cmd_name(cmd) {
        return ManDoc { ok: false, rc: 1, .. };
    }
    if section < 1 || section > 9 {
        return ManDoc { ok: false, rc: 2, .. };
    }
    if summary.len == 0 || summary.len > 80 {
        return ManDoc { ok: false, rc: 3, .. };
    }
    var buf: u8[>..] = [];
    buf.append(".TH ");
    buf.append(cmd);
    buf.push(32);
    buf.push((48 + section) as u8);
    buf.append("\n.SH NAME\n");
    buf.append(cmd);
    buf.append(" - ");
    buf.append(summary);
    buf.append("\n.SH SYNOPSIS\n");
    buf.append(cmd);
    buf.append("\n");
    var doc = ManDoc { ok: true, rc: 0, section: section, .. };
    doc.content = buf[..];
    return doc;
}
