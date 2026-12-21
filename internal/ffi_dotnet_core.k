namespace ffi_dotnet_core;

import std;

inline fn marshal_valid(argc: i64, max_args: i64) -> bool {
    return argc >= 0 && argc <= max_args;
}
