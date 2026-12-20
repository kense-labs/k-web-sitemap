import std;
import web_sitemap from "..";

fn main() {
    // 01: render escaped XML sitemap
    var xml: u8[>..] = [];
    let r1 = web_sitemap::render_map("https://k.io/a?x=1&y=2\nhttps://k.io/b", 8, 10, xml);
    assert(r1.ok && r1.url_count == 2 && r1.xml_bytes == xml.len);

    // 02: diagnostics for relative URL, bad priority, limit exceeded
    var keep = str("keep");
    let e1 = web_sitemap::render_map("/relative", 5, 10, keep);
    assert(!e1.ok && e1.rc == 2 && web_sitemap::sitemap_diagnostic(e1.rc) == "invalid_sitemap_url" && keep[..] == "keep");
    let e2 = web_sitemap::render_map("https://k.io/a", 11, 10, keep);
    assert(!e2.ok && e2.rc == 3 && web_sitemap::sitemap_diagnostic(e2.rc) == "invalid_priority_scale");
    let e3 = web_sitemap::render_map("https://k.io/a\nhttps://k.io/b", 5, 1, keep);
    assert(!e3.ok && e3.rc == 4 && web_sitemap::sitemap_diagnostic(e3.rc) == "sitemap_url_limit_exceeded");

    // 03: boundary priority 10 -> 1.0
    let r2 = web_sitemap::render_map("https://k.io/", 10, 5, xml);
    assert(r2.ok && r2.url_count == 1);
    // diagnostic coverage
    assert(web_sitemap::sitemap_diagnostic(0) == "ok");
    assert(web_sitemap::sitemap_diagnostic(1) == "empty_url_list");
    assert(web_sitemap::sitemap_diagnostic(2) == "invalid_sitemap_url");
    assert(web_sitemap::sitemap_diagnostic(3) == "invalid_priority_scale");
    assert(web_sitemap::sitemap_diagnostic(4) == "sitemap_url_limit_exceeded");
    assert(web_sitemap::sitemap_diagnostic(99) == "unknown_sitemap_error");
    assert(web_sitemap::sitemap_diagnostic(-1) == "unknown_sitemap_error");
    // edge coverage
    let e4 = web_sitemap::render_map("", 5, 10, keep);
    assert(!e4.ok && e4.rc == 1);
    let e5 = web_sitemap::render_map("\n\n", 5, 10, keep);
    assert(!e5.ok && e5.rc == 1);
    let r_ap = web_sitemap::render_map("https://k.io/a'b", 5, 10, xml);
    assert(r_ap.ok && r_ap.url_count == 1);
    print("E2E OK");
}
