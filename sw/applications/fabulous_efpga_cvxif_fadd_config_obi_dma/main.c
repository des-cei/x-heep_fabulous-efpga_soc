#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include "core_v_mini_mcu.h"
#include "gr_heep.h"            // CONTAINS ALL THE DEFINES
#include "gpio.h"
#include "mmio.h"
#include "dma.h"
#include "efpga_config_regs.h"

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

float A[10] = {
    0x1.123456p-126f,
    0x1.abcdefp-105f,
    0x1.765432p-82f,
    0x1.234567p-58f,
    0x1.fedcbap-34f,
    0x1.456789p-10f,
    0x1.987654p+14f,
    0x1.abcde1p+38f,
    0x1.13579bp+62f,
    0x1.2468acp+86f
};

float B[10] = {
    0x1.876543p-121f,
    0x1.123456p-111f,
    0x1.abcdefp-75f,
    0x1.765432p-65f,
    0x1.234567p-29f,
    0x1.fedcbap-17f,
    0x1.456789p+21f,
    0x1.987654p+32f,
    0x1.abcdefp+69f,
    0x1.13579bp+80f
};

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
    // 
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
        printf("Gpio 1 initialization failed!\n");
    gpio_cfg_t pin_cfg_2 = {
        .pin = GPIO_2,
        .mode = GpioModeOutPushPull
    };
    gpio_res = gpio_config (pin_cfg_2);
    if (gpio_res != GpioOk)
        printf("Gpio 2 initialization failed!\n");

    // Offloading the instructions
    float C_soft_val;
    uint32_t C_hard_val;

    uint32_t a_bits, b_bits, soft_bits;

    for (int i = 0; i < 10; i += 1) {
      // Software emulation
      gpio_write(GPIO_1, true);
      C_soft_val = A[i] + B[i];
      gpio_write(GPIO_1, false);

      // Execute custom instruction
      memcpy(&a_bits, &A[i], sizeof(a_bits));
      memcpy(&b_bits, &B[i], sizeof(b_bits));

      gpio_write(GPIO_2, true);
      __asm__ volatile (".insn r 0x53, 0, 0, %0, %1, %2" : "=r" (C_hard_val)
                                                            : "r" (a_bits),
                                                              "r" (b_bits));
      gpio_write(GPIO_2, false);

      // Print raw hexadecimal representations
      memcpy(&soft_bits, &C_soft_val, sizeof(soft_bits));
      printf("0x%08" PRIx32
             " | 0x%08" PRIx32 "\n",
             soft_bits, C_hard_val);
    }

    return EXIT_SUCCESS;
}
