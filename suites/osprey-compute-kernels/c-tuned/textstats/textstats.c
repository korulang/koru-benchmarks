// Tuned C for the Osprey textstats workload. Seed reader from the MIT
// reference by Christian Findlay, see ../../LICENSE.osprey.
// Build with -DPORTABLE for scalar C or -DDIRECT for direct indexing.
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#if defined(__aarch64__) && !defined(PORTABLE) && !defined(DIRECT)
#include <arm_neon.h>
#define USE_NEON
#endif

enum { MOD = 2147483647, STEP = 16807 * 16807, COUNT = 200000 };

static int64_t read_seed(void) {
    char line[256];
    int64_t m = 0;
    if (fgets(line, sizeof line, stdin) != NULL) {
        char *end = NULL;
        long long parsed = strtoll(line, &end, 10);
        if (end != line) {
            m = (int64_t)parsed;
        }
    }
    if (m == 0) {
        return 1;
    }
    uint64_t val = 0;
    FILE *f = fopen("/dev/urandom", "rb");
    if (f != NULL) {
        if (fread(&val, sizeof val, 1, f) != 1) {
            val = 0;
        }
        fclose(f);
    }
    return (int64_t)(val % 2147483646) + 1;
}

static inline uint32_t position(uint32_t seed, uint32_t i) {
    // The reference seed is in [1, MOD-1]. Both products compose in u64.
    return (uint64_t)(seed + i) * STEP % MOD;
}

#ifdef USE_NEON
static inline uint32x4_t advance(uint32x4_t x, uint32x4_t step) {
    uint32x4_t y = vaddq_u32(x, step);
    // y < 2*MOD. An underflowed subtraction loses the unsigned minimum.
    return vminq_u32(y, vsubq_u32(y, vdupq_n_u32(MOD)));
}

static inline uint8x16_t indices(uint32x4_t a, uint32x4_t b,
                                uint32x4_t c, uint32x4_t d) {
    uint16x8_t ab = vuzp1q_u16(vreinterpretq_u16_u32(a), vreinterpretq_u16_u32(b));
    uint16x8_t cd = vuzp1q_u16(vreinterpretq_u16_u32(c), vreinterpretq_u16_u32(d));
    return vandq_u8(vuzp1q_u8(vreinterpretq_u8_u16(ab), vreinterpretq_u8_u16(cd)),
                    vdupq_n_u8(7));
}
#endif

static uint32_t textstats(uint32_t seed, uint32_t count) {
    static const char *const words[] = {
        "the", "quick", "brown", "fox", "jumps", "over", "lazy", "dog"
    };
    uint8_t score[16] = {0};
    for (unsigned k = 0; k < 8; ++k) {
        const char *w = words[k];
        score[k] = strlen(w) + 7 * (strchr(w, 'o') != NULL) + 3 * (w[0] == 't');
    }
    uint32_t sum = 0, i = 0;
#ifdef USE_NEON
    uint32_t first[16];
    for (unsigned j = 0; j < 16; ++j) first[j] = position(seed, j);
    uint32x4_t a = vld1q_u32(first), b = vld1q_u32(first + 4);
    uint32x4_t c = vld1q_u32(first + 8), d = vld1q_u32(first + 12);
    const uint32x4_t step = vdupq_n_u32((16ULL * STEP) % MOD);
    const uint8x16_t table = vld1q_u8(score);
    uint32x4_t totals = vdupq_n_u32(0);
    for (; count - i >= 16; i += 16) {
        uint8x16_t points = vqtbl1q_u8(table, indices(a, b, c, d));
        totals = vpadalq_u16(totals, vpaddlq_u8(points));
        a = advance(a, step);
        b = advance(b, step);
        c = advance(c, step);
        d = advance(d, step);
    }
    sum = vaddvq_u32(totals);
#elif !defined(DIRECT)
    uint32_t x = position(seed, 0);
    for (; i < count; ++i) {
        sum += score[x & 7];
        x += STEP;
        if (x >= MOD) x -= MOD;
    }
#endif
    for (; i < count; ++i) sum += score[position(seed, i) & 7];
    return sum;
}

int main(void) {
    printf("%u\n", textstats((uint32_t)read_seed(), COUNT));
    return 0;
}
