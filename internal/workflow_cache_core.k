namespace workflow_cache_core;

import std;

inline fn prefix_hit(cached: const u8[:], restore: const u8[:]) -> bool {
    return restore.len > 0 && starts_with(cached, restore);
}
