namespace json_json5;
import std;
import .internal.tree;
import .internal.text_utf8;
inline fn json5_diagnostic(rc: i64) -> const u8[:] { if rc == 6 { return "unclosed comment"; } return tree::message(rc); }
fn first(c: u8) -> bool { return c == 95 || c == 36 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122); }
fn quoted(s: const u8[:], p: i64&, buf: u8[>..]&) -> bool {
    let quote = s[p]; p += 1; buf.push(34);
    while p < s.len {
        let c = s[p]; p += 1;
        if c == quote { buf.push(34); return true; }
        if c == 92 {
            if p >= s.len { return false; } let e = s[p]; p += 1;
            if e == 39 { buf.push(e); }
            else if e == 120 { buf.append("\\u00"); if p + 2 > s.len || ascii::hex_value(s[p]) < 0 || ascii::hex_value(s[p + 1]) < 0 { return false; } buf.append(s[p..p + 2]); p += 2; }
            else if e == 13 { if p < s.len && s[p] == 10 { p += 1; } }
            else if e != 10 { buf.push(92); buf.push(e); }
        } else { if c == 34 { buf.push(92); } buf.push(c); }
    }
    return false;
}
fn normalize(s: const u8[:], buf: u8[>..]&, offset: i64&) -> i64 {
    var p = 0; var last: u8 = 0; var comma = -1;
    while p < s.len {
        offset = p; let c = s[p];
        if c == 32 || c == 9 || c == 10 || c == 13 { buf.push(c); p += 1; continue; }
        if c == 47 && p + 1 < s.len {
            if s[p + 1] == 47 { p += 2; while p < s.len && s[p] != 10 && s[p] != 13 { p += 1; } buf.push(32); continue; }
            if s[p + 1] == 42 { p += 2; while p + 1 < s.len && !(s[p] == 42 && s[p + 1] == 47) { p += 1; } if p + 1 >= s.len { return 6; } p += 2; buf.push(32); continue; }
        }
        if c == 34 || c == 39 { if !quoted(s, p, buf) { return 1; } }
        else if first(c) && (last == 123 || last == 44) {
            let start = p; while p < s.len && (first(s[p]) || ascii::is_digit(s[p])) { p += 1; }
            var next = p; while next < s.len && (s[next] == 32 || s[next] == 10 || s[next] == 9 || s[next] == 13) { next += 1; }
            let key = next < s.len && s[next] == 58;
            if key { buf.push(34); } buf.append(s[start..p]); if key { buf.push(34); }
        } else {
            if c == 44 { if last == 44 || last == 91 || last == 123 || last == 0 { return 1; } comma = buf.len; }
            if (c == 93 || c == 125) && last == 44 { buf[comma] = 32; }
            buf.push(c); p += 1;
        }
        last = c;
    }
    return 0;
}
fn read_relaxed(src: const u8[:], limit: i64, out: u8[>..]&, path: u8[>..]&, offset: i64&) -> i64 {
    path.clear(); offset = 0; if !text_utf8::valid(src) { return 4; }
    var buf = str(""); let err = normalize(src, buf, offset); if err != 0 { return err; }
    var nodes: tree::Node[>..] = []; var keys = str(""); let rc = tree::parse(buf, limit, nodes, keys, path, offset);
    if rc == 0 { out.append(buf); } return rc;
}
