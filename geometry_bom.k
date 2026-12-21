namespace geometry_bom;

import std;
import .internal.geometry_bom_core;

struct BomReport {
    ok:          bool = false,
    rc:          i64  = 0,
    unique_skus: i64  = 0,
    total_units: i64  = 0,
}

inline fn bom_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_or_oversized_bom"; }
    return "invalid_sku_or_quantity";
}

inline fn count_parts(skus: const i64[:], qtys: const i64[:], mults: const i64[:], n: i64) -> BomReport {
    if n <= 0 || n > 16 || n > skus.len || n > qtys.len || n > mults.len {
        return BomReport { ok: false, rc: 1, .. };
    }
    var uniq:  i64[16] = [0; 16];
    var ulen:  i64     = 0;
    var total: i64     = 0;
    for i in 0..n {
        if skus[i] <= 0 || qtys[i] <= 0 || mults[i] <= 0 {
            return BomReport { ok: false, rc: 2, .. };
        }
        let qty = qtys[i] * mults[i];
        total += qty;
        if geometry_bom_core::find_sku(uniq[..], ulen, skus[i]) < 0 {
            uniq[ulen] = skus[i];
            ulen += 1;
        }
    }
    return BomReport { ok: true, rc: 0, unique_skus: ulen, total_units: total };
}
