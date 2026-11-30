#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include "core_v_mini_mcu.h"
#include "gr_heep.h"            // CONTAINS ALL THE DEFINES
#include "gpio.h"
#include "mmio.h"
#include "dma.h"
#include "efpga_config_regs.h"


/*
 *  This file is part of the ChaCha20 library (https://github.com/marcizhu/ChaCha20)
 *
 *  Copyright (C) 2022 Marc Izquierdo
 *
 *  Permission is hereby granted, free of charge, to any person obtaining a
 *  copy of this software and associated documentation files (the "Software"),
 *  to deal in the Software without restriction, including without limitation
 *  the rights to use, copy, modify, merge, publish, distribute, sublicense,
 *  and/or sell copies of the Software, and to permit persons to whom the
 *  Software is furnished to do so, subject to the following conditions:
 *
 *  The above copyright notice and this permission notice shall be included in
 *  all copies or substantial portions of the Software.
 *
 *  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 *  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 *  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 *  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 *  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
 *  FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
 *  DEALINGS IN THE SOFTWARE.
 *
 *  Modification notice: This file uses the above library and adapt it with X-HEEP.
 *
 */

#define PRINTF(fmt, ...)    printf(fmt, ## __VA_ARGS__)
typedef uint8_t key256_t[32];
typedef uint8_t nonce96_t[12];
typedef struct
{
	uint32_t state[4*4];
	uint32_t keystream[4*4];
	uint32_t idx;
} ChaCha20_Ctx;
#define CHACHA20_CONSTANT       "expand 32-byte k"
#define CHACHA20_ROTL(x, n)     (((x) << (n)) | ((x) >> (32 - (n))))
// #define CHACHA20_ROTL(x, n)                        \
// ({                                                 \
//     uint32_t __r;                                  \
//     asm volatile (                                 \
//         "rori %0, %1, %2"                          \
//         : "=r"(__r)                                \
//         : "r"(x), "i"(32 - (n))                    \
//     );                                             \
//     __r;                                           \
// })
#define CHACHA20_QR(a, b, c, d)               \
	a += b; d ^= a; d = CHACHA20_ROTL(d, 16); \
	c += d; b ^= c; b = CHACHA20_ROTL(b, 12); \
	a += b; d ^= a; d = CHACHA20_ROTL(d,  8); \
	c += d; b ^= c; b = CHACHA20_ROTL(b,  7)
static uint32_t pack4(const uint8_t* a)
{
	uint32_t res =
		  (uint32_t)a[0] << 0 * 8
		| (uint32_t)a[1] << 1 * 8
		| (uint32_t)a[2] << 2 * 8
		| (uint32_t)a[3] << 3 * 8;

    // uint32_t b0 = a[0];
    // uint32_t b1 = a[1];
    // uint32_t b2 = a[2];
    // uint32_t b3 = a[3];
    // uint32_t lo, hi, res;
    // __asm__ (
    //     "packh %0, %3, %4\n\t"
    //     "packh %1, %5, %6\n\t"
    //     "pack  %2, %0, %1"
    //     : "=&r"(lo), "=&r"(hi), "=&r"(res)
    //     : "r"(b0), "r"(b1), "r"(b2), "r"(b3)
    // );
	return res;
}
static void ChaCha20_block_next(const uint32_t in[16], uint32_t out[16], uint8_t** keystream)
{
	for(int i = 0; i < 4*4; i++)
		out[i] = in[i];

	// Round 1/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]); // Column 0
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]); // Column 1
	CHACHA20_QR(out[2], out[6], out[10], out[14]); // Column 2
	CHACHA20_QR(out[3], out[7], out[11], out[15]); // Column 3
	CHACHA20_QR(out[0], out[5], out[10], out[15]); // Diagonal 1 (main diagonal)
	CHACHA20_QR(out[1], out[6], out[11], out[12]); // Diagonal 2
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]); // Diagonal 3
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]); // Diagonal 4

	// Round 2/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 3/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 4/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 5/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 6/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 7/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 8/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 9/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	// Round 10/10
	CHACHA20_QR(out[0], out[4], out[ 8], out[12]);
	CHACHA20_QR(out[1], out[5], out[ 9], out[13]);
	CHACHA20_QR(out[2], out[6], out[10], out[14]);
	CHACHA20_QR(out[3], out[7], out[11], out[15]);
	CHACHA20_QR(out[0], out[5], out[10], out[15]);
	CHACHA20_QR(out[1], out[6], out[11], out[12]);
	CHACHA20_QR(out[2], out[7], out[ 8], out[13]);
	CHACHA20_QR(out[3], out[4], out[ 9], out[14]);

	for(int i = 0; i < 4*4; i++)
		out[i] += in[i];

	if(keystream != NULL)
		*keystream = (uint8_t*)out;
}
void ChaCha20_init(ChaCha20_Ctx* ctx, const key256_t key, const nonce96_t nonce, uint32_t count)
{
	ctx->state[ 0] = pack4((const uint8_t*)CHACHA20_CONSTANT + 0 * 4);
	ctx->state[ 1] = pack4((const uint8_t*)CHACHA20_CONSTANT + 1 * 4);
	ctx->state[ 2] = pack4((const uint8_t*)CHACHA20_CONSTANT + 2 * 4);
	ctx->state[ 3] = pack4((const uint8_t*)CHACHA20_CONSTANT + 3 * 4);
	ctx->state[ 4] = pack4(key + 0 * 4);
	ctx->state[ 5] = pack4(key + 1 * 4);
	ctx->state[ 6] = pack4(key + 2 * 4);
	ctx->state[ 7] = pack4(key + 3 * 4);
	ctx->state[ 8] = pack4(key + 4 * 4);
	ctx->state[ 9] = pack4(key + 5 * 4);
	ctx->state[10] = pack4(key + 6 * 4);
	ctx->state[11] = pack4(key + 7 * 4);
	ctx->state[12] = count;
	ctx->state[13] = pack4(nonce + 0 * 4);
	ctx->state[14] = pack4(nonce + 1 * 4);
	ctx->state[15] = pack4(nonce + 2 * 4);

	ctx->idx = 0;
}
void ChaCha20_xor(ChaCha20_Ctx* ctx, uint8_t* buffer, size_t bufflen)
{
	uint8_t* keystream = (uint8_t*)ctx->keystream;

	for(size_t i = 0; i < bufflen; i++)
	{
		if(ctx->idx % 64 == 0)
		{
			ChaCha20_block_next(ctx->state, ctx->keystream, &keystream);
			ctx->state[12]++;
			ctx->idx = 0;

			if(ctx->state[12] == 0)
			{
				ctx->state[13]++;
			}
		}

		buffer[i] = buffer[i] ^ keystream[ctx->idx++];
	}
}




// Region of the efpga config register interface
static mmio_region_t efpga_config_base;

// Setup of the DMA transaction
const uint32_t nbr_config_words = 5000;
const uint32_t src_addr = RAM1_START_ADDRESS;
const uint32_t dst_addr = FABULOUS_EFPGA_CONFIG_OBI_START_ADDRESS;

dma_target_t tgt_src = {
  .ptr = (uint8_t *) src_addr,
  .inc_d1_du = 1,
  .inc_d2_du = 0,
  .type = DMA_DATA_TYPE_WORD,
  .trig = DMA_TRIG_MEMORY,
  .env = NULL
};

dma_target_t tgt_dst = {
  .ptr = (uint8_t *) dst_addr,
  .inc_d1_du = 0,
  .inc_d2_du = 0,
  .type = DMA_DATA_TYPE_WORD,
  .trig = DMA_TRIG_MEMORY,
  .env = NULL
};

dma_trans_t trans = {
  .src = &tgt_src,
  .dst = &tgt_dst,
  .src_type = DMA_DATA_TYPE_WORD,
  .dst_type = DMA_DATA_TYPE_WORD,
  .src_addr = NULL,
  .size_d1_du = nbr_config_words,
  .mode = DMA_TRANS_MODE_SINGLE,
  .win_du = 0,
  .sign_ext = 0,
  .end = DMA_TRANS_END_INTR_WAIT,
  .dim = DMA_DIM_CONF_1D,
  .flags = 0x0
};

// DMA helper
dma_config_flags_t run_dma_trans(dma_trans_t *ptrans)
{
  dma_config_flags_t res;
  
  res = dma_validate_transaction(ptrans, DMA_ENABLE_REALIGN, DMA_PERFORM_CHECKS_INTEGRITY);
  res |= dma_load_transaction(ptrans);
  res |= dma_launch(ptrans);

  return res;
} 

// Main entry
int main(void) {
    // Init
    dma_init(NULL);
    efpga_config_base = mmio_region_from_addr(FABULOUS_EFPGA_CONFIG_REGS_PERIPH_START_ADDRESS);

    // Programming the eFPGA from the bitstream in SRAM1
    // Setting up OBI config NOTE: OK to do because there only is the obi_cfg bit
    mmio_region_write32(efpga_config_base, EFPGA_CONFIG_REGS_CTRL_REG_OFFSET, (1 << EFPGA_CONFIG_REGS_CTRL_OBI_CFG_BIT)); // Write DEADBEEF
    // Making sure eFPGA is not being configured
    while ((mmio_region_read32(efpga_config_base, EFPGA_CONFIG_REGS_STATUS_REG_OFFSET) & (1 << EFPGA_CONFIG_REGS_STATUS_CFG_SYNC_BIT)));
    // Launching DMA transaction
    dma_config_flags_t result = run_dma_trans(&trans);

    while (!dma_is_ready(0)) {}

    if (result != 0)
    {
      printf("Error! DMA transaction failed with code: %d\n", result);
      return 1;
    }

    // Setup GPIO
    #define GPIO_1 1
    #define GPIO_2 2
    gpio_result_t gpio_res;
    gpio_cfg_t pin_cfg_1 = {
        .pin = GPIO_1,
        .mode = GpioModeOutPushPull
    };
    gpio_res = gpio_config (pin_cfg_1);
    if (gpio_res != GpioOk)
        PRINTF("Gpio 1 initialization failed!\n");
    gpio_cfg_t pin_cfg_2 = {
        .pin = GPIO_2,
        .mode = GpioModeOutPushPull
    };
    gpio_res = gpio_config (pin_cfg_2);
    if (gpio_res != GpioOk)
        PRINTF("Gpio 2 initialization failed!\n");

    // Start the computation
	key256_t key = {
		0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
		0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f,
		0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17,
		0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f,
	};

	nonce96_t nonce = {
		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x4a,
		0x00, 0x00, 0x00, 0x00
	};

	uint32_t count = 0x00000001;

	uint8_t data[] = {
		0x4c, 0x61, 0x64, 0x69, 0x65, 0x73, 0x20, 0x61,
		0x6e, 0x64, 0x20, 0x47, 0x65, 0x6e, 0x74, 0x6c,
		0x65, 0x6d, 0x65, 0x6e, 0x20, 0x6f, 0x66, 0x20,
		0x74, 0x68, 0x65, 0x20, 0x63, 0x6c, 0x61, 0x73,
		0x73, 0x20, 0x6f, 0x66, 0x20, 0x27, 0x39, 0x39,
		0x3a, 0x20, 0x49, 0x66, 0x20, 0x49, 0x20, 0x63,
		0x6f, 0x75, 0x6c, 0x64, 0x20, 0x6f, 0x66, 0x66,
		0x65, 0x72, 0x20, 0x79, 0x6f, 0x75, 0x20, 0x6f,
		0x6e, 0x6c, 0x79, 0x20, 0x6f, 0x6e, 0x65, 0x20,
		0x74, 0x69, 0x70, 0x20, 0x66, 0x6f, 0x72, 0x20,
		0x74, 0x68, 0x65, 0x20, 0x66, 0x75, 0x74, 0x75,
		0x72, 0x65, 0x2c, 0x20, 0x73, 0x75, 0x6e, 0x73,
		0x63, 0x72, 0x65, 0x65, 0x6e, 0x20, 0x77, 0x6f,
		0x75, 0x6c, 0x64, 0x20, 0x62, 0x65, 0x20, 0x69,
		0x74, 0x2e,
	};

    printf("Starting encryption\n");

    ChaCha20_Ctx ctx;
    gpio_write(GPIO_1, true);
    ChaCha20_init(&ctx, key, nonce, count);
    gpio_write(GPIO_2, true);
    ChaCha20_xor(&ctx, data, sizeof(data));
    gpio_write(GPIO_2, false);
    gpio_write(GPIO_1, false);

    printf("Starting decryption\n");

    gpio_write(GPIO_1, true);
    ChaCha20_init(&ctx, key, nonce, count);
    gpio_write(GPIO_2, true);
    ChaCha20_xor(&ctx, data, sizeof(data));
    gpio_write(GPIO_2, false);
    gpio_write(GPIO_1, false);

    return EXIT_SUCCESS;
}

