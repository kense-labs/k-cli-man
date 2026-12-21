namespace cli_man_core;

import std;

inline fn valid_cmd_name(name: const u8[:]) -> bool {
    if name.len == 0 || name.len > 32 { return false; }
    for i in 0..name.len {
        let b = name[i];
        let ok = (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57) || b == 45 || b == 95;
        if !ok { return false; }
    }
    return true;
}
