namespace geometry_bom_core;

import std;

fn find_sku(skus: const i64[:], len: i64, sku: i64) -> i64 {
    for i in 0..len {
        if skus[i] == sku { return i; }
    }
    return -1;
}
