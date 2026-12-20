import std;
import ffi_dotnet from "..";

fn main() {
    var rt = ffi_dotnet::ManagedBridge { domain_alive: true, gc_pinned: true, max_args: 4, .. };
    let r = ffi_dotnet::invoke_managed(rt, 100, 2);
    assert(r.ok && r.token == 100 && rt.invocations == 1);

    rt.gc_pinned = false;
    let unpin = ffi_dotnet::invoke_managed(rt, 100, 2);
    assert(!unpin.ok && unpin.rc == 1);
    assert(ffi_dotnet::dotnet_diagnostic(unpin.rc) == "AppDomain unloaded or target buffer not GC-pinned");

    rt.gc_pinned = true;
    let too_many = ffi_dotnet::invoke_managed(rt, 100, 9);
    assert(!too_many.ok && too_many.rc == 2);
    assert(ffi_dotnet::dotnet_diagnostic(99) == "invalid method token or marshaled argument count");
    print("E2E OK");
}
