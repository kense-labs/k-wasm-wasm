import std;
import wasm_wasm from "..";

fn main() {
    let mod1: u8[12] = [0, 97, 115, 109, 1, 0, 0, 0, 1, 2, 0, 0];
    let r = wasm_wasm::read_module(mod1[..]);
    assert(r.ok && r.version == 1 && r.sections == 1 && r.payload_bytes == 2);

    let bad: u8[8] = [0, 97, 115, 110, 1, 0, 0, 0];
    let b = wasm_wasm::read_module(bad[..]);
    assert(!b.ok && b.rc == 1);
    assert(wasm_wasm::wasm_diagnostic(b.rc) == "invalid WASM magic header");

    let trunc: u8[10] = [0, 97, 115, 109, 1, 0, 0, 0, 1, 5];
    assert(!wasm_wasm::read_module(trunc[..]).ok);
    assert(wasm_wasm::wasm_diagnostic(2) == "unsupported WASM binary version");
    assert(wasm_wasm::wasm_diagnostic(99) == "truncated or out-of-bounds WASM section");
    let v2: u8[8] = [0, 97, 115, 109, 2, 0, 0, 0];
    let e2 = wasm_wasm::read_module(v2[..]);
    assert(!e2.ok && e2.rc == 2);
    let bad_sid: u8[10] = [0, 97, 115, 109, 1, 0, 0, 0, 99, 0];
    let e3 = wasm_wasm::read_module(bad_sid[..]);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
