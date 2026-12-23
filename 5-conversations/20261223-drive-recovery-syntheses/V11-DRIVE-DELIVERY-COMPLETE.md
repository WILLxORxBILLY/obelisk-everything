# V11 archive delivery receipt

Confirmed in private Google Drive folder on 2026-12-23 at approximately 02:50 UTC: all 15 part filenames, the README and manifest were visible under the owner account. Parts 01–14 displayed 768 MB; part 15 displayed 9.3 MB. The exact local byte lengths and SHA-256 below are from the verified split manifest; remote SHA-256 has not been independently read back.

Master file: Codex-Obelisk-recovery-MASTER-v11-20261222.zip
Bytes: 11284035411
SHA-256: 30167b039d7c7afe5a0f0f75c8493322a02c440db170b5f3a3d71e7aff14e37c

| Part | Local bytes | Local SHA-256 | Drive displayed size |
|---|---:|---|---:|
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part01-of-15 | 805306368 | 4c17d49815ae87e6df2961554d44845801c67b1e8176cb73c99a63bbeac8cead | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part02-of-15 | 805306368 | 9d15724c3a561ca9360521bfd5845b3b5f2891b47daa888febee8ecdfa386d0d | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part03-of-15 | 805306368 | 13d40dda4291b25405b34177135c9e34a693d52608b878ecbb276d0485b91228 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part04-of-15 | 805306368 | d64876f04ea9e8318089853f8d46b1fd62d737bf184c5d71ad85ab59d0dc4172 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part05-of-15 | 805306368 | 89b6128ee8e832557278410cb512d27da811b5a454f03aae579a4f96a93f66fd | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part06-of-15 | 805306368 | 07fffe87c186afe23c62f65274a271d5b7505e328f2db160b3a66ecce0b0d26a | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part07-of-15 | 805306368 | ff255617d7e860d0809df5fcaa9762e25191c2ad35fde1cc5dc5ccc9d0c5ed09 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part08-of-15 | 805306368 | 731cc788b20f92b44b223392f22bf810efe5cccd994bf8c0775cbb922817633e | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part09-of-15 | 805306368 | 88b665e07c1cfd74af9d7f8fe789ff4a2eff3519ffe94d1210a14c4a27bf2168 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part10-of-15 | 805306368 | 4a970b42a2741e22a53c6c17100c6b7091a793a75d3382c2ed5cf78609d3f35a | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part11-of-15 | 805306368 | 0247a24ce7aef7872008fa637b1463aac6233d27066f48cae7c08739ff84a986 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part12-of-15 | 805306368 | b8233549448664fb4dbdd9548737bd20f787bea870d04eb92336191a86cdeee1 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part13-of-15 | 805306368 | 92d531d15a9815f125f4b8ed4295f2e99f642a523a8c673314baad768c117a1e | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part14-of-15 | 805306368 | 4db3ccba84c17e43ccca2f6b0b464d5acf071a52726861692e2c1c2fa08e9937 | 768 MB |
| Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part15-of-15 | 9746259 | 3e8e5021024a23a3455d77903ed64b4f6e83ceb18c4d206ef6789dfe252f6cde | 9.3 MB |

To reconstruct download all parts and run:

```sh
cat Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part*-of-15 > Codex-Obelisk-recovery-MASTER-v11-20261222.zip
shasum -a 256 Codex-Obelisk-recovery-MASTER-v11-20261222.zip
```

This confirms delivery of the recovery master, not completeness of the original native Codex transcripts. Later source addenda are separate.
