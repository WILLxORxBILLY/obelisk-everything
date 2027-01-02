# Build the 77-bit step

Use CPython 3.12 and GCC 14 on Linux x86-64. The one-product fixed-address code uses AVX-512 BW/DQ/VBMI and GFNI. From this directory run

```bash
python3 -I -S build.py symbol raw.bin output
```

Use an unused destination directory. Other modes are raw64, split and one. Each mode receives only the controller's 65536-byte relation as data. It rediscovers opposite edges, checks the reciprocal convention and verifies all 8192 responses after compilation. This compiler specializes a specified controller layout and asserts the physical lowering's constraints. See the parent report for the uniform mathematical algorithm and the more general fallback.

The header exports P obelisk_packet(unsigned x,unsigned a). Use one generated header in one translation unit. The domain is x below 1024 and a below 8. Field y is the complete reply. Field p is the reciprocal packet, formed by shifting the next key left by three and appending the return command. Both are 64-bit fields. Follow y for a new external command, or execute p to traverse the reverse edge. A stationary slot is its own reverse.
