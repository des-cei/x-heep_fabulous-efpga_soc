#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include "core_v_mini_mcu.h"
#include "mmio.h"
#include "gr_heep.h"            // CONTAINS ALL THE DEFINES
#include "efpga_config_regs.h"

static mmio_region_t efpga_config_base;

int main(void) {
    efpga_config_base = mmio_region_from_addr(FABULOUS_EFPGA_CONFIG_REGS_PERIPH_START_ADDRESS);

    while ((mmio_region_read32(efpga_config_base, EFPGA_CONFIG_REGS_STATUS_REG_OFFSET) & (1 << EFPGA_CONFIG_REGS_STATUS_CFG_SYNC_BIT)));

    // Write the values
    for (int i = 0; i < 100; i += 4) {
        *(int*)(FABULOUS_EFPGA_FABRIC_OBI_START_ADDRESS + i) = i;
    }

    // Read the values
    for (int i = 0; i < 100; i += 4) {
        int value = *(int*)(FABULOUS_EFPGA_FABRIC_OBI_START_ADDRESS + i);
        printf("Value: %d\n", value);
    }

    return EXIT_SUCCESS;
}
