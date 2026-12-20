import std;
import workflow_cache from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pi in 0..2 {
        for ci in 0..4 {
            for ri in 0..2 {
                for sc_i in 0..2 {
                    let pk = if pi == 0 { "k-1" } else { "" };
                    let rk = if ri == 1 { "k-" } else { "" };
                    let ck = if ci == 0 { "k-1" } else if ci == 1 { "k-0" } else if ci == 2 { "other" } else { "" };
                    let sc = sc_i == 1;
                    let exp = pi == 0 && sc;
                    let want_ex = exp && ci == 0;
                    let want_hit = exp && (ci == 0 || (ri == 1 && ci == 1));
                    let r = workflow_cache::find_cache(pk, rk, ck, sc);
                    let post = if exp { r.rc == 0 && r.hit == want_hit && r.exact == want_ex } else { r.rc > 0 && !r.hit };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
