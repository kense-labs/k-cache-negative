namespace cache_negative_core;

import std;

inline fn calc_expiry(now: i64, ttl: i64) -> i64 {
    return now + ttl;
}
