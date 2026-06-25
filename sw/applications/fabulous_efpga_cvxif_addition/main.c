#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include "core_v_mini_mcu.h"
#include "mmio.h"
#include "gr_heep.h"            // CONTAINS ALL THE DEFINES
#include "efpga_config_regs.h"

static mmio_region_t efpga_config_base;

void write_efpga_config_word(int word) {
    mmio_region_write32(efpga_config_base, EFPGA_CONFIG_REGS_CFG_WORD_REG_OFFSET, word); // Write DEADBEEF

    /* Poll DONE */
    while (!(mmio_region_read32(efpga_config_base, EFPGA_CONFIG_REGS_STATUS_REG_OFFSET) & (1 << EFPGA_CONFIG_REGS_STATUS_DONE_BIT)));
}

int main(void) {
    efpga_config_base = mmio_region_from_addr(FABULOUS_EFPGA_CONFIG_REGS_PERIPH_START_ADDRESS);

    // Programming the eFPGA from the bitstream in SRAM1
    mmio_region_write32(efpga_config_base, EFPGA_CONFIG_REGS_CTRL_REG_OFFSET, 0); // Write 0 to disable OBI config
    int nbr_config_words = 5000;
    while ((mmio_region_read32(efpga_config_base, EFPGA_CONFIG_REGS_STATUS_REG_OFFSET) & (1 << EFPGA_CONFIG_REGS_STATUS_CFG_SYNC_BIT)));
    for (int i = 0; i < nbr_config_words * 4; i += 4) {
        write_efpga_config_word(*(int*)(RAM1_START_ADDRESS + i));
    }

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
