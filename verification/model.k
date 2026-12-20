import std;
import geometry_bom from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qs: const i64[4] = [0, 1, 2, 5];
    let ms: const i64[4] = [0, 1, 3, 4];
    for qi in 0..4 {
        for mi in 0..4 {
            let skus:  const i64[2] = [10, 10];
            let qtys:  const i64[2] = [qs[qi], 1];
            let mults: const i64[2] = [ms[mi], 2];
            let exp = qs[qi] > 0 && ms[mi] > 0;
            let r = geometry_bom::count_parts(skus[..], qtys[..], mults[..], 2);
            let post = if exp {
                r.rc == 0 && r.unique_skus == 1 && r.total_units == qs[qi] * ms[mi] + 2
            } else {
                r.rc == 2
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
