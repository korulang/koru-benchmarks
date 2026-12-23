// primes-sieve — expert-tier kernel: best honest Rust sieve, same contract
// as primes-sieve.c and the koru std/field entry. Odds-only bit-packed
// field (bit b = odd number 2b+1), word-wise OR marking, popcount
// reduction, malloc-equivalent alloc/free inside the pass loop.
// 600 passes, summed prime count. Oracle: 600 * 78498 = 47098800.

const BITS: usize = 500_000; // odd positions -> odd numbers below 1,000,000
const WORDS: usize = (BITS + 63) / 64;
const PASSES: usize = 600;

fn sieve_pass() -> u64 {
    let mut field = vec![0u64; WORDS];
    // bit i is odd number 2i+1; prime p = 2i+1 marks odd multiples
    // from p*p — bit index (p*p - 1)/2 = 2*i*(i+1) — stepping p in bit space.
    for i in 1..500usize {
        if (field[i >> 6] >> (i & 63)) & 1 == 0 {
            let p = 2 * i + 1;
            let mut m = 2 * i * (i + 1);
            while m < BITS {
                field[m >> 6] |= 1u64 << (m & 63);
                m += p;
            }
        }
    }
    // unset bits in [1, BITS): 63 head bits, whole words, 32-bit tail.
    let mut zeros = (!(field[0]) & 0xFFFF_FFFF_FFFF_FFFE).count_ones() as u64;
    for w in field[1..(BITS >> 6)].iter() {
        zeros += (!w).count_ones() as u64;
    }
    zeros += ((!(field[BITS >> 6])) & 0xFFFF_FFFF).count_ones() as u64;
    zeros + 1 // +1 for the prime 2
}

fn main() {
    let mut total: u64 = 0;
    for _ in 0..PASSES {
        total += sieve_pass();
    }
    println!("{total}");
}
