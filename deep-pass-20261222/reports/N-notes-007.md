# N-notes-007: progress notes from December Codex sessions

(Claim numbers below are short for N-notes-007-NNN.)

## What this pack is, and its dates

These are short progress notes the AI wrote while working. They run from 2026-12-12 to 2026-12-18. They sit in the observatory folder (sources Grand150 src/40 to 44 and 48, and GrandRead history 42 and 44). That folder is marked not authoritative, so treat this as background. Every claim is labeled `ai`. The notes report results. They do not show the proofs, and nothing was rechecked here.

## What it says the algorithm is and how it works

No note states the Obelisk algorithm as a list of steps, a loop, start conditions or a finishing rule. It shows how the thing is used:

- Try to build something from otherness alone, then try to break it with models that agree on every comparison (001).
- Run a collision test (same records, different target) and a minimum-repair test (smallest extra bits that fix it) (002, 003).
- Check general claims in Lean, partly through the v7 recovery theorem (004).
- Compare distinctions against original positions and against differences between positions. These can disagree (005, 006).

Something does run. Frozen and current binaries reproduced 23 old test outputs (007). On 2026-12-13 the pinned v6 checkout and remote main passed the project gate (009). One kernel replay needed an added physical capability that the record alone cannot give (008).

## What it adds, changes or corrects

**Foundations.** v6 THEORY.md section 2 holds numbered axioms. The locked Lean file lists four separate starting invariants. An earlier answer had treated a proposed pairing as the foundation (010). C24 uses none of the listed axioms (011). The notes report Billy's original words as "positivity exists" and "two alternatives", and a later correction that "the dualities emerge" (012, 013). The Lean audit does not show that one historical pair generates the library (014). The latest statement on this is that the archive does not establish an independent second axiom (015, late on 12-18).

**Multiplication.** The comparison table says which charges differ, not what multiplying them means (016). Two laws with the same commutation answers can copy or generate (018). XOR is forced only after adding associativity, silent commutation, movement and output conditions (017), or symmetry plus a mix of commuting and non-commuting pairs (019). Some observations cannot tell copying from exchange (020).

**Otherness.** Comparison-only statements cannot see repeated copies of a profile (021), and cannot express "the total is even" (022). Private answer codes leave a cut-flip ambiguity (023). Flipping both yes/no conventions keeps all comparisons (024). Positive links alone cannot build negation (025).

**Change.** Under stated closure conditions, a static table that must respect its own symmetries cannot change at all (026). Claimed exchange and turn rules (027, 028) still leave open which charges act. One first move can fit two laws (029, count corrected in 030).

**Memory.** Whether a comparison happened cannot be decided from answers without an added trace bit (036). XOR traces cancel on repeat (037), though OR can be expressed on a positive edge (038). Fixed XOR formulas cannot switch another difference on or off (039), or recover a carry (040).

**Physics links.** A 255-profile match with four-qubit Pauli comparisons supplies no state, amplitudes or time (032). A needed three-channel term must come from a physical law (034). Complex amplitudes need extra assumptions (035).

**Corrections and failures.** See 041, 043, 045 to 049 (hidden assumptions and errors in earlier proofs), 044 (a Lean name collision), 050 (a counterexample to a v6 local proof step, with the whole-polygon question open), 051, 052 to 054 (qualified or changed conclusions) and 056.

## Contradictions and tensions

- XOR is presented as forced (017, 019), yet copying laws give the same comparisons or probes (018, 020). The difference is the added assumptions.
- A table that cannot change (026) sits beside many active exchange studies. Those rest on extra permissions or marks.
- The agreement rule also keeps parity in 12 of 16 encounters (052), against reading the earlier result as XOR only.
- Many notes say "forced" or "derived" for conditional results. Later notes often name the condition. Do not carry "forced" forward without it.

## Pointers

Named: `/Users/will/Developer/obelisk-v6/THEORY.md`, `core/Obelisk/Primitives.lean`, and about 605 Codex threads plus 16 others, with proof bundles stored outside the repository (057). The folders `minimum-recovery`, `witness-encounter`, `origin-survival`, `admissible-operations` and `obelisk-v6-wt` exist in this collection. I did not open them.

## What I did not read, or could not settle

I read every line of the pack. I did not make claims from routine plan notes ("I will now check", "I am packaging", "the replay passed"). Most of the very many graph, GHZ and exchange-model findings are not claimed one by one. I chose those that bear on the algorithm, otherness, composition, memory and corrections. No result was verified.
