# Protected Quantum Codes and Realization · conditional closure

[Action and proof](ACTION.md) · [Width and gate costs](COST.md) · [Noisy recovery](RECOVERY.md) · [Offline explorer](explorer.html) · [Plate](nine.svg) · [Replay](replay.log) · [Combined ZIP](nine-commands.zip)

**The original eight turns plus the paid joint conditional K generate the same complete action on the protected service as 120 ordinary turns plus K.** Remove any one of these nine and the action shrinks. Theorem 1 gives a necessary and sufficient membership test. Theorem 5 reduces the generators. The issued alphabet is discrete. Nothing here derives a coherent conditional from a classical comparison or adds a continuous phase.

## What to try

Open explorer.html locally. Choose the original alphabet, then “Seed only”. In the helper, addresses 3, 4, 5 and 16 pass both joint tests. The transported probe distinguishes **4**. The full 80-command word reverses the sign precisely there, returning every marker and signed reference and preserving arbitrary data up to that sign. Compare address 3 with 4 in a coherent superposition to observe a relative sign. A basis-only permutation check would miss the effect.

Select any subset of the 120 tiles, including all or none, and save JSON. The list is chronological. Token 0 is K. The other tokens are positive grade masks. The program implements all selected signs simultaneously on a coherent input. It need not be shortest. The file records transversal slots and recovery counts. For the full resource bill use COST.md with the displayed triple, work and recovery counts. The first release's gates.json implements K with restored work. For the explorer's measured-work schedule replace its second work CCX with an X measurement and apply CZ between the two controls on minus, before the final H. The inverse uses a fresh work block.

| Interface | Result | Scope |
|---|---|---|
| Signed bank | All 2¹²⁰ sign tables, arbitrary even address permutation subject to the fibre constraints | Signs are relative to a bypass. Ordinary-only actions remain uniform on data. |
| Reference and controller | 74 wires with ordinary updates affine, exactly 4,440 with K also affine | Four required affine reads. The signed 512-position reference is an independent sharp input. |
| Conditional data | Exactly two unitary CCX, exactly one with measurement and correction | Free Clifford operations, clean stabilizer work, no free non-Clifford states. |
| Level-one correction | One extra shared binary flag per global cut suffices in the serial circuit | Single faulty location on clean input or a correctable incoming column and clean recovery. Trusted classical processing. |

The parent [historical ledger](../SOURCES.md), [initial construction](../REALIZATION.md) and [frontier](../FRONTIER.md) remain in force except where these explicit extensions apply. The new results concern logical closure and its implementation. The unrestricted historical exponent interval remains open. No assertion of a hardware threshold, physical preparation from otherness, or resolution of the separate covariance/source task is intended.

## Replay and audit

Use the [parent sparse checkout and build](../HANDOFF.md) in the repository to obtain the archived Rust executable with the documented repository stand-in for the missing core. From new/protected-realization, with scratch defined by those instructions, run

```sh
reader="$scratch/build/reader/target/release/obelisk-lang"
cd closure
sh replay.sh "$scratch/closure" "$reader" > "$scratch/closure.log" 2>&1
cmp replay.log "$scratch/closure.log"
python -B pack.py "$scratch/closure" "$scratch/nine-commands.zip"
cmp nine-commands.zip "$scratch/nine-commands.zip"
```

The combined ZIP includes the first release's unpacked sources and proofs, both new word catalogues, flag decoder, generated .obl inputs and SHA256SUMS. Start at closure/HANDOFF.md. Verify from the extracted protected-realization directory with `sha256sum -c SHA256SUMS`. To repack from that directory, recreate the first ZIP by running `python -B package.py . protected-realization.zip` before the closure pack step. Reader sources remain at the pinned repository paths. The same tool versions and rendering caveats apply as in the first release. No network is required by the explorer.

## Evidence and prior art

* [Initial inputs and pins](../inputs.tsv) and [refreshed heads](heads.tsv) record the repository evidence. This increment builds on aa9e28c7ae7163feed3decba19f908745ad7a381 on research/protected-quantum-realization-d92abba. The only new work is in this directory.
* [group.py](group.py) verifies the small witnesses, parity laws and a second rank calculation. The group proof uses the standard Dickson invariant theorem and classical symplectic generation, order and simplicity theorems, as in D. E. Taylor, *The Geometry of the Classical Groups*, chapters on symplectic and orthogonal groups. These standard inputs and the full classification are written mathematics. No enumeration of a 4,554-bit group or full Lean formalization is claimed.
* [nine.py](nine.py) and [oracle.py](oracle.py) compute the seed actions from compiled integer matrices, controller cases and signed reference paths. Transport proves the catalogues by conjugation. [Selective4.obl](Selective4.obl) and [Selective112.obl](Selective112.obl) are original-language read circuits starting from the eight, with positive production for charged inputs. Their selector outputs use comparison, other and change. The supplied target columns are used only for judgments. [native_seed.py](native_seed.py) checks the actual grade and probe after every step, result digests and six polarity reversals. The language test concerns the selector. Matrix multiplication and recovery are separate checks.
* [Select.lean](Select.lean) proves both unique selectors over all 256 grade masks subject to charge, two witnesses, the measured sign identity and the two finite-difference lemmas. The kernel proof uses no native evaluator axiom. [width.py](width.py) supplies the exact rank certificates and affine synthesis. [magic.py](magic.py) checks normalized signed actions after removing the common measurement amplitude. [flag.py](flag.py) gives the schedule census and independent Pauli propagation.
* [Gidney, Figure 3](https://arxiv.org/abs/1709.06648) uses measurement to erase a temporary logical AND. That technique is established. Here the repeated-commutator lower bound applies even on two legal label sectors and uses CCX counts, a different resource from T count.
* [Chao and Reichardt, Steane section and Figure 8](https://arxiv.org/abs/1705.02329) give two-ancilla correction, retries and flag sharing, including the three Z syndromes. [Pato, Tansuwannont and Brown](https://arxiv.org/abs/2403.09978) optimize flag orders on the concatenated 49-site code under a stronger multiple-fault goal. Here the matched quantity is the exact order census for a single persistent record across both halves, discarding the initial syndrome on flag, and its extension across a live register under one global fault. These comparisons use the primary papers and imply no priority or performance claim.

For integration, keep K distinct from an unconditional pair. The 112 birth equations, ten tomography settings, thirty returning forward pulses, 61,440 covariance positions, the 120×512 path checks and the number of protected sites all count different resources. No nonorthogonal preparation becomes a freely readable label.
