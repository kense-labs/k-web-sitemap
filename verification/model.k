import std;
import web_sitemap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lists = ["https://a.io/", "https://a.io/1\nhttps://a.io/2", "/rel", ""];
    let prios = [-1, 0, 5, 10, 11];
    for li in 4 {
        for pi in 5 {
            var xml = str("keep");
            let r = web_sitemap::render_map(lists[li], prios[pi], 2, xml);
            let exp = li < 2 && prios[pi] >= 0 && prios[pi] <= 10;
            let post = if exp {
                r.rc == 0 && r.url_count == li + 1 && xml.len > 40
            } else {
                r.rc != 0 && xml[..] == "keep"
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
