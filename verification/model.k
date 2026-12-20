import std;
import cli_man from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let secs: i64[4] = [0, 1, 8, 10];
    for ci in 0..3 {
        for si in 0..4 {
            for sum_i in 0..2 {
                let cmd = if ci == 0 { "" } else if ci == 1 { "k-tool" } else { "bad cmd" };
                let sec = secs[si];
                let sum = if sum_i == 0 { "" } else { "cli helper" };
                let exp = ci == 1 && sec >= 1 && sec <= 9 && sum_i == 1;
                let r = cli_man::write_man(cmd, sec, sum);
                let post = if exp {
                    r.rc == 0 && r.section == sec && starts_with(r.content[..], ".TH k-tool ")
                } else {
                    r.rc > 0 && r.content.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
