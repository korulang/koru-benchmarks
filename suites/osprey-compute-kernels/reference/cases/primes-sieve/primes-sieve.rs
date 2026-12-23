// primes-sieve — expert-tier kernel: hand-written stepMask sieve, same
// contract as the koru std/field entry. This is the algorithm field.kz's
// mark-multiples transform emits: word-wise OR marking with precomputed
// per-stride-period constant masks for dense strides, 8-way byte scatter
// for sparse strides. 600 passes, summed prime count.
// Oracle: 600 * 78498 = 47098800.

const BITS: usize = 500_000; // odd positions -> odd numbers below 1,000,000
const WORDS: usize = (BITS + 63) / 64;
const PASSES: usize = 600;

// Mark bits `from, from+stride, ...` while < BITS.
// Dense path (stride < 64): the bit-offsets set in word w depend only on
// (w - w0) mod stride, so `stride` constant masks cover every word —
// one word-OR per word instead of ~64/stride computed RMWs.
// Sparse path (stride >= 64): marks are >= stride bits apart; 8
// consecutive marks span exactly `stride` bytes, so 8 (byte-offset,
// mask) lanes are constant — one byte-OR per mark, no per-mark div/mod.
fn mark(field: &mut [u64], from: usize, stride: usize) {
    unsafe {
        let data = field.as_mut_ptr();
        let w0 = from >> 6;
        let last_word = (BITS - 1) >> 6;
        if stride < 64 {
            let mut masks = [0u64; 64];
            for j in 0..stride {
                // word w0+j: offsets b in [0,64) with 64*(w0+j)+b == from (mod stride)
                let base = (from as i64 - 64 * (w0 + j) as i64).rem_euclid(stride as i64) as usize;
                let mut m = 0u64;
                let mut b = base;
                while b < 64 {
                    m |= 1u64 << b;
                    b += stride;
                }
                masks[j] = m;
            }
            // Scalar head: word w0 (partial — marks before `from` excluded)
            // plus the first partial period, up to bit (w0+stride)<<6.
            let head_end = ((w0 + stride) << 6).min(BITS);
            let mut pos = from;
            while pos < head_end {
                *data.add(pos >> 6) |= 1u64 << (pos & 63);
                pos += stride;
            }
            // Bulk: complete periods of `stride` words; word w0+k*stride+j
            // takes masks[j] since (w - w0) % stride == j.
            let mut w = w0 + stride;
            while w + stride <= last_word + 1 {
                for j in 0..stride {
                    *data.add(w + j) |= masks[j];
                }
                w += stride;
            }
            // Scalar tail: first mark >= w<<6, then step.
            let d = (w << 6).saturating_sub(from);
            let mut q = from + ((d + stride - 1) / stride) * stride;
            while q < BITS {
                *data.add(q >> 6) |= 1u64 << (q & 63);
                q += stride;
            }
        } else {
            // Sparse path: lane l covers mark from + l*stride within each
            // group of 8; byte offset is constant across groups because
            // 8 marks span exactly `stride` bytes.
            let byte0 = from >> 3;
            let mut lanes = [(0usize, 0u8); 8];
            for l in 0..8 {
                let bitpos = from + l * stride;
                lanes[l] = ((bitpos >> 3) - byte0, 1u8 << (bitpos & 7));
            }
            let nmarks = (BITS - 1 - from) / stride + 1;
            let bytes = field.as_mut_ptr() as *mut u8;
            let mut g = 0usize;
            let mut base = byte0;
            while g + 8 <= nmarks {
                for l in 0..8 {
                    *bytes.add(base + lanes[l].0) |= lanes[l].1;
                }
                base += stride;
                g += 8;
            }
            let mut k = g;
            while k < nmarks {
                let bitpos = from + k * stride;
                *bytes.add(bitpos >> 3) |= 1u8 << (bitpos & 7);
                k += 1;
            }
        }
    }
}

fn sieve_pass() -> u64 {
    let mut field = vec![0u64; WORDS];
    for i in 1..500usize {
        if (field[i >> 6] >> (i & 63)) & 1 == 0 {
            let p = 2 * i + 1;
            mark(&mut field, 2 * i * (i + 1), p);
        }
    }
    let mut zeros = (!(field[0]) & 0xFFFF_FFFF_FFFF_FFFE).count_ones() as u64;
    for w in field[1..(BITS >> 6)].iter() {
        zeros += (!w).count_ones() as u64;
    }
    zeros += ((!(field[BITS >> 6])) & 0xFFFF_FFFF).count_ones() as u64;
    zeros + 1
}

fn main() {
    let mut total: u64 = 0;
    for _ in 0..PASSES {
        total += sieve_pass();
    }
    println!("{total}");
}
