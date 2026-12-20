import std;
import cache_negative from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ttl in 0..3 {
        for qtime in 10..14 {
            for k in 0..3 {
                var c = cache_negative::NegCache { cap: 2, .. };
                let exp = k > 0 && ttl > 0;
                let r = cache_negative::remember_miss(c, k, 10, ttl);
                let known = if exp { cache_negative::is_known_miss(c, k, qtime) } else { false };
                let want_known = exp && qtime < (10 + ttl);
                let post = if exp {
                    r.rc == 0 && r.exp_ts == (10 + ttl) && known == want_known && c.len == 1
                } else {
                    r.rc > 0 && c.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
