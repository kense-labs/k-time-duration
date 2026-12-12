import std;
import time_duration from "..";

fn main() {
    let n, x = time_duration::parse_duration("-1h2m3s4ms5us6ns"); assert(x && n == -3723004005006); let m, y = time_duration::parse_duration("9223372036854775808ns"); assert(!y && m == 0);
    print("E2E OK");
}
