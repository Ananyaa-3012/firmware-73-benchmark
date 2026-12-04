/* Why AES_fourth is not a cipher (not invertible), and how its differences behave.
 * Merged 2026-12-04 from fourth_collision.c and cipher_props.c (same code, one copy of AES_fourth's column map;
 * each check keeps its original random generator and seed, so the recorded results reproduce).
 *
 * Usage:  fourth_noninvertible collision   build two plaintexts that encrypt to the same ciphertext (AES_fourth)
 *         fourth_noninvertible column      count collisions of AES_fourth's MixColumns' column map over all 2^32 inputs
 *         fourth_noninvertible diff        how many distinct output differences a fixed input difference gives
 *                                          (works for any program linked in, e.g. AES_real or AES_fourth)
 *
 * Build (from the project root; SRC = source_dir in the aes_dynamic config), linking ONE program's objects:
 *   clang -O2 -w -Dmain=orig_main -I$SRC -c $SRC/AES_fourth.c $SRC/aes_key_schedule.c
 *   clang -O2 -w code/aes-matmul-lookalikes/dynamic/fourth_noninvertible.c AES_fourth.o aes_key_schedule.o \
 *         -o fourth_noninvertible
 *
 * Results 2026-10-28:
 *   collision: plaintexts c9e2c3ae...9cd9 and 33e2c3ae...9c0e both encrypt to 874c75a9...9eb7
 *   column:    1,499,032,518 collisions over 2^32 inputs (not invertible)
 *   diff:      additive and XOR differences give 20000/20000 distinct outputs for AES_fourth and AES_real */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void AES_Process(uint8_t *data, uint8_t *key);
extern uint8_t g_W_key[];                         /* expanded key, filled by key_schedule inside AES_Process */

/* ---- AES_fourth's MixColumns' column function, copied verbatim from AES_fourth.c ---- */
static uint8_t m2(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; return (uint8_t)r; }
static uint8_t m3(uint8_t b) { uint16_t pos = 2 * b, r; if (pos > 0xff) r = pos - 0x11B; else r = pos; r += b; return (uint8_t)r; }
static uint32_t col(uint32_t c) {
    uint8_t a0 = c, a1 = c >> 8, a2 = c >> 16, a3 = c >> 24;
    uint8_t o0 = m2(a0) + m3(a1) + a2 + a3, o1 = m2(a1) + m3(a2) + a0 + a3,
            o2 = m2(a2) + m3(a3) + a0 + a1, o3 = m2(a3) + m3(a0) + a2 + a1;
    return o0 | o1 << 8 | (uint32_t)o2 << 16 | (uint32_t)o3 << 24;
}

/* ================= collision: two plaintexts, one ciphertext (was fourth_collision.c) =================
 * 1. find two 4-byte columns a != b with MixColumns'(a) == MixColumns'(b);
 * 2. build round-1 states (after ShiftRows) that differ only in column 0 (a vs b);
 * 3. undo ShiftRows, SubBytes (3x+7, inverse 171*(y-7)) and the initial AddRoundKey (+RK0) to get plaintexts;
 * 4. encrypt both with the program's own AES_Process and compare. */
static uint64_t s32 = 0x9E3779B97F4A7C15ull;
static uint32_t rnd32(void) { s32 ^= s32 << 13; s32 ^= s32 >> 7; s32 ^= s32 << 17; return (uint32_t)(s32 >> 16); }

/* ShiftRows exactly as in AES_fourth.c: state[4*column + row]; row j rotated left j times */
static void shift_rows(uint8_t *ip) {
    for (int j = 0; j < 4; j++)
        for (int i = j; i > 0; i--) {
            uint8_t pos = ip[j]; ip[j] = ip[4 + j]; ip[4 + j] = ip[8 + j]; ip[8 + j] = ip[12 + j]; ip[12 + j] = pos;
        }
}

static int cmp64(const void *x, const void *y) { uint64_t u = *(const uint64_t *)x, w = *(const uint64_t *)y; return u < w ? -1 : u > w; }

static int run_collision(void) {
    enum { N = 1 << 20 };
    uint64_t *pr = malloc((size_t)N * 8);
    for (int t = 0; t < N; t++) { uint32_t c = rnd32(); pr[t] = (uint64_t)col(c) << 32 | c; }
    qsort(pr, N, 8, cmp64);
    uint32_t a = 0, b = 0; int found = 0, pairs = 0;
    for (int t = 1; t < N; t++)
        if ((pr[t] >> 32) == (pr[t - 1] >> 32) && (uint32_t)pr[t] != (uint32_t)pr[t - 1]) {
            pairs++; if (!found) { a = (uint32_t)pr[t - 1]; b = (uint32_t)pr[t]; found = 1; } }
    free(pr);
    printf("colliding column pairs among %d random columns: %d\n", N, pairs);
    if (!found) { printf("no column collision found\n"); return 1; }
    printf("column collision: %08x and %08x both -> %08x\n", a, b, col(a));

    uint8_t key[16] = "nguyenvanminh107", tmp[16] = {0}, k[16];
    memcpy(k, key, 16); AES_Process(tmp, k);                 /* runs the key schedule */
    uint8_t rk0[16]; memcpy(rk0, g_W_key, 16);

    uint8_t perm[16]; for (int i = 0; i < 16; i++) perm[i] = (uint8_t)i;
    shift_rows(perm);                                        /* after[i] = before[perm[i]] */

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

/* ================= column: exhaustive column-map test (was cipher_props.c -DCOLUMN_TEST) ================= */
static int run_column(void) {
    uint8_t *seen = calloc(1u << 29, 1);                     /* 2^32 bits */
    long long dup = 0;
    for (uint64_t c = 0; c < (1ull << 32); c++) {
        uint32_t o = col((uint32_t)c);
        if (seen[o >> 3] >> (o & 7) & 1) dup++; else seen[o >> 3] |= 1 << (o & 7);
    }
    free(seen);
    printf("column map: %lld collisions over 2^32 inputs -> %s\n", dup, dup ? "NOT invertible" : "bijective");
    return 0;
}

/* ================= diff: distinct output differences (was cipher_props.c) =================
 * For a fixed input difference (+1 mod 256, or XOR 1, on byte 0), how many DISTINCT output differences appear over
 * N random inputs? An affine map over Z/256 gives exactly 1; a strong cipher gives ~N. */
static uint64_t s8 = 0x243F6A8885A308D3ull;
static uint8_t rnd8(void) { s8 ^= s8 << 13; s8 ^= s8 >> 7; s8 ^= s8 << 17; return (uint8_t)(s8 >> 24); }

static int cmp16(const void *a, const void *b) { return memcmp(a, b, 16); }

static long distinct_diffs(int n, int use_xor) {
    uint8_t (*d)[16] = malloc((size_t)n * 16), key[16];
    for (int i = 0; i < 16; i++) key[i] = rnd8();
    for (int t = 0; t < n; t++) {
        uint8_t x[16], y[16], k1[16], k2[16];
        for (int i = 0; i < 16; i++) x[i] = rnd8();
        memcpy(y, x, 16);
        if (use_xor) y[0] ^= 1; else y[0] += 1;
        memcpy(k1, key, 16); memcpy(k2, key, 16);
        AES_Process(x, k1); AES_Process(y, k2);
        for (int i = 0; i < 16; i++) d[t][i] = use_xor ? (uint8_t)(y[i] ^ x[i]) : (uint8_t)(y[i] - x[i]);
    }
    qsort(d, n, 16, cmp16);
    long u = n ? 1 : 0;
    for (int t = 1; t < n; t++) if (memcmp(d[t], d[t - 1], 16)) u++;
    free(d);
    return u;
}

static int run_diff(void) {
    int n = 20000;
    printf("additive diff (+1 on byte 0): %ld distinct output differences of %d\n", distinct_diffs(n, 0), n);
    printf("xor diff (bit 0 of byte 0):   %ld distinct output differences of %d\n", distinct_diffs(n, 1), n);
    return 0;
}

int main(int argc, char **argv) {
    const char *mode = argc > 1 ? argv[1] : "";
    if (!strcmp(mode, "collision")) return run_collision();
    if (!strcmp(mode, "column"))    return run_column();
    if (!strcmp(mode, "diff"))      return run_diff();
    fprintf(stderr, "usage: %s collision|column|diff\n", argv[0]);
    return 2;
}
