import std;
import geometry_bom from "..";

fn main() {
    let skus:  const i64[3] = [101, 102, 101];
    let qtys:  const i64[3] = [4, 2, 3];
    let mults: const i64[3] = [2, 3, 2];
    let r = geometry_bom::count_parts(skus[..], qtys[..], mults[..], 3);
    assert(r.ok && r.unique_skus == 2 && r.total_units == 20);

    let bad_q: const i64[3] = [4, 0, 3];
    let bad = geometry_bom::count_parts(skus[..], bad_q[..], mults[..], 3);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_bom::bom_diagnostic(bad.rc) == "invalid_sku_or_quantity");

    let b1 = geometry_bom::count_parts(skus[..], qtys[..], mults[..], 0);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_bom::bom_diagnostic(0) == "ok");
    assert(geometry_bom::bom_diagnostic(1) == "empty_or_oversized_bom");
    print("E2E OK");
}
