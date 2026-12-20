namespace wasm_wasm;

import std;
import .internal.wasm_wasm_core;

struct ModuleInfo {
    ok:            bool = false,
    rc:            i64  = 0,
    version:       i64  = 0,
    sections:      i64  = 0,
    payload_bytes: i64  = 0,
}

fn wasm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid WASM magic header"; }
    if rc == 2 { return "unsupported WASM binary version"; }
    return "truncated or out-of-bounds WASM section";
}

fn read_module(b: const u8[:]) -> ModuleInfo {
    if b.len < 8 || b[0] != 0 || b[1] != 97 || b[2] != 115 || b[3] != 109 {
        return ModuleInfo { ok: false, rc: 1, .. };
    }
    let ver = wasm_wasm_core::read_u32_le(b, 4);
    if ver != 1 {
        return ModuleInfo { ok: false, rc: 2, version: ver, .. };
    }
    var pos:     i64 = 8;
    var secs:    i64 = 0;
    var payload: i64 = 0;
    while pos < b.len {
        let sid: i64 = b[pos];
        if sid > 12 || pos + 1 >= b.len {
            return ModuleInfo { ok: false, rc: 3, version: ver, .. };
        }
        let slen = wasm_wasm_core::read_uleb_small(b, pos + 1);
        if slen < 0 || pos + 2 + slen > b.len {
            return ModuleInfo { ok: false, rc: 3, version: ver, .. };
        }
        pos += 2 + slen;
        secs += 1;
        payload += slen;
    }
    return ModuleInfo { ok: true, rc: 0, version: ver, sections: secs, payload_bytes: payload };
}
