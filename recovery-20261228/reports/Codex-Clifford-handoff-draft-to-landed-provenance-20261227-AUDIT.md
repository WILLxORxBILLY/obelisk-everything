# December 11 Clifford handoff provenance

This recovery index distinguishes reported original scratch work, new remote draft source, corrected landed source and later pinned main source. It does not imply that source no longer available in the original scratch environment was literally recovered. It is not a December 20–21 native Codex gap closure or independent Lean build.

## Timeline (UTC)

- 12:49: the accessible ChatGPT response reports two scratch modules compiled, with 71 declarations passing axiom inspection; explicit constructor, positivity and original-model adapter remained incomplete, and the environment disconnected. These are claims of the historical conversation, not freshly replayed.
- 12:56: Will authorizes isolated remote source preservation. The remote commit [dac889b5](https://github.com/WILLxORxBILLY/obelisk-v6/commit/dac889b5c16bf2db3ee9dbed82483ed748c1c071) at 13:08 is explicitly a fresh, uncompiled transcription from retained mathematics rather than recovered scratch bytes.
- 14:14: Will reports all five modules compiled on Lean 4.36.0, zero sorry, 208-entry gate fast, with listed compatibility fixes; task-357 has the landing. This is the reported local check, not the remote draft being compiled unchanged.
- 14:21: separate capstone draft [08ab769a](https://github.com/WILLxORxBILLY/obelisk-v6/commit/08ab769aa0b396f234cbd3d3f407f79ec2763a04), uncompiled as described in that commit.
- 14:34:33: actual six-module landing [09b620cd](https://github.com/WILLxORxBILLY/obelisk-v6/commit/09b620cd29a3f47ccdc04a687f14e41e12b0076d). Connector metadata lists 15 changed paths: six modules, six matching guard modules, Guardrails.lean, ObeliskV6.lean, and WALL.md. All 15 exact landed files are preserved. The guard/root/WALL edits are historical landing actions, not edits made by this audit.
- Later pinned main [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89): compare confirms 58 commits ahead and zero behind the landing; merge base exactly 09b620cd. Each of the six main source files is byte-identical to its landed version; every remote draft differs from the landed version.

## Six-file exact map

| File | Draft Git blob | Landing and pinned-main Git blob | Draft → landing lines +/- |
|---|---|---|---|
| CliffordCarrier.lean | `05b3d12405ac21afc2c11ed1848e244d38f3e28c` | `ca123b53523f8056ae819dbf00ff132e7f8b226e` | +10/−10 |
| CliffordCarrierPositive.lean | `d324542208d7b36a08ddfaee1a40c7f2a03816b7` | `bf8ef52ee5142a9196396d0fef43043f4c2a0ecb` | +19/−12 |
| CliffordCubeMatrix.lean | `3b81837eb5346de66751b2967902cb96a0a043bc` | `c4f15dc601067a9185ca004ec0c40c4327d06fbe` | +96/−58 |
| CliffordOperationalAdapter.lean | `65eb6854bfb482928a7c38e14beba276adf39e8e` | `2c4f8685cb3662564d8e160c1c32310e20f3f0d3` | +28/−21 |
| CliffordSharpProtocol.lean | `dd904a79555b54c316d4fc4a0864bff00b189150` | `57c67e8c0830b50d9c2c6e283454d51ec6e93489` | +14/−5 |
| OperationalMatrixRepresentation.lean | `c26f5add4e369fed80ee479e7b6e2471b2da54d8` | `0db2a984c94d3acb4f2200fe6488d71b541b7b6d` | +15/−18 |

## Mathematical continuity

The operational map is \(\Phi(t,x)=(tI+\Gamma(x))/D\), with reduction \(q\) from the matrix carrier. The reported sharp updates intertwine with encode and decode; positivity of the cone rests on \(2tM=M^\dagger M+(t^2-\langle x,x\rangle)I\), where \(M=tI+\Gamma(x)\). The original affine model is recovered through its response pairing and linear coordinate map. The landed capstone joins the preparation cone, assigned affine effects and finite adaptive sharp protocols. The exact formal scope is in the Lean source; no broader operational or physical erasure claim is inferred.

## Index and limits

manifest.json records 27 path/ref receipts, 21 distinct byte payloads, SHA-1 blob identities and SHA-256 checksums. Identical pinned-main files refer to the landed archive members rather than duplicating bytes. source-delta.patch shows exact draft-to-landed text differences. git-metadata.json includes the verified commits and ancestry summary. visible-handoff.md and visible-handoff.json contain five source-linked visible conversation messages; content_omitted flags are preserved and only available text is copied. No unavailable original scratch bytes or omitted message fields are invented. No repository was written or build rerun.
