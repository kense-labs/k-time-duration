namespace time_duration;

import std;

fn parse_duration(s: const u8[:]) -> i64, bool {
    var i = 0; var total = 0; let bound = 9223372036854775807;
    let neg = starts_with(s, "-"); if neg || starts_with(s, "+") { i += 1; }
    if i == s.len { return 0, false; }
    while i < s.len {
        let at = i; var n = 0;
        while i < s.len && ascii::is_digit(s[i]) { let d = (s[i] - '0') as i64; if n > (bound - d) / 10 { return 0, false; } n = n * 10 + d; i += 1; }
        if i == at || i == s.len { return 0, false; }
        var scale = 0;
        if starts_with(s[i..], "ns") { scale = 1; i += 2; }
        else if starts_with(s[i..], "us") { scale = 1000; i += 2; }
        else if starts_with(s[i..], "ms") { scale = 1000000; i += 2; }
        else { let c = s[i]; i += 1; if c == 's' { scale = 1000000000; } else if c == 'm' { scale = 60000000000; } else if c == 'h' { scale = 3600000000000; } else if c == 'd' { scale = 86400000000000; } else { return 0, false; } }
        if n > (bound - total) / scale { return 0, false; } total += n * scale;
    }
    return if neg { -total } else { total }, true;
}
