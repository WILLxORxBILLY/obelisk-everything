# Build and verify the direct controller

This small package contains the full 65536-byte relation and a Python standard-library compiler. There are no archived gate plans or precomputed feature values in the compiler. From this directory run the following with an unused destination directory name.

```bash
python3 -I -S build.py raw.bin output
```

Tested on Linux, CPython 3.12.14, GCC 14.2.0 and AMD EPYC 9V45. The output uses AVX-512 BW and VBMI, GFNI and BMI2. The script writes direct.h, coordinates.json and step.so. It compiles a native shared object using GCC and checks the return value for all 8192 calls. Only use input data for the specified controller. The header defines obelisk_step in one translation unit. Supply a key from 0 to 1023, a request from 0 to 7 and a null pointer. Retain (reply >> 48) & 1023 as the next key.

The code uses 47 derived bits plus the six high input pins to reconstruct the 64-bit reply on live keys. It keeps ten state bits between calls. It selects a transient coordinate word from fixed register constants. This is the direct implementation. The 181-product Boolean program and its separately compiled 58-coordinate interface are in the main research package.

Reference header SHA256 is 21d317437d7c45fb4cb9af0202ccf3c0b0b8ebcc0551d53ad181d2ad71e6f665. The Python code is extracted by [portable.py](../portable.py). The [proof](../QUOTIENT.md) and [independent checker](../WITNESS.md) document the interface.
