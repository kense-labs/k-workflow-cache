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
    assert(workflow_cache::cache_diagnostic(99) == "unknown_error");
    let e1 = workflow_cache::find_cache("", "k-", "k-1", true);
    assert(!e1.ok && e1.rc == 1);
    let miss = workflow_cache::find_cache("k-v1-a", "k-v1-", "other", true);
    assert(miss.ok && !miss.hit && !miss.exact);
    print("E2E OK");
}
