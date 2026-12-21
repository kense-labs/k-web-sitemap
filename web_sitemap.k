namespace web_sitemap;
import std;
import .internal.web_sitemap_core;

struct SitemapResult {
    ok:        bool = false,
    rc:        i64  = 0,
    url_count: i64  = 0,
    xml_bytes: i64  = 0,
}

inline fn sitemap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_url_list"; }
    if rc == 2 { return "invalid_sitemap_url"; }
    if rc == 3 { return "invalid_priority_scale"; }
    if rc == 4 { return "sitemap_url_limit_exceeded"; }
    return "unknown_sitemap_error";
}

// urls separated by '\n'; priority is 0..10 representing 0.0..1.0
inline fn render_map(urls: const u8[:], priority: i64, max_urls: i64, xml_out: u8[>..]&) -> SitemapResult {
    if urls.len == 0 || max_urls < 1 {
        return SitemapResult { ok: false, rc: 1, .. };
    }
    if priority < 0 || priority > 10 {
        return SitemapResult { ok: false, rc: 3, .. };
    }
    var tmp: u8[>..] = [];
    tmp.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?><urlset>");
    var count: i64 = 0;
    var start: i64 = 0;
    for i in 0..urls.len + 1 {
        if i == urls.len || urls[i] == 10 {
            if i > start {
                let u = urls[start..i];
                if count >= max_urls {
                    return SitemapResult { ok: false, rc: 4, .. };
                }
                if !web_sitemap_core::valid_url(u) {
                    return SitemapResult { ok: false, rc: 2, .. };
                }
                tmp.append("<url><loc>");
                web_sitemap_core::append_xml_escaped(u, tmp);
                tmp.append("</loc><priority>");
                web_sitemap_core::append_priority(priority, tmp);
                tmp.append("</priority></url>");
                count += 1;
            }
            start = i + 1;
        }
    }
    if count == 0 {
        return SitemapResult { ok: false, rc: 1, .. };
    }
    tmp.append("</urlset>");
    xml_out.clear();
    xml_out.append(tmp[..]);
    return SitemapResult { ok: true, rc: 0, url_count: count, xml_bytes: xml_out.len };
}
