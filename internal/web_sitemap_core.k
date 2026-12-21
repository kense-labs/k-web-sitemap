namespace web_sitemap_core;
import std;

inline fn valid_url(u: const u8[:]) -> bool {
    let ok_p = (u.len >= 9 && u[..8] == "https://") || (u.len >= 8 && u[..7] == "http://");
    if !ok_p { return false; }
    for i in u.len {
        if u[i] <= 32 || u[i] == 127 { return false; }
    }
    return true;
}

inline fn append_xml_escaped(s: const u8[:], out: u8[>..]&) {
    for i in s.len {
        let c = s[i];
        if c == 38 { out.append("&amp;"); }
        else if c == 60 { out.append("&lt;"); }
        else if c == 62 { out.append("&gt;"); }
        else if c == 34 { out.append("&quot;"); }
        else if c == 39 { out.append("&apos;"); }
        else { out.push(c); }
    }
}

inline fn append_priority(p: i64, out: u8[>..]&) {
    if p == 10 {
        out.append("1.0");
    } else {
        out.append("0.");
        out.push((48 + p) as u8);
    }
}
