#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include "core_v_mini_mcu.h"
#include "mmio.h"
#include "gr_heep.h"            // CONTAINS ALL THE DEFINES
#include "efpga_config_regs.h"

// Region of the efpga config register interface
static mmio_region_t efpga_config_base;


int main(void) {
    efpga_config_base = mmio_region_from_addr(FABULOUS_EFPGA_CONFIG_PERIPH_START_ADDRESS);

    // Programming the eFPGA from the bitstream in SRAM1
    int nbr_config_words = 5000;
    while ((mmio_region_read32(efpga_config_base, EFPGA_CONFIG_STATUS_REG_OFFSET) & (1 << EFPGA_CONFIG_STATUS_CFG_SYNC_BIT)));
    // Launching DMA transaction

    // Write the values
    for (int i = 0; i < 10; i += 4) {
        // Execute custom instruction
        int a = i*10;
        int b = i+1;
        int c;
        __asm__ volatile (".insn r 0x5b, 0, 13, %0, %1, %2" : "=r" (c)
                                                            : "r" (a),
                                                              "r" (b));
        printf("Result=%d\n", c);
    }

    return EXIT_SUCCESS;
}
