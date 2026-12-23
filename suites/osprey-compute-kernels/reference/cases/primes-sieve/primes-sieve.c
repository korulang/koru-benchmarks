/* primes-sieve — reference C: plain Eratosthenes, byte-per-number.
 * Expert-tier kernel: every language fields its best sieve, disclosed.
 * This is the honest baseline — one byte per integer, mark from p*p,
 * count survivors. malloc+free inside the pass loop (the faithful=yes
 * discipline the koru entry uses): 600 passes, odds below 1,000,001,
 * summed prime count. Oracle: 600 * 78498 = 47098800.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LIMIT 1000000
#define PASSES 600

int main(void) {
    unsigned long long total = 0;
    for (int pass = 0; pass < PASSES; pass++) {
        unsigned char *sieve = malloc(LIMIT + 1);
        memset(sieve, 0, LIMIT + 1);
        sieve[0] = sieve[1] = 1;
        for (long long p = 2; p * p <= LIMIT; p++) {
            if (!sieve[p]) {
                for (long long m = p * p; m <= LIMIT; m += p)
                    sieve[m] = 1;
            }
        }
        unsigned int count = 0;
        for (long long n = 2; n <= LIMIT; n++)
            if (!sieve[n]) count++;
        total += count;
        free(sieve);
    }
    printf("%llu\n", total);
    return 0;
}
