import std;
import wasm_wasm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for m3 in 0..2 {
        for ver in 1..3 {
            for sid in 0..2 {
                for slen in 0..5 {
                    let b3:  u8     = if m3 == 1 { 109 } else { 120 };
                    let bv:  u8     = if ver == 1 { 1 } else { 2 };
                    let bs:  u8     = if sid == 0 { 1 } else { 15 };
                    let bl:  u8     = if slen == 0 { 0 } else if slen == 1 { 1 } else if slen == 2 { 2 } else if slen == 3 { 3 } else { 4 };
                    let buf: u8[12] = [0, 97, 115, b3, bv, 0, 0, 0, bs, bl, 255, 255];
                    // buf length is 12: header 8 + section header 2 + payload 2 bytes
                    let exp = m3 == 1 && ver == 1 && sid == 0 && slen == 2;
                    let r = wasm_wasm::read_module(buf[..]);
                    let post = if exp { r.rc == 0 && r.sections == 1 && r.payload_bytes == 2 } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
