# Build the tree controller from the relation

Run from this directory on a compatible Linux machine with BMI2, AVX-512 BW, DQ, VBMI and GFNI, Python 3.12 and GCC 14.

```bash
python3 -I -S build.py raw.bin output
```

Choose an unused destination. The only data input is the 65,536-byte controller relation, 8192 little-endian 64-bit words in state-major order. The compiler reconstructs residual demand, searches 210 layouts, builds grouped correction columns, emits tree.h and plan.json, compiles step.so and validates all calls. No precomputed circuit or selected split is consumed.

Include tree.h in one translation unit. Call obelisk_step(x,a,NULL) with state 0 through 1023 and request 0 through 7. The result is a 64-bit reply. Retain (reply >> 48) & 1023 as the next state. Reference header SHA-256 is fe757ab155baa1bf2b962da50a0c7a17f4aaff26f33d70d25a854d8e4b48f665.
