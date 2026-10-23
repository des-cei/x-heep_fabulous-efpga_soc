#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="${SCRIPT_DIR}"

HEEP_DIR="${ROOT}/../../../x-heep"

REGTOOL="${HEEP_DIR}/hw/vendor/pulp_platform/register_interface\
/vendor/lowrisc_opentitan/util/regtool.py"

HJSON="${ROOT}/data/efpga_config_regs.hjson"
RTL_OUT="${ROOT}/rtl"

echo "[INFO] Generating efpga_config_regs_reg_pkg.sv ..."
python3 "${REGTOOL}" -r -t "${RTL_OUT}" "${HJSON}"

SW_OUT="${ROOT}/../../../../../sw/external/lib/drivers/efpga_config_regs"
mkdir -p "${SW_OUT}"
echo "[INFO] Generating efpga_config_regs.h ..."
python3 "${REGTOOL}" --cdefines \
    -o "${SW_OUT}/efpga_config_regs.h" "${HJSON}"

echo "[INFO] Done."
