namespace workflow_cache;

import std;
import .internal.workflow_cache_core;

struct CacheHit {
    ok:    bool = false,
    rc:    i64  = 0,
    hit:   bool = false,
    exact: bool = false,
}

inline fn cache_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_cache_primary_key"; }
    if rc == 2 { return "cache_scope_mismatch"; }
    return "unknown_error";
}

inline fn find_cache(primary_key: const u8[:], restore_key: const u8[:], cached_key: const u8[:], same_scope: bool) -> CacheHit {
    if primary_key.len == 0 {
        return CacheHit { ok: false, rc: 1, .. };
    }
    if !same_scope {
        return CacheHit { ok: false, rc: 2, hit: false, exact: false };
    }
    if cached_key == primary_key {
        return CacheHit { ok: true, rc: 0, hit: true, exact: true };
    }
    if workflow_cache_core::prefix_hit(cached_key, restore_key) {
        return CacheHit { ok: true, rc: 0, hit: true, exact: false };
    }
    return CacheHit { ok: true, rc: 0, hit: false, exact: false };
}
