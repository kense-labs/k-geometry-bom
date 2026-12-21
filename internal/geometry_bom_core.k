namespace geometry_bom_core;

import std;

inline fn find_sku(skus: const i64[:], len: i64, sku: i64) -> i64 {
    let lim = if len < skus.len { len } else { skus.len };
    for i in 0..lim {
        if skus[i] == sku { return i; }
    }
    return -1;
}
