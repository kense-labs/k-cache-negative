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
    print("E2E OK");
}
