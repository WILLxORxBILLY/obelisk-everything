# When relational composition forces memory

**The answer is conditional.** Given the twisted binary action, a single reusable nonradical displacement and a binary test for membership in the generating population, the minimal predictive state on the identity fibre is exactly the residual algebra U. The test itself confuses zero with the radical. Future compositions separate them. Bare relational composition admits a model with no residual at all.

[Lean source](Memory.lean) · [Axiom audit](MemData/axioms.log) · [Kernel replay](MemData/replay.log) · [Native runs](MemData/native.tsv) · [Population runs](MemData/population.tsv) · [Prior signed reduction](PauliReduction.md)

## Experiment and proof boundary

Let d = 2m ≥ 6. Use the earlier Twisted.Model with completed space E, pairing Ω, radical vector r, U = r⊥ and U/⟨r⟩ ≅ V. All costs concern a fixed base action and a collapsed initial record. Label addition is over F₂. The word “memory” denotes information needed to predict all permitted continuation answers. No duration, physical storage mechanism, or thermodynamic conclusion is implied.

Take a single s ∈ U outside {0,r}. Permit the binary turns Lₓ on U for x ≠ 0 and one repeatable map M(a) = a+s. A context is any finite composition including the identity. A readout f need not be linear or binary. The target on a is the entire function c ↦ f(c(a)). Only the answers are requested. The recorder may use any alphabet, nonlinear encoding or history representation. We assume neither a product on recorded states nor a reversible implementation. Reachability and discrimination are separate questions.

Verification used Lean 4.36.0, one thread, warnings fatal, a single source importing PauliReduction, and zero Lake builds. The 39 new theorems and imported Obelisk bridge passed the axiom check. Only propext, Classical.choice and Quot.sound occur. Replay passed. All 33 prior protected checks and the previous reduction manifest passed. Run from this folder with the existing read-only dependencies.

```sh
bash MemVerify.sh
source env.sh
python3 -B MemNative.py
python3 -B MemPopulation.py
python3 -B MemFrame.py
shasum -a 256 -c Memory.sha256
```

The two native scripts run each request twice and compare answers, using expected SHA-256 on Core. The 21 receipts cover local recovery, composition, finite_model and charges and Core finite, comparison and operator. The local composition command has a 48-state bound. It checks separate four-state XOR controls. The 128-state calculation uses explicit deterministic partition refinement in Python, with the resulting targets and probes submitted to both recovery engines. The general proof is independent of these tables.

## 1. What the record forced

### From signed relations to one displacement

For arbitrary Pauli corrections, Residual.forced selects an actual square or silent exchange defect s outside ⟨r⟩. This uses the earlier four-relation obstruction. Its logical content can be weakened to four one-way implications. Let w,x,y,z be candidate errors in U. If each is central it imposes, respectively, i+j+k = a, i = b, j = c, k = d' on the same three binary unknowns. The simultaneous scalar constraints are soluble exactly if a+b+c+d' = 0. Thus odd parity alone forces at least one nonradical error (compatible and oddSeed). The signed star gives targets (1,0,0,0). The unknowns are the three neighbour pairings of one correction. No converse implication or full phase table is required. Even parity only removes this scalar contradiction.

### From one displacement to all of U

Once the seed is supplied, the argument uses only binary maps. The translations obtainable as contexts form a subspace. The identity gives zero, chaining adds displacements, and conjugating by an involutory turn gives the translated displacement Lₓs. The earlier invariant-subspace theorem forces the entire U. Conversely every available map preserves U. Hence every label in U is reachable from zero and no other label is reachable (translations, reachable).

For two labels, equality of future answers persists after all contexts. Since every translation occurs, equality is determined by the difference. The differences equivalent to zero form a subspace K stable under the turns. Any nonradical member forces K = U. Otherwise K is contained in ⟨r⟩. Every context satisfies c(a+r) = c(a)+r. Consequently there are exactly three possibilities.

| Readout on U | Invisible differences K | Minimal state | Minimum bits |
|---|---|---|---:|
| Constant | U | singleton | 0 |
| Nonconstant, f(a+r) = f(a) everywhere | ⟨r⟩ | U/⟨r⟩ | d |
| f(a+r) differs from f(a) somewhere | 0 | U | d+1 |

Residual.exactFull and exactMiddle apply Obelisk.recovery_iff_constant_on_fibres directly to arbitrary history labels and arbitrary records. The former makes predicting every answer equivalent to recovering the residual label. The latter requires every collision to differ by zero or r. The theorems zeroBits, middleBits and fullBits give attaining decoders and lower bounds. Residual.uniqueLaw proves that an adequate code on U, restricted to its attained names, is bijective in the last case. There is exactly one product satisfying op(read a, read b) = read(a+b). Thus the minimal predictive algebra is determined up to renaming. Redundant histories are allowed and need not themselves be minimal.

### An internal test

Use P(a) = “a = [x] for some nonzero x”. On U, Q(a) = 1 recognizes the full section including [0] = r. P omits that one point. Both P(0) and P(r) are false, while P([x]) is true and P([x]+r) is false for x ≠ 0. Thus even the restricted population test forces the last row (populationBlindNow, populationDetect, populationMinimum). It requires access to the lifted population. Pairing data on U alone cannot define such a test on otherwise anonymous labels because a and a+r have equal pairings.

## 2. What it did NOT force (exact collision witnesses + supplied choices)

* **No signed offset.** Act on E by ordinary translations and the linear Lₓ. Translations are faithful and the same normalization law holds. Every equal pair of base words has identical lifted action by the earlier section. The squares have zero displacement (split and unsigned). This associative countermodel defeats unconditional memory from the binary relations.
* **No access to the radical.** Every internal pairing a ↦ Ω(a,v) with v in U agrees on a and a+r, even after arbitrary allowed continuations. One nonconstant such pairing forces d bits. A constant target needs zero. A record cannot choose its own target.
* **No reuse.** Turns alone preserve Q and fix zero. A radical-only move reaches just {0,r} from zero. With only M, the reachable set is {0,s}. These examples separate the need for reachability from the cost of distinguishing arbitrary supplied starting states.
* **No assumption that the whole extension is unique.** We classify predictive states over a fixed base fibre. The multiplication transported in uniqueLaw uses the given addition of residuals. This does not establish a unique extension cocycle over all base elements or deduce label addition from an unstructured relation.

The seed is an algebraic consequence of the signed defect laws. Its repeatable use as a translation, access to the specified turns and the readout task are assumptions of the reduced experiment. The full signed group supplies such operations by composition and conjugation. Arbitrary corrections can leave additional defects outside U. The lower bound uses just the selected seed. The earlier uncorrected construction attains U globally.

## 3. Exact minimum repair

For Q the minimum worst-case continuation depth is **two**, with multiple queries allowed on the same starting label. At depth one the only independent answers are Q(a) and Q(a+s). The nonzero label t = s + Q(s)r agrees with zero on both and after every turn. At depth two also ask Q(Lₓa+s). Polarization recovers the pairings with s and Lₓs. Their differences give the pairings with [x] for Ω(s,[x]) = 1. These x span V since the zero half of a nonzero linear functional consists of sums of two members of its one half. Only a radical ambiguity remains, and Q separates it. See depthTwo, shortDecoder, oneCollision and oneInsufficient. This argument needs no full signed multiplication table.

| Native d = 6 test | Reachable from zero | Classes on all 128 starting labels by depth |
|---|---:|---|
| Constant | 128 | 1 |
| One internal pairing | 128 | 2 → 64 |
| Q | 128 | 2 → 4 → 128 |
| Nonzero population | 128 | 2 → 4 → 128 |
| Q, turns alone | 1 | 2 |
| Q, move alone | 2 | 2 → 4 |
| Q, turns and radical move | 2 | 2 |

[Class computations](MemData/native.log) · [Population words and axes](MemData/population-profile.json) · [General construction checks](MemData/frame.log)

### Why population questions cost one more than storage

The following additional query bound is a mathematical proof with finite checks, separate from the Lean memory theorem. Count one yes/no membership test per chosen continuation, allowing arbitrary lengths. Every context permutes U. Each question has 2^d−1 yes answers among 2^(d+1) possible inputs. Even adaptively, d+1 questions cannot suffice because the larger first branch has 2^d+1 possibilities. The lower bound is d+2.

For attainment take the projections 0, the d vectors of a symplectic basis, and their sum S. Choose lifts uᵢ having Q values 0 on 0 and S, and opposite values 0 and 1 within each basis pair. Every translation by uᵢ is available. The d+2 answers Q(a+uᵢ) identify a by polarization and have constant total parity because the projected sum vanishes and d+2 is even. Replacing Q with population membership changes just one bit on each exceptional input a = r+uᵢ. All other inputs keep the original parity.

Two exceptional inputs i,j are separated in a third column k if Q(uᵢ)+Q(uⱼ)+Ω(uᵢ+uⱼ,uₖ) = 1. For paired basis indices use k = 0. For unpaired indices choose either 0 or the partner of i. For 0 and S any basis vector works. For 0 and a basis vector choose its partner or a vector from another pair. For S and a basis vector choose 0 or a vector from another pair. This exhausts the cases. Giving both members of a pair value zero would lose the paired case. The corrected construction was exhaustively checked for d = 4,6,8,10,12,14 on the translated labels. Availability of all translations is proved here for d ≥ 6 with a seed. At d = 6 both Obelisk engines also checked an independent eight-question witness. Thus the seven-bit state and eight-query cost quantify different resources.

## 4. Next foundational reduction

Remove the population-membership primitive. If the only available observations are internal pairings, the radical remains invisible forever under these continuations. The next precise question is whether the positive-third incidence structure supplies a test on arbitrary composite labels that separates even one radical pair. Keeping only pairings gives an exact d-bit countermodel. Any proposed stronger access law must exhibit the specific pair it distinguishes and explain how that operation becomes available.
