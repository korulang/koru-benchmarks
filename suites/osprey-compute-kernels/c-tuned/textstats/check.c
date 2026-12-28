// Compile this file with the same flags as textstats.c. Keep the reference
// and candidate seed readers separate and compare identical numeric seeds.
#define main reference_main
#define read_seed reference_seed
#include "../../reference/cases/textstats/textstats.c"
#undef read_seed
#undef main
#define main tuned_main
#include "textstats.c"
#undef main

static uint32_t original(uint32_t seed, unsigned n) {
    const char *words[] = {"the", "quick", "brown", "fox",
                           "jumps", "over", "lazy", "dog"};
    uint32_t sum = 0;
    for (unsigned i = 0; i < n; ++i) {
        const char *w = words[hash_at(seed, i) % 8];
        sum += strlen(w) + (strchr(w, 'o') ? 7 : 0) + (w[0] == 't' ? 3 : 0);
    }
    return sum;
}

int main(void) {
    uint32_t seed = 1;
    for (unsigned k = 0; k < 64; ++k) {
        if (k == 1) seed = MOD - 1;
        else if (k == 2) seed = MOD - COUNT;
        else if (k > 2) seed = (uint32_t)r1(seed);
        for (unsigned n = 0; n <= 65; ++n) {
            if (textstats(seed, n) != original(seed, n)) return 1;
        }
        if (textstats(seed, COUNT) != original(seed, COUNT)) return 2;
    }
    puts("64 seeds passed");
    return 0;
}
