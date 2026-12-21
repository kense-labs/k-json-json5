import std;
import json_json5 from "..";

fn main() {
    let s = "/*x*/{a:'\\x41', '中':[1,null,],}//end"; var p = str(""); var off = 0; var out = str("");
    assert(json_json5::read_relaxed(s, 2, out, p, off) == 0 && out[..] == " {\"a\":\"\\u0041\", \"中\":[1,null ] } ");
    let size = out.len;
    assert(json_json5::json5_diagnostic(json_json5::read_relaxed(s, 1, out, p, off)) == "depth limit" && p[..] == "/中");
    assert(json_json5::read_relaxed("{x:1,'x':2}", 1, out, p, off) == 3 && p[..] == "/x");
    for bad in ["[,]", "{,}", "[1,,]", "'x", "/*", "1/**/2", "{x:NaN}"] { var tmp = str(""); assert(json_json5::read_relaxed(bad, 2, out, tmp, off) != 0 && out.len == size); }
    var other = str(""); assert(json_json5::read_relaxed(s, 2, other, p, off) == 0 && out[..] == other[..]);
    var cont = str(""); assert(json_json5::read_relaxed("{a:'😀\\\r\nb'}", 2, cont, p, off) == 0);

    let j, rc = json_json5::to_json("{a:1,}", 2);
    assert(rc == 0 && j[..] == "{\"a\":1 }");
    assert(json_json5::is_valid_json5("{a:'ok'}", 2));
    assert(!json_json5::is_valid_json5("{a:", 2));
    assert(json_json5::has_json5_extensions("{a:1}"));
    assert(json_json5::has_json5_extensions("[1,]"));
    assert(!json_json5::has_json5_extensions("{\"a\":\"//not a comment\"}"));

    print("E2E OK");
}
