import std;
import json_json5 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k = 0;
    for comment in ["", "/*c*/", "//c\n"] { for suffix in ["", ",", ",,"] { for limit in 3 { for i in 5 {
        let values = ["'中'", "null", "1", "false", "true"]; let strict = ["\"中\"", "null", "1", "false", "true"];
        var src = str("{a:["); src.append(values[i]); src.append(suffix); src.append(comment); src.append("]}");
        var want = str("!{\"a\":["); want.append(strict[i]); if suffix == "," { want.push(32); } if comment != "" { want.push(32); } if comment == "//c\n" { want.push(10); } want.append("]}");
        var out = str("!"); var p = str(""); var off = 0; let rc = json_json5::read_relaxed(src, limit, out, p, off);
        let valid = limit == 2 && suffix != ",,"; let ok = if valid { out[..] == want[..] } else { out[..] == "!" && (if suffix == ",," { rc == 1 } else { rc == 2 && (if limit == 1 { p[..] == "/a" } else { p.len == 0 }) }) };
        law(k, valid, rc == 0, ok); k += 1;
    } } } }
    law(k, true, json_json5::is_valid_json5("{a:1,}", 2), json_json5::has_json5_extensions("{a:1,}") && !json_json5::has_json5_extensions("{\"a\":1}"));
}
