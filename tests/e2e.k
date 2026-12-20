import std;
import workflow_cache from "..";

fn main() {
    let e = workflow_cache::find_cache("k-v1-abc", "k-v1-", "k-v1-abc", true);
    assert(e.ok && e.hit && e.exact);

    let p = workflow_cache::find_cache("k-v1-xyz", "k-v1-", "k-v1-abc", true);
    assert(p.ok && p.hit && !p.exact);

    let sc = workflow_cache::find_cache("k-v1-abc", "k-v1-", "k-v1-abc", false);
    assert(!sc.ok && sc.rc == 2);
    assert(workflow_cache::cache_diagnostic(sc.rc) == "cache_scope_mismatch");
    print("E2E OK");
}
