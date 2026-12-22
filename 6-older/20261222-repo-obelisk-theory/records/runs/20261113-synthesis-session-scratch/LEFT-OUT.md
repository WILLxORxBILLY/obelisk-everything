# Left out of git: binaries and binary output

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written 2026-11-14 by Ratchet, tracker #217. Files of the scratch folder not committed, because they are compiled programs (Mach-O arm64 executables, built from the `.c` files beside them) or binary data output (`file` reports "data"; the eight `.bin` state dumps): 31 files, 1025264 bytes. They remain in `/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/` (which does not survive a restart) and in the preserved clone under `/Users/will/Developer/obelisk-tmp-preserved-20261114/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/`. Each by sha256, size in bytes, path inside the scratch folder and kind:

```
7016c4a9a3021b7f6d87c8ffbbbe4e24aafe781855312df599c9a3af7f0b7482  51184  j3  (Mach-O 64-bit executable arm64)
fc449d5d68affa1ea760d3db6210b5d78873970323aec354f90d8247fed757d4  50360  m1/A/cone3d  (Mach-O 64-bit executable arm64)
ade78eb9ab4ea97d7879b8fa596e539dd7555c01cc563db3ea66a06453bab8f9  33720  m1/M/flat  (Mach-O 64-bit executable arm64)
5c72623f6013a46e0ead6aabe9799bcab8ae1d2545bdb5ed9059f06a3d288a40  33576  m1/M/flat2  (Mach-O 64-bit executable arm64)
8155b8950dbf5f21ef9359ccd822e9ed9aeba9408c9a52ab788a290a2714a01a  50264  m1/M/mc3d  (Mach-O 64-bit executable arm64)
965782d8c5aca255dd583df34ef96e6a0b1f5e357d43acbffef6a669f2917f40  33776  m1/M/ode  (Mach-O 64-bit executable arm64)
aadf48031028d1ecac3e6cb9a4ac57e0bce956d330f02f5293c49a31346afe19  6480  st_1_lit.bin  (data)
f22d223b662e7881e23252398f744fa45e848d22fe05ee520b4dca911e7ae916  6480  st_1_mid.bin  (data)
788520607f0dc0e0139908fcb3d057a7cc00e78c1f4dc6cc4d4aa6eb6a70b1ee  6480  st_2_lit.bin  (data)
223d8c73e2970ee20047d2ff18403d3b1b68dbb3f18e03c875cadaf69c7abb8d  6480  st_2_mid.bin  (data)
fa23d91ec17fb0aa9f6cdcc85828b39b8eb57714ae443c87f67ad60b1dbb9129  50992  t2/A/tr  (Mach-O 64-bit executable arm64)
2e734f4c53064f82a78c0af89420a6233f68d3fb977f5707a40162d7eaf67eed  51072  t2/B/sys  (Mach-O 64-bit executable arm64)
dc9742d78c183fef7098b55fb58b8ec2f81d34e46fe0489e8b5740ebaa858ad4  50232  t2/land  (Mach-O 64-bit executable arm64)
7017c8a24e3f531779e84f94979f92d46587f0a9336abeaf5c5c229b6b528db7  34176  v6/A/j3  (Mach-O 64-bit executable arm64)
743ebab9bdb6c3ab96d2836221108ea58c47e8e63e9ec96f95419f76a3413ccc  34560  v6/A/j3h  (Mach-O 64-bit executable arm64)
3f2cee358c30ddc8672060503c452743c0b1fdd8ad8466d76182687c733c1af2  34608  v6/A/j3r  (Mach-O 64-bit executable arm64)
52d08c3507569ed818df6da20d6447aecd39ae2bd75211acd0d1861e61f59e5d  34800  v6/B/j3  (Mach-O 64-bit executable arm64)
99d3751d21d52f9c0b492fd3dac0f50b3a3e519693ba7527263fd848fabf4558  34800  v6/B/j3b  (Mach-O 64-bit executable arm64)
b362efa2613c990e037deb93821d373d02f14a4c5540d602181c0c3e115818bb  34768  v6/B/j3c  (Mach-O 64-bit executable arm64)
07d35b28c6b95f51362767944ba433c4a57e87436cc65fdc2d31c7898c1004a1  34768  v6/B/j3d  (Mach-O 64-bit executable arm64)
dbde81a7130b805439b67366a84e957df13359bb6a217723f3c2f258a6e79ac7  34528  v6/C/run  (Mach-O 64-bit executable arm64)
f46c9c23a763f4345d1b56b790d6e73a5b9588bb4bcc06dde7b1f2448d23a986  34584  v6/C/rundbg  (Mach-O 64-bit executable arm64)
7a3dce987b650b73bf549ff09e3f60443ba558ce3a312ad23eac03605d6ad23e  51920  v6/D/j2  (Mach-O 64-bit executable arm64)
d16384da4ffae47a0c0a2a99fe99ed6a56a8651355829b891bdc233bb790e8a4  51184  v6/E1/j3  (Mach-O 64-bit executable arm64)
7016c4a9a3021b7f6d87c8ffbbbe4e24aafe781855312df599c9a3af7f0b7482  51184  v6/E2/d1/j3  (Mach-O 64-bit executable arm64)
aadf48031028d1ecac3e6cb9a4ac57e0bce956d330f02f5293c49a31346afe19  6480  v6/E2/d1/st_1_lit.bin  (data)
f22d223b662e7881e23252398f744fa45e848d22fe05ee520b4dca911e7ae916  6480  v6/E2/d1/st_1_mid.bin  (data)
7016c4a9a3021b7f6d87c8ffbbbe4e24aafe781855312df599c9a3af7f0b7482  51184  v6/E2/d2/j3  (Mach-O 64-bit executable arm64)
788520607f0dc0e0139908fcb3d057a7cc00e78c1f4dc6cc4d4aa6eb6a70b1ee  6480  v6/E2/d2/st_2_lit.bin  (data)
223d8c73e2970ee20047d2ff18403d3b1b68dbb3f18e03c875cadaf69c7abb8d  6480  v6/E2/d2/st_2_mid.bin  (data)
7016c4a9a3021b7f6d87c8ffbbbe4e24aafe781855312df599c9a3af7f0b7482  51184  v6/E2/j3  (Mach-O 64-bit executable arm64)
```
