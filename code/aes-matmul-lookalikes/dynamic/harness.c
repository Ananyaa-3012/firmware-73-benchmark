/* Dynamic check of one AES Matmul program. Linked with the program's own sources (their main renamed to
 * orig_main), so it runs exactly the program's AES_Process.
 *
 * Usage: harness <trials> <seed> [mode]      (mode sets the global `flag` for AES_third; built with -DHAS_FLAG)
 * Prints one JSON object: the fixed-vector output, and for plaintext-bit and key-bit flips
 *   hist[d]  = how many flips changed exactly d of the 128 output bits
 *   sac[i][j] = how many times flipping input bit i flipped output bit j  (divide by trials for a probability)
 */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void AES_Process(uint8_t *data, uint8_t *key);
#ifdef HAS_FLAG
extern uint8_t flag;
#endif

static uint64_t s;
static uint8_t rnd(void) { s ^= s << 13; s ^= s >> 7; s ^= s << 17; return (uint8_t)(s >> 24); }

static void enc(const uint8_t *pt, const uint8_t *key, uint8_t *out) {
    uint8_t k[16];
    memcpy(out, pt, 16);
    memcpy(k, key, 16);   /* AES_Process may not modify the key, but never let it leak between calls */
    AES_Process(out, k);
}

static long hist[2][129];
static long sac[2][128][128];

int main(int argc, char **argv) {
    int trials = argc > 1 ? atoi(argv[1]) : 1000;
    s = argc > 2 ? strtoull(argv[2], 0, 10) : 1;
    if (!s) s = 1;
#ifdef HAS_FLAG
    flag = (uint8_t)(argc > 3 ? atoi(argv[3]) : 0);
#endif
    const uint8_t fkey[16] = "nguyenvanminh107", fpt[16] = "1234567891234567";
    uint8_t out[16];
    enc(fpt, fkey, out);

    for (int t = 0; t < trials; t++) {
        uint8_t pt[16], key[16], base[16];
        for (int i = 0; i < 16; i++) { pt[i] = rnd(); key[i] = rnd(); }
        enc(pt, key, base);
        for (int which = 0; which < 2; which++) {          /* 0 = plaintext flips, 1 = key flips */
            for (int b = 0; b < 128; b++) {
                uint8_t p2[16], k2[16], o2[16];
                memcpy(p2, pt, 16);
                memcpy(k2, key, 16);
                if (which) k2[b / 8] ^= 1 << (b % 8); else p2[b / 8] ^= 1 << (b % 8);
                enc(p2, k2, o2);
                int d = 0;
                for (int j = 0; j < 128; j++)
                    if ((base[j / 8] ^ o2[j / 8]) >> (j % 8) & 1) { sac[which][b][j]++; d++; }
                hist[which][d]++;
            }
        }
    }

    printf("{\"trials\": %d, \"fixed_vector\": \"", trials);
    for (int i = 0; i < 16; i++) printf("%02x", out[i]);
    printf("\"");
    const char *names[2] = {"plaintext", "key"};
    for (int w = 0; w < 2; w++) {
        printf(", \"%s\": {\"hist\": [", names[w]);
        for (int d = 0; d <= 128; d++) printf("%s%ld", d ? "," : "", hist[w][d]);
        printf("], \"sac\": [");
        for (int i = 0; i < 128; i++) {
            printf("%s[", i ? "," : "");
            for (int j = 0; j < 128; j++) printf("%s%ld", j ? "," : "", sac[w][i][j]);
            printf("]");
        }
        printf("]}");
    }
    printf("}\n");
    return 0;
}
