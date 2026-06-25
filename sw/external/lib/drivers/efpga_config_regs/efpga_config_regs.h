// Generated register defines for efpga_config_regs

#ifndef _EFPGA_CONFIG_REGS_REG_DEFS_
#define _EFPGA_CONFIG_REGS_REG_DEFS_

#ifdef __cplusplus
extern "C" {
#endif
// Register width
#define EFPGA_CONFIG_REGS_PARAM_REG_WIDTH 32

// Bitstream word for the configuration of the eFPGA.
#define EFPGA_CONFIG_REGS_CFG_WORD_REG_OFFSET 0x0

// Control register. OBI_CFG enables config through the DMA interface.
#define EFPGA_CONFIG_REGS_CTRL_REG_OFFSET 0x4
#define EFPGA_CONFIG_REGS_CTRL_OBI_CFG_BIT 0
#define EFPGA_CONFIG_REGS_CTRL_RESERVED_MASK 0x7fffffff
#define EFPGA_CONFIG_REGS_CTRL_RESERVED_OFFSET 1
#define EFPGA_CONFIG_REGS_CTRL_RESERVED_FIELD \
  ((bitfield_field32_t) { .mask = EFPGA_CONFIG_REGS_CTRL_RESERVED_MASK, .index = EFPGA_CONFIG_REGS_CTRL_RESERVED_OFFSET })

// Status register.
#define EFPGA_CONFIG_REGS_STATUS_REG_OFFSET 0x8
#define EFPGA_CONFIG_REGS_STATUS_DONE_BIT 0
#define EFPGA_CONFIG_REGS_STATUS_CFG_SYNC_BIT 1
#define EFPGA_CONFIG_REGS_STATUS_RESERVED_MASK 0x3fffffff
#define EFPGA_CONFIG_REGS_STATUS_RESERVED_OFFSET 2
#define EFPGA_CONFIG_REGS_STATUS_RESERVED_FIELD \
  ((bitfield_field32_t) { .mask = EFPGA_CONFIG_REGS_STATUS_RESERVED_MASK, .index = EFPGA_CONFIG_REGS_STATUS_RESERVED_OFFSET })

#ifdef __cplusplus
}  // extern "C"
#endif
#endif  // _EFPGA_CONFIG_REGS_REG_DEFS_
// End generated register defines for efpga_config_regs