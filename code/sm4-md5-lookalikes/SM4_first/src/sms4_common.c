#include <stdint.h>
#include "sms4_lcl.h"

uint8_t SBOX[256] = { 0 };

uint32_t SBOX32L[256 * 256];
uint32_t SBOX32H[256 * 256];

void sms4_init_sbox32(void)
{
	int i, j;
	uint32_t a;

	for (i = 0; i < 256; i++) {
		for (j = 0; j < 256; j++) {
			a = SBOX[i] << 8 | SBOX[j];
			SBOX32L[(i << 8) + j] = a;
			SBOX32H[(i << 8) + j] = a << 16;
		}
	}
}
