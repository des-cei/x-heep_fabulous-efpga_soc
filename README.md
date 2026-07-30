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
First you need to compile the FPGA design using the `compile_design` command of the FABulous REPL.
This will generate a `name_of_the_design.hex` bitstream file. Now take this file and save it somewhere else to make sure it will not be deleted/overwritten.
It should look like this:
```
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

To simulate, just put four bytes in the same line to make a 32-bits word. The file should now look like this, with only 4 bytes words:
```
00aaff01
00000001
...
```

Then, use the `make questasim-build` command from the `gr-heep` base folder. This will generate the files inside the `build` folder.
Then `cd` into it. Here, you need to modify the `edalize_build_rtl.tcl` file to add the `-sv` option to each of the `vlog -override_timescale ...`: `vlog -sv -override_timescale`.

Then you can run the `make run-gui` command, by setting the `PLUSARGS` environment variable as you need it. For example:
```
MODEL_TECH=path/to/questa/bin make run-gui PLUSARGS="boot_sel=1 execute_from_flash=0 firmware=./compiled_code.hex bitstream_hex=./bitstream.hex"
```

Note that during your simulation, for the eFPGA to behave correctly, the bitstream implements a reset using one of the input pin. To make use of this and avoid having x's in the simulation, you will need to set the corresponding reset input pin. This was done in the waveform by forcing the values to toggle the reset.
