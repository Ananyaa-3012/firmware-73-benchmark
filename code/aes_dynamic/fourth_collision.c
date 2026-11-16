/* Construct two different plaintexts that AES_fourth encrypts to the same ciphertext under the same key.
 * 1. find two 4-byte columns a != b with MixColumns'(a) == MixColumns'(b) (column map copied from AES_fourth.c);
 * 2. build round-1 states (after ShiftRows) that differ only in column 0 (a vs b);
 * 3. undo ShiftRows, SubBytes (3x+7, inverse 171*(y-7)) and the initial AddRoundKey (+RK0) to get plaintexts;
 * 4. encrypt both with the program's own AES_Process and compare. *
 * Build (from the project root; SRC = source_dir in code/configs/aes_dynamic.yaml):
 *   clang -O2 -w -Dmain=orig_main -I$SRC -c $SRC/AES_fourth.c $SRC/aes_key_schedule.c
 *   clang -O2 -w code/aes_dynamic/fourth_collision.c AES_fourth.o aes_key_schedule.o -o fourth_collision
 * Result 2026-10-28: plaintexts c9e2c3ae...9cd9 and 33e2c3ae...9c0e both encrypt to 874c75a9...9eb7. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void AES_Process(uint8_t *data, uint8_t *key);
extern uint8_t g_W_key[];                         /* expanded key, filled by key_schedule inside AES_Process */

static uint64_t s = 0x9E3779B97F4A7C15ull;
static uint32_t rnd32(void) { s ^= s << 13; s ^= s >> 7; s ^= s << 17; return (uint32_t)(s >> 16); }

static uint8_t m2(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; return (uint8_t)r; }
static uint8_t m3(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; r += b; return (uint8_t)r; }
static uint32_t col(uint32_t c) {
    uint8_t a0 = c, a1 = c >> 8, a2 = c >> 16, a3 = c >> 24;
    uint8_t o0 = m2(a0) + m3(a1) + a2 + a3, o1 = m2(a1) + m3(a2) + a0 + a3,
            o2 = m2(a2) + m3(a3) + a0 + a1, o3 = m2(a3) + m3(a0) + a2 + a1;
    return o0 | o1 << 8 | (uint32_t)o2 << 16 | (uint32_t)o3 << 24;
}

/* ShiftRows exactly as in AES_fourth.c: state[4*column + row]; row j rotated left j times */
static void shift_rows(uint8_t *ip) {
    for (int j = 0; j < 4; j++)
        for (int i = j; i > 0; i--) {
            uint8_t pos = ip[j]; ip[j] = ip[4 + j]; ip[4 + j] = ip[8 + j]; ip[8 + j] = ip[12 + j]; ip[12 + j] = pos;
        }
}

static int cmp64(const void *x, const void *y) { uint64_t u = *(const uint64_t *)x, w = *(const uint64_t *)y; return u < w ? -1 : u > w; }

int main(void) {
    /* 1. collision in the column map: birthday search, sort (output, input) pairs and look for equal outputs */
    enum { N = 1 << 20 };
    uint64_t *pr = malloc((size_t)N * 8);
    for (int t = 0; t < N; t++) { uint32_t c = rnd32(); pr[t] = (uint64_t)col(c) << 32 | c; }
    qsort(pr, N, 8, cmp64);
    uint32_t a = 0, b = 0; int found = 0, pairs = 0;
    for (int t = 1; t < N; t++)
        if ((pr[t] >> 32) == (pr[t - 1] >> 32) && (uint32_t)pr[t] != (uint32_t)pr[t - 1]) {
            pairs++; if (!found) { a = (uint32_t)pr[t - 1]; b = (uint32_t)pr[t]; found = 1; } }
    printf("colliding column pairs among %d random columns: %d\n", N, pairs);
    if (!found) { printf("no column collision found\n"); return 1; }
    printf("column collision: %08x and %08x both -> %08x\n", a, b, col(a));

    /* round key 0 for this key (AES_Process runs the key schedule) */
    uint8_t key[16] = "nguyenvanminh107", tmp[16] = {0}, k[16];
    memcpy(k, key, 16); AES_Process(tmp, k);
    uint8_t rk0[16]; memcpy(rk0, g_W_key, 16);

    /* permutation of ShiftRows, then its inverse */
    uint8_t perm[16]; for (int i = 0; i < 16; i++) perm[i] = (uint8_t)i;
    shift_rows(perm);                              /* after[i] = before[perm[i]] */

    uint8_t p[2][16];
    for (int v = 0; v < 2; v++) {
        uint8_t after[16], before[16];
        for (int i = 0; i < 16; i++) after[i] = (uint8_t)(0x11 * i + 5);   /* columns 1-3: arbitrary, identical */
        uint32_t c = v ? b : a;
        for (int r = 0; r < 4; r++) after[r] = (uint8_t)(c >> (8 * r));  /* column 0 = a or b */
        for (int i = 0; i < 16; i++) before[perm[i]] = after[i];          /* undo ShiftRows */
        for (int i = 0; i < 16; i++) {
            uint8_t sb = (uint8_t)(171 * (uint8_t)(before[i] - 7));       /* undo 3x+7 (171 = 3^-1 mod 256) */
            p[v][i] = (uint8_t)(sb - rk0[i]);                              /* undo +RK0 */
        }
    }

    uint8_t c0[16], c1[16], k0[16], k1[16];
    memcpy(c0, p[0], 16); memcpy(c1, p[1], 16); memcpy(k0, key, 16); memcpy(k1, key, 16);
    AES_Process(c0, k0); AES_Process(c1, k1);
    printf("plaintext A: "); for (int i = 0; i < 16; i++) printf("%02x", p[0][i]); printf("\n");
    printf("plaintext B: "); for (int i = 0; i < 16; i++) printf("%02x", p[1][i]); printf("\n");
    printf("cipher    A: "); for (int i = 0; i < 16; i++) printf("%02x", c0[i]); printf("\n");
    printf("cipher    B: "); for (int i = 0; i < 16; i++) printf("%02x", c1[i]); printf("\n");
    printf("plaintexts differ: %s; ciphertexts equal: %s\n", memcmp(p[0], p[1], 16) ? "yes" : "no",
           memcmp(c0, c1, 16) ? "no" : "YES");
    return 0;
}
