# One junction through native execution · Reports 27–29

[Interactive laboratory](index.html) · [Five plates](evidence/plates.pdf) · [Theorem](../REPORT-27.md) · [Executor and ledger](../REPORT-28.md) · [Replay](verify.sh)

Start on the two paths from 10 to 15. Switch the demand from outer ends to a pop. Select either chronological prefix in the packet view, then inspect block 3 of its execution. The live inputs at that block can drive the same recipient through four different profiles across calls. The browser computes all the letters locally. Its presets and block picker are inspection tools. They supply no inputs to the compiled turn sequence.

## Which proof pays for which conclusion?

| Claim | Needs | Derivation and limits |
|---|---|---|
| Equal outer line, unequal join or pop demand | Four actual named ports and the stated relation to target transitions | [Cross.obl](geometry/Cross.obl), [Origin 23](../collapse/peer/origin/REPORT-23.md), [two path proof](geometry/GEOMETRY.md). No reconstruction from the outer line. |
| Exact agreement of the two equivalences | One expanded joint diagram with inverse trials and an allowed-pair relation | [25](../REPORT-25.md), [27 §2](../REPORT-27.md). For the stack, cancellation forces normalization and pop transcripts prohibit every other merger. |
| Occupied cells by area, covariance and crossings | Same origins, positive law, adequate panel, precision and both polarities at balance | [Entropy 26 area](geometry/sources/Area.md), [crossing](geometry/sources/Transport.md), [proof](geometry/GEOMETRY.md), [Lean arithmetic](geometry/Geometry.lean), [eleven exact cuts](geometry/data.json). The 56 columns alone fail the dimension test. |
| 56 chronological bits, six command bits | Independent requests, public refusal, one history per effective word through ten calls | [Blueprint 09](../collapse/peer/scan/PROOF.md), [27 §3](../REPORT-27.md). Message bits are exchanged. Unknown actual points require a different register. |
| Raw all-tap equality | Ordered source, separated recipient, binary inputs and restored blanks | [Actual Joint.obl](peer/native/Joint.obl), [compositional Lean proof](proof/Lower.lean), [independent audit](proof/Audit.lean), [proof guide](proof/PROOF.md). No prior semantic validity of the address algorithm needed here. |
| Destructive service on one code | Validity and inverse laws on the contract, returned actor, accessed controls, prepared work and issued turns | [Lift.lean](proof/Lift.lean), [28 §§1–3](../REPORT-28.md), [turn ledger](machine/ledger.json), [historical file hashes](machine/native.json), [workspace optimum in a restricted order](machine/space.json). |
| Exactly three simultaneous values on legal seven-byte calls | Separately loaded requests, prepared slots, a common issued sequence | [29](../REPORT-29.md), [Lean](proof/Three.lean), [controls](machine/Three.obl), [ledger](machine/three.json), [second complete run](machine/second.json). Four actual calls exclude two. The new compilation reuses the first gate during transfer. |
| 57 bits for all actual chronological paths | One unreported start among 63, no external length, actual reverse hits | [Pointed.lean](machine/Pointed.lean), [scheduled machine](machine/physical.py), [evidence](machine/physical.json). On promised inputs only. |
| 68 or 69 bits at an anonymous parent | Literal noncollapse at every node or unrestricted grouping, recursive split, one known mode | [68-bit arithmetic codec](literal/LITERAL.md), [69-bit guarded turn join](machine/tree.py), [ledger](machine/tree.json). The latter consumes both actual children and restores them on reversal. Different domains. |
| Ten generated meanings, six from fixed actors alone | Path comparison matrix and hit closure | [Ten-point proof](ten/TEN.md), [independent Lean](ten/Ten.lean), [rejected port coercion](ten/NoPort.obl), [Claude text](peer/Contracts.md). Raw six-coordinate actuation requires a further interface. |

The term “physical” refers here to a scheduled implementation in the specified addressed F18 model. Ordered delivery of a command, a routing fabric or controller, provisioning blanks, timing, and any real apparatus are separate premises. The storage count is sharp at the indicated binary cut. No hardware energy minimum or global turn minimum is inferred. [26](../REPORT-26.md) derives the primitive palette and its scope. [27](../REPORT-27.md) treats exact classical trials. [Integration 11](peer/Integration11.md) discusses statistical questions outside that contract.

## Replay and inspect

Use `bash REPLAY.sh` at the root of the exported ZIP. This builds the pinned language evaluator with the repository replacement core, then regenerates the proofs, controls, programs and plates in a temporary copy. It needs the tools in [CHECKS](../CHECKS.md). On a checkout with the peer objects and `B` set to an absolute path to that evaluator, run the following here.

```bash
CHECK_REFS=1 bash verify.sh
# One more case, using the other junction and its public pop request.
python3 -B machine/native.py chunks edge 3448637544685005 0 1
# Emit one large native source if desired. Use a fresh output path.
python3 -B machine/native.py emit edge 69353063684157 0 1 > /tmp/junction-pop.obl
```

Both commands take a mode, unsigned little-endian address as an integer, actor and undo bit. Mode `edge` derives undo from a zero actor and checks the supplied undo bit. Modes `raw` and `taps` admit all 63-bit inputs. The streaming result packs the address in the low 56 bits, followed by actor, explicit undo if raw, then status. In tap mode the original 63 bits precede the 808 destinations. Remaining high bits must be zero on a clean run. The one-file form can take substantial interpreter memory. Each chunk is generated at a whole-gate cut, checked against the file hash and read back with four probes per touched slot. No decision on which gate to issue depends on this readback.

[Proof run](evidence/replay.log) · [Browser checks](evidence/visual.log) · [Combined replay](verify.sh) · [Build export](package.sh). For development only, `FULL=0` omits both repeated multi-million-turn evaluator runs and still checks their saved intermediate images. Default replay includes both. To regenerate the opposite three-profile pop alone run `python3 -B machine/three.py native` then `python3 -B machine/three.py check`.

## Sources and synchronization

The [source manifest](pins.tsv), [earlier manifest](../collapse/pins.tsv) and [area hashes](geometry/sources.sha256) preserve 51 + 13 + 2 input files. The original links in mirrored texts are relative to their source trees. The head observations [at opening](heads-start.tsv), [during work](heads-mid.tsv), [before execution](heads-end.tsv) and [at the publication check](heads-final.tsv) record the changing references. The last two peer packages are [Blueprint 10 with the independent audit](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a93647c078e4406953ddc13e5c281759edb23423/new/blueprint-tree) and [Origin 26](https://github.com/WILLxORxBILLY/obelisk-everything/tree/18ed17433f9b8374c7626f80cf6386f1b56866ca/new/relational-origin). The actual inputs to the proofs remain fixed by digest. [Origin 24](peer24/REPORT-24.md), [25](peer24/REPORT-25.md) and [26](late/REPORT-26.md) qualify which incident and anonymous restorations are possible.
