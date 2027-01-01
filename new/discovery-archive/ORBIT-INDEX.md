# Discovery archive supplement · Equivariant policies

[Original archive and 3D lab](README.md) · [Original checkout verification](verification/README.md) · [Orbit report](../discovery-orbits/README.md) · [Orbit replay ZIP](Orbit-replay.zip) · [Supplement hashes](ORBIT-SHA256SUMS)

| Question | Proof and measurements |
|---|---|
| Can an isotropic first plane be optimal? | [Exact price](../discovery-orbits/THEOREM.md) · [Lean restriction lemma](../discovery-orbits/Restriction.lean) |
| How much anchor information is necessary? | [Orbit cardinalities](../discovery-orbits/QUADRATIC.md) · [Native records](../discovery-orbits/quadratic/) · [Vector figure](../discovery-orbits/quadratic/planes.svg) |
| What happens to the 128 seeds? | [Paired records](../discovery-orbits/controller/trials.json) · [Frame rule](../discovery-orbits/controller/FrameChoice.obl) · [Vector figure](../discovery-orbits/controller/trials.svg) |
| What does it cost? | [Recorded run](../discovery-orbits/bill.json) · [Remote replication](verification/orbit.log) · [Emitted C](../discovery-orbits/program/pair.c) |

The ZIP contains the four experiment trees at 601775521fe8e417ef39ea298820d531aea0e477. Extract into a checkout containing the historical objects specified in build.sh. Toolchains, Git history and the separately indexed CAD package are external dependencies.

## Remote replication

Checked out 60177552 from GitHub in the clean verification clone. Both manifests passed (169 + 103 entries). The [replay command](../discovery-orbits/README.md#replay-from-a-git-checkout) with the same pinned build exited 0. The four Lean modules compiled, both experimental lanes matched their deterministic files and all seven program runs matched. The working tree stayed clean. The log omits the temporary path. On this replication the setup was 186.89 ms, execution fell from 2.887 to 2.169 ns per live pair, and the break-even was 260,185,836 calls. Compare the first run's 267,022,903. These are two observations on one machine.

From the checkout root verify all three sets of files with

```bash
sha256sum --quiet -c new/discovery-archive/SHA256SUMS
sha256sum --quiet -c new/discovery-archive/ORBIT-SHA256SUMS
(cd new/discovery-orbits && sha256sum --quiet -c SHA256SUMS)
```
