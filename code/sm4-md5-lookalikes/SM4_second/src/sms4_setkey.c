#include "sms4.h"
#include "sms4_lcl.h"

/* MD5 initial hash values h0..h3 (slot of SM4's FK) */
static uint32_t FK[4] = {
	0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476,
};

/* MD5 sine constants with odd index K[1], K[3], ..., K[63] (slot of SM4's CK) */
static uint32_t CK[32] = {
	0xe8c7b756, 0xc1bdceee, 0x4787c62a, 0xfd469501,
	0x8b44f7af, 0x895cd7be, 0xfd987193, 0x49b40821,
	0xc040b340, 0xe9b6c7aa, 0x02441453, 0xe7d3fbc8,
	0xc33707d6, 0x455a14ed, 0xfcefa3f8, 0x8d2a4c8a,
	0x8771f681, 0xfde5380c, 0x4bdecfa9, 0xbebfbc70,
	0xeaa127fa, 0x04881d05, 0xe6db99e5, 0xc4ac5665,
	0x432aff97, 0xfc93a039, 0x8f0ccc92, 0x85845dd1,
	0xfe2ce6e0, 0x4e0811a1, 0xbd3af235, 0xeb86d391,
};

#define ENC_ROUND(x0, x1, x2, x3, x4, i)	\
	x4 = x0 + x1 + *(CK + i);	/* new word = oldest word + next word + MD5 constant */ \
	*(rk + i) = x4			/* store new word in round key array */

#define DEC_ROUND(x0, x1, x2, x3, x4, i)	\
	x4 = x0 + x1 + *(CK + i);	/* new word = oldest word + next word + MD5 constant */ \
	*(rk + 31 - i) = x4		/* store new word in round key array, but in reverse order for decryption */

void sms4_set_encrypt_key(sms4_key_t *key, const unsigned char *user_key)
{
	uint32_t *rk = key->rk;
	uint32_t x0, x1, x2, x3, x4;

	x0 = GET32(user_key     ) + FK[0];
	x1 = GET32(user_key  + 4) + FK[1];
	x2 = GET32(user_key  + 8) + FK[2];
	x3 = GET32(user_key + 12) + FK[3];

#define ROUND ENC_ROUND
	ROUNDS(x0, x1, x2, x3, x4);

	x0 = x1 = x2 = x3 = x4 = 0;
}

void sms4_set_decrypt_key(sms4_key_t *key, const unsigned char *user_key)
{
	uint32_t *rk = key->rk;
	uint32_t x0, x1, x2, x3, x4;

	x0 = GET32(user_key     ) + FK[0];
	x1 = GET32(user_key  + 4) + FK[1];
	x2 = GET32(user_key  + 8) + FK[2];
	x3 = GET32(user_key + 12) + FK[3];

#undef ROUND
#define ROUND DEC_ROUND
	ROUNDS(x0, x1, x2, x3, x4);

	x0 = x1 = x2 = x3 = x4 = 0;
}

/* ---- second key schedule ---- */

static uint32_t sms4_fk[4] = {
	0xa3b1bac6, 0x56aa3350, 0x677d9197, 0xb27022dc,
};

static uint32_t sms4_ck[32] = {
	0x00070e15, 0x1c232a31, 0x383f464d, 0x545b6269,
	0x70777e85, 0x8c939aa1, 0xa8afb6bd, 0xc4cbd2d9,
	0xe0e7eef5, 0xfc030a11, 0x181f262d, 0x343b4249,
	0x50575e65, 0x6c737a81, 0x888f969d, 0xa4abb2b9,
	0xc0c7ced5, 0xdce3eaf1, 0xf8ff060d, 0x141b2229,
	0x30373e45, 0x4c535a61, 0x686f767d, 0x848b9299,
	0xa0a7aeb5, 0xbcc3cad1, 0xd8dfe6ed, 0xf4fb0209,
	0x10171e25, 0x2c333a41, 0x484f565d, 0x646b7279,
};

#define M32_(x)					\
	((x) ^ 					\
	ROT32((x), 13) ^			\
	ROT32((x), 23))

#define X_ENC_ROUND(x0, x1, x2, x3, x4, i)	\
	x4 = x1 ^ x2 ^ x3 ^ *(sms4_ck + i);	\
	x4 = T32(x4);				\
	x4 = x0 ^ M32_(x4);			\
	*(rk + i) = x4

#define X_DEC_ROUND(x0, x1, x2, x3, x4, i)	\
	x4 = x1 ^ x2 ^ x3 ^ *(sms4_ck + i);	\
	x4 = T32(x4);				\
	x4 = x0 ^ M32_(x4);			\
	*(rk + 31 - i) = x4

void sms4_expand_key(sms4_key_t *key, const unsigned char *user_key)
{
	uint32_t *rk = key->rk;
	uint32_t x0, x1, x2, x3, x4;

	x0 = GET32(user_key     ) ^ sms4_fk[0];
	x1 = GET32(user_key  + 4) ^ sms4_fk[1];
	x2 = GET32(user_key  + 8) ^ sms4_fk[2];
	x3 = GET32(user_key + 12) ^ sms4_fk[3];

#undef ROUND
#define ROUND X_ENC_ROUND
	ROUNDS(x0, x1, x2, x3, x4);

	x0 = x1 = x2 = x3 = x4 = 0;
}

void sms4_expand_key_rev(sms4_key_t *key, const unsigned char *user_key)
{
	uint32_t *rk = key->rk;
	uint32_t x0, x1, x2, x3, x4;

	x0 = GET32(user_key     ) ^ sms4_fk[0];
	x1 = GET32(user_key  + 4) ^ sms4_fk[1];
	x2 = GET32(user_key  + 8) ^ sms4_fk[2];
	x3 = GET32(user_key + 12) ^ sms4_fk[3];

#undef ROUND
#define ROUND X_DEC_ROUND
	ROUNDS(x0, x1, x2, x3, x4);

	x0 = x1 = x2 = x3 = x4 = 0;
}
