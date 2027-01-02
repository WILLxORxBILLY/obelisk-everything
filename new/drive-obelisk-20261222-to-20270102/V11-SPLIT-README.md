# Reassemble the byte-identical v11 master

Download every numbered part and the manifest into one empty directory. On Mac/Linux run:

```sh
cat Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part*-of-* > Codex-Obelisk-recovery-MASTER-v11-20261222.zip
shasum -a 256 Codex-Obelisk-recovery-MASTER-v11-20261222.zip
```
Expected SHA-256: 30167b039d7c7afe5a0f0f75c8493322a02c440db170b5f3a3d71e7aff14e37c

The split is raw byte ranges, not separate ZIP archives. The resulting ZIP is exactly 11,284,035,411 bytes. Each part SHA was checked after local readback. This does not confirm remote upload.
