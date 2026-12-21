namespace ffi_dotnet;

import std;
import .internal.ffi_dotnet_core;

struct ManagedBridge {
    domain_alive: bool = true,
    gc_pinned:    bool = true,
    max_args:     i64  = 6,
    invocations:  i64  = 0,
}

struct ManagedResult {
    ok:    bool = false,
    rc:    i64  = 0,
    token: i64  = 0,
}

inline fn dotnet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "AppDomain unloaded or target buffer not GC-pinned"; }
    return "invalid method token or marshaled argument count";
}

inline fn invoke_managed(rt: ManagedBridge&, method_token: i64, argc: i64) -> ManagedResult {
    if !rt.domain_alive || !rt.gc_pinned {
        return ManagedResult { ok: false, rc: 1, token: 0 };
    }
    if method_token <= 0 || !ffi_dotnet_core::marshal_valid(argc, rt.max_args) {
        return ManagedResult { ok: false, rc: 2, token: 0 };
    }
    rt.invocations += 1;
    return ManagedResult { ok: true, rc: 0, token: method_token };
}
