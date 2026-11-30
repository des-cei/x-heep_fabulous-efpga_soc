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

uint32_t A[10] = {
  10,
  20,
  30,
  40,
  50,
  60,
  70,
  80,
  90,
  100
};

uint32_t B[10] = {
  1,
  2,
  3,
  4,
  5,
  6,
  7,
  8,
  9,
  10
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
    uint32_t C_base;
    uint32_t C_custom;

    uint32_t a_bits, b_bits, soft_bits;

    for (int i = 0; i < 10; i += 1) {
      // Take the addresses
      int *a = &A[i];
      int *b = &B[i];

      // Base
      int val1, val2;
      gpio_write(GPIO_1, true);
      __asm__ volatile (
          "lw %0, 0(%3)\n\t"
          "lw %1, 0(%4)\n\t"
          "add %2, %0, %1"
          : "=&r" (val1), "=&r" (val2), "=&r" (C_base)
          : "r" (a), "r" (b)
      );
      gpio_write(GPIO_1, false);

      // Custom
      gpio_write(GPIO_2, true);
      __asm__ volatile (
          ".insn r 0x5b, 0, 0, %0, %1, %2"
          : "=r" (C_custom)
          : "r" (a), "r" (b)
      );
      gpio_write(GPIO_2, false);

      // Print raw hexadecimal representations
      printf("%d | %d\n", C_base, C_custom);
    }

    return EXIT_SUCCESS;
}
