namespace cache_negative_core;

import std;

fn calc_expiry(now: i64, ttl: i64) -> i64 {
    return now + ttl;
}
