namespace wasm_wasm_core;

import std;

inline fn read_u32_le(b: const u8[:], pos: i64) -> i64 {
    let s = b[pos..pos + 4];
    return (s[0] as i64) | ((s[1] as i64) << 8) | ((s[2] as i64) << 16) | ((s[3] as i64) << 24);
}

// Single-byte unsigned LEB128 (<128) for bounded sections
inline fn read_uleb_small(b: const u8[:], pos: i64) -> i64 {
    let v: i64 = b[pos];
    return if v >= 128 { -1 } else { v };
}
