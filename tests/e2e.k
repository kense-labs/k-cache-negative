import std;
import cache_negative from "..";

fn main() {
    var c = cache_negative::NegCache { cap: 2, .. };
    let r = cache_negative::remember_miss(c, 7, 10, 5);
    assert(r.ok && r.exp_ts == 15 && cache_negative::is_known_miss(c, 7, 14));
    assert(!cache_negative::is_known_miss(c, 7, 15));

    let bad = cache_negative::remember_miss(c, 7, 10, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_negative::negative_diagnostic(bad.rc) == "invalid key, timestamp, or negative TTL");
    // edge coverage
    let r_upd = cache_negative::remember_miss(c, 7, 12, 5);
    assert(r_upd.ok && r_upd.exp_ts == 17 && r_upd.len == 1);
    assert(cache_negative::remember_miss(c, 8, 12, 5).len == 2);
    let r_ev = cache_negative::remember_miss(c, 9, 12, 5);
    assert(r_ev.ok && r_ev.len == 2 && c.cursor == 1);
    print("E2E OK");
}
