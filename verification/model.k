import std;
import ffi_dotnet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dom in 0..2 {
        for pin in 0..2 {
            for tok in 0..2 {
                for argc in -1..6 {
                    var rt = ffi_dotnet::ManagedBridge { domain_alive: dom == 1, gc_pinned: pin == 1, max_args: 3, .. };
                    let exp = dom == 1 && pin == 1 && tok > 0 && argc >= 0 && argc <= 3;
                    let r = ffi_dotnet::invoke_managed(rt, tok, argc);
                    let post = if exp { r.rc == 0 && rt.invocations == 1 } else { r.rc > 0 && rt.invocations == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
