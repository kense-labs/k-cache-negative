namespace cache_negative;

import std;
import .internal.cache_negative_core;

struct NegCache {
    cap:    i64    = 4,
    len:    i64    = 0,
    cursor: i64    = 0,
    keys:   i64[8] = [0; 8],
    exp:    i64[8] = [0; 8],
}

struct NegStatus {
    ok:     bool = false,
    rc:     i64  = 0,
    exp_ts: i64  = 0,
    len:    i64  = 0,
}

fn negative_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid key, timestamp, or negative TTL";
}

fn remember_miss(c: NegCache&, key: i64, now: i64, ttl: i64) -> NegStatus {
    if key <= 0 || now < 0 || ttl <= 0 || c.cap <= 0 || c.cap > 8 {
        return NegStatus { ok: false, rc: 1, exp_ts: 0, len: c.len };
    }
    let exp_ts = cache_negative_core::calc_expiry(now, ttl);
    for i in 0..c.len {
        if c.keys[(i) & 7] == key {
            c.exp[(i) & 7] = exp_ts;
            return NegStatus { ok: true, rc: 0, exp_ts: exp_ts, len: c.len };
        }
    }
    if c.len < c.cap {
        c.keys[(c.len) & 7] = key;
        c.exp[(c.len) & 7] = exp_ts;
        c.len += 1;
    } else {
        let slot = c.cursor % c.cap;
        c.keys[(slot) & 7] = key;
        c.exp[(slot) & 7] = exp_ts;
        c.cursor += 1;
    }
    return NegStatus { ok: true, rc: 0, exp_ts: exp_ts, len: c.len };
}

fn is_known_miss(c: NegCache&, key: i64, now: i64) -> bool {
    for i in 0..c.len {
        if c.keys[i] == key && now < c.exp[i] {
            return true;
        }
    }
    return false;
}
