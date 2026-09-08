![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# Preinception: A Simple Compute Accelerator

Preinception is a hardware accelerator created using the [PRESM](https://github.com/AakashKT/presm) framework. 

This repository is structured for submission to Tiny Tapeout's [IHP26b](https://app.tinytapeout.com/shuttles/ttihp26b) shuttle, for manufacture on a 130nm node. Submission [details](https://app.tinytapeout.com/projects/5690).

See an awesome visualization of the chip [here](https://gds-viewer.tinytapeout.com/?model=https://aakashkt.github.io/preinception-ihp26b-tapeout/tinytapeout.oas&pdk=ihp-sg13g2).

You an also play along with chip inputs with current flow simulation [here](https://gds-explorer.tinytapeout.com/viewer?file=https://aakashkt.github.io/preinception-ihp26b-tapeout/tinytapeout.oas&pdk=ihp-sg13g2).

The functional model, verification suite, RTL model & testbench along with the driver can be found [here](https://github.com/AakashKT/presm/blob/main/device/preinception/README.md).

## About the hardware
<b>Preinception</b> is a simple compute accelerator. Simple since it only supports four ```int32``` operations:
- Add
- Subtract
- Multiply by powers of 2: ```a * 2^b```
- Divide by powers of 2: ```a / 2^b```

Why call it a "compute accelerator" and not "ALU"? Three reasons:
- A host PC can interact with it via a USB connection and a [C++ API](https://github.com/AakashKT/presm/blob/main/driver/matrix/include/matrix.h). This is the driver (named matrix), and is how commands are sent to the device.
- It is meant to be a supplement to the main host CPU - in the same way GPUs are. Hence the term "accelerator", although it is unlikely that operations are faster than the host CPU!
- The values for the above operations are fetched from the host PC memory. Furthermore, the result of these operations is also written to the host PC memory. The coordination from memory fetch and memory write is done by the [C++ API](https://github.com/AakashKT/presm/blob/main/driver/matrix/include/matrix.h) (driver).

The name "Preinception" is so since its a proof-of-concept release using the [PRESM](https://github.com/AakashKT/presm) pre-silicon modelling & testing framework. Its not the "inception", but rather a stepping stone towards it.

## Hardware/Architecture/Testing Documentation
Refer [here](https://github.com/AakashKT/preinception-ihp26b-tapeout/blob/main/docs/info.md) for architecture details and for instructions on sending commands to the hardware.
