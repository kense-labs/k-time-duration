import std;
import time_duration from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { let n = i / 2; let v, ok = time_duration::parse_duration(str(n, if i % 2 == 0 { "s" } else { "sz" })); law(i, i % 2 == 0, ok, v == (if ok { n * 1000000000 } else { 0 })); }
}
