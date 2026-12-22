# GR-HEEP
This repository is based on the [GR-HEEP](https://github.com/x-heep/GR-HEEP) harness.

# Architecture
The goal is to add an eFPGA accelerator generated with the [FABulous](https://github.com/FPGA-Research/FABulous) framework to [X-HEEP](https://github.com/x-heep/x-heep).

## X-HEEP system
The CPU choosed is the cv32e20 to support the latest version of the CVXIF interface. On top of X-HEEP were added:
- 1 master interface from the eFPGA to the memory bus.
- 2 OBI slave interfaces from the memory bus to the eFPGA:
    - 1 for allowing eFPGA designs to access the memory and the peripherals.
    - 1 for allowing the CPU/DMA system to configure the eFPGA at high speed.
- 1 MMIO based register peripheral to access the config and program the eFPGA.

## FABulous eFPGA
The eFPGA is using custom tiles to implement interfaces and can be found under the `Tile` folder of the fabric. The config FSM and top level have been modified to allow for faster configuration and use the different interfaces and the JTAG.

# Simulation
## 1. Clone the repositories

Clone the FABulous eFPGA SoC repository:

```bash
git clone https://github.com/des-cei/x-heep_fabulous-efpga_soc.git
```

## 2. Compile the FABulous eFPGA user_design

First, navigate to the FABulous repository.

```bash
cd /path/to/fabulous/cloned/repo  # Wherever you want. The commit I use is f6ba5ce7d5545cc1eba96eb62c0443c9fe689611
```

Enter the Nix development environment:

```bash
nix develop
```

Then navigate to the eFPGA fabric directory of the X-HEEP repository:

```bash
cd /path/to/x-heep_fabulous-efpga_soc/
cd hw/fabulous_efpga/efpga_fabric/
```

Start the FABulous REPL:

```bash
fabulous .
```

Compile the eFPGA user design:

```bash
compile_design user_design/zfinx_fadd_cvxif/zfinx_fadd_cvxif.sv user_design/zfinx_fadd_cvxif/adder.v
```

This creates the `zfinx_fadd_cvxif.hex` bitstream under:

```text
hw/fabulous_efpga/efpga_fabric/Test/build/
```

### 2.1. Prepare the bitstream for simulation

The generated bitstream initially contains two hexadecimal characters (one byte) per line. For simulation, it must be reformatted to contain four bytes (one 32-bit word) per line.

For example, the original bitstream looks like this:

```text
00
aa
ff
01
00
00
00
01
...
```

The reformatted bitstream should look like this:

```text
00aaff01
00000001
...
```

In other words, take every four consecutive lines and concatenate their contents into a single line.

This can be done using Vim macros or a simple Python script.

**Important:** Before modifying the bitstream, copy it somewhere else to make sure that the original file is not deleted or overwritten.

## 3. Compile the CVE2 code

Exit the FABulous REPL and the FABulous Nix environment:

```bash
exit
exit
```

Navigate to the X-HEEP repository:

```bash
cd /path/to/x-heep_fabulous-efpga_soc/
```

Enter X-HEEP's Docker container:

```bash
make -C util/ docker-run
```

Inside the Docker container, navigate to the GR-HEEP repository and generate the MCU RTL and software headers/libraries:

```bash
cd ../gr-heep
make mcu-gen
```

Compile the application:

```bash
make app PROJECT=fabulous_efpga_cvxif_fadd_config_obi_dma LINKER=flash_load
```

## 4. Generate the Questa simulation target

Verilator did not handle the combinational loops of the eFPGA particularly well, so the Questa simulation target must be generated instead.

From the `gr-heep` base folder, run:

```bash
make questasim-build
```

In my case, this command fails because the environment variable `MODEL_TECH` was not defined. This is not an issue at this stage.

The command generates the simulation files inside the `build` folder.

Exit the Docker container:

```bash
exit
```

Navigate to the generated Questa simulation directory:

```bash
cd build/x-heep_systems_gr-heep_0/sim-modelsim
```

## 5. Prepare the Questa simulation files

### 5.1. Copy the eFPGA bitstream

Copy the generated and reformatted bitstream into the simulation directory.

For the example used in this procedure:

```bash
# Then copy the hw/fabulous_efpga/efpga_fabric/Test/build/zfinx_fadd_cvxif.hex in the build folder
sudo chmod -R 777 ../sim-modelsim  # Because the folder was created by su in the docker container
cp ../../../hw/fabulous_efpga/efpga_fabric/Test/build/zfinx_fadd_cvxif.hex .
```

The bitstream must contain four bytes per line, as explained in Section 2.1.

### 5.2. Modify the Edalize Tcl script

Modify the `edalize_build_rtl.tcl` file to add the `-sv` option to all the `vlog` commands.

Specifically, change:

```tcl
vlog -override_timescale ...
```

to:

```tcl
vlog -sv -override_timescale ...
```

This could only have been done with the eFPGA files, but it is easier to apply the modification to all the files.

This modification can be done using Vim macros, a Python script, or an editor with multicursor support.

## 6. Run the Questa simulation

Run the simulation using `make run-gui`, setting the required environment variables and `PLUSARGS`.

For example:

```bash
SALT_LICENSE_SERVER=path/to/questa/license.dat MODEL_TECH=path/to/questa/bin/ make run-gui PLUSARGS="boot_sel=1 execute_from_flash=0 firmware=../../../sw/build/main.hex bistream_hex=./zfinx_fadd_cvxif.hex"
```

Define `SALT_LICENSE_SERVER` and `MODEL_TECH` only if they are not already defined.

Alternatively, the general command syntax is:

```bash
MODEL_TECH=path/to/questa/bin make run-gui PLUSARGS="boot_sel=1 execute_from_flash=0 firmware=./compiled_code.hex bitstream_hex=./bitstream.hex"
```

The `PLUSARGS` parameters specify the boot configuration, firmware location, and eFPGA bitstream location.

### 6.1. Configure the eFPGA reset input

For the eFPGA to behave correctly during simulation, the bitstream implements a reset using one of the input pins.

To make use of this reset and avoid having `X` values in the simulation, the corresponding reset input pin must be set.

This was done directly in the waveform by forcing the values required to toggle the reset.

### 6.2. Possible Questa simulation issues

**Altera Starter FPGA Edition instance limit**

You might encounter the following error with the free Altera Questa version:

```text
Error (suppressible): (vopt-14408) Altera Starter FPGA Edition recommended capacity is 5000 non-OEM instances...
```

To solve this, add `-suppress 14408` to the `VSIM_OPTIONS` Makefile variable in the `sim-modelsim/Makefile`.

**GCC compiler linking issue**

You might encounter the following error:

```text
Fatal: (vsim-3828) Could not link 'vsim_auto_compile.so':...
```

To fix this, add the following option to the `VSIM_OPTIONS` Makefile variable in the `sim-modelsim/Makefile`:

```makefile
-cpppath /usr/bin/gcc
```

**Simulation build failure**

If the `make run-gui` command fails, remove the `work` folder before trying to run the command again:

```bash
rm -r work
```
