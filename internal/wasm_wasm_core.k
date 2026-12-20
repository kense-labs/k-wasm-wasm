namespace wasm_wasm_core;

import std;

fn read_u32_le(b: const u8[:], pos: i64) -> i64 {
    let b0: i64 = b[pos];
    let b1: i64 = b[pos + 1];
    let b2: i64 = b[pos + 2];
    let b3: i64 = b[pos + 3];
    return b0 + b1 * 256 + b2 * 65536 + b3 * 16777216;
}

// Single-byte unsigned LEB128 (<128) for bounded sections
fn read_uleb_small(b: const u8[:], pos: i64) -> i64 {
    if pos >= b.len { return -1; }
    let v: i64 = b[pos];
    if v >= 128 { return -1; }
    return v;
}
