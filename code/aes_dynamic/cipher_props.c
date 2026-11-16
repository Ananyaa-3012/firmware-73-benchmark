/* Two cipher properties of an AES variant, linked against the variant's own AES_Process.
 * (a) column-map bijectivity: AES_fourth's MixColumns' column function, copied verbatim from AES_fourth.c,
 *     checked over all 2^32 four-byte columns (only with -DCOLUMN_TEST).
 * (b) additive-difference test: for a fixed input difference (+1 mod 256 on byte 0), how many DISTINCT output
 *     differences (bytewise mod 256) appear over N random inputs? An affine map over Z/256 gives exactly 1;
 *     a strong cipher gives ~N. Same with XOR differences. *
 * Build like fourth_collision.c, linking one program's objects; add -DCOLUMN_TEST for AES_fourth's column map.
 * Result 2026-10-28: AES_fourth column map has 1,499,032,518 collisions over 2^32 inputs (not invertible);
 * additive and XOR differences give 20000/20000 distinct outputs for both AES_fourth and AES_real. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void AES_Process(uint8_t *data, uint8_t *key);

static uint64_t s = 0x243F6A8885A308D3ull;
static uint8_t rnd(void) { s ^= s << 13; s ^= s >> 7; s ^= s << 17; return (uint8_t)(s >> 24); }

#ifdef COLUMN_TEST
static uint8_t m2(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; return (uint8_t)r; }
static uint8_t m3(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; r += b; return (uint8_t)r; }
static uint32_t col(uint32_t c) {
    uint8_t a0 = c, a1 = c >> 8, a2 = c >> 16, a3 = c >> 24;
    uint8_t o0 = m2(a0) + m3(a1) + a2 + a3, o1 = m2(a1) + m3(a2) + a0 + a3,
            o2 = m2(a2) + m3(a3) + a0 + a1, o3 = m2(a3) + m3(a0) + a2 + a1;
    return o0 | o1 << 8 | (uint32_t)o2 << 16 | (uint32_t)o3 << 24;
}
#endif

static int cmp(const void *a, const void *b) { return memcmp(a, b, 16); }

static long distinct_diffs(int n, int use_xor) {
    uint8_t (*d)[16] = malloc((size_t)n * 16), key[16];
    for (int i = 0; i < 16; i++) key[i] = rnd();
    for (int t = 0; t < n; t++) {
        uint8_t x[16], y[16], k1[16], k2[16];
        for (int i = 0; i < 16; i++) x[i] = rnd();
        memcpy(y, x, 16);
        if (use_xor) y[0] ^= 1; else y[0] += 1;
        memcpy(k1, key, 16); memcpy(k2, key, 16);
        AES_Process(x, k1); AES_Process(y, k2);
        for (int i = 0; i < 16; i++) d[t][i] = use_xor ? (uint8_t)(y[i] ^ x[i]) : (uint8_t)(y[i] - x[i]);
    }
    qsort(d, n, 16, cmp);
    long u = n ? 1 : 0;
    for (int t = 1; t < n; t++) if (memcmp(d[t], d[t - 1], 16)) u++;
    free(d);
    return u;
}

int main(void) {
#ifdef COLUMN_TEST
    uint8_t *seen = calloc(1u << 29, 1);           /* 2^32 bits */
    long long dup = 0;
    for (uint64_t c = 0; c < (1ull << 32); c++) {
        uint32_t o = col((uint32_t)c);
        if (seen[o >> 3] >> (o & 7) & 1) dup++; else seen[o >> 3] |= 1 << (o & 7);
    }
    printf("column map: %lld collisions over 2^32 inputs -> %s\n", dup, dup ? "NOT invertible" : "bijective");
#endif
    int n = 20000;
    printf("additive diff (+1 on byte 0): %ld distinct output differences of %d\n", distinct_diffs(n, 0), n);
    printf("xor diff (bit 0 of byte 0):   %ld distinct output differences of %d\n", distinct_diffs(n, 1), n);
    return 0;
}
