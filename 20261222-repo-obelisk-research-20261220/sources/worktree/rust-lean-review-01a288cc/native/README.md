# Obelisk as a language

**A program describes a boundary, the ways its two sides may interact and what must remain answerable afterward. The compiler derives a representation.** One consequence makes this a programming language worth exploring. A programmer can change one line, ask which earlier identifications have become illegal, and receive the smallest missing distinction together with an experiment that exposes it.

[Open the one-cell playground](playground.html) · [Source examples](examples) · [Compiler](ob) · [Derivations and limits](Results.md) · [Lean proof](Probe.lean) · [Checked outputs](audit/run.log)

## Write a program

The hole is a live signed word. The expression to its left acts on the left, the one to its right on the right. The programmer grants a whole interaction at once. Ordering inside a product follows operator convention. In a sequence after an arrow, time runs left to right.

```text
boundary coupled : signed 1
  read sign
  allow together = Z | _ | X
  compare X ~ Z
  need Z | _ | I

boundary split extends coupled
  allow left = Z | _ | I
  compare X ~ Z
  need I | _ | X
  run X -> together left
  run Z -> together left
```

A compiler that saw only multiplication would report two distinct matrices. A compiler that saw only today's sign would identify them in both declarations. Here the answer changes at the second declaration.

| Boundary | What can happen | Smallest state | What the program discovers |
|---|---|---|---|
| coupled | Either stop or repeat the whole interaction | sign and x XOR z | X and Z can replace each other forever. I and J are also merged, so left alone cannot be reconstructed. |
| split | The left operation can also happen independently | sign, x XOR z and x | X and Z separate in one move. The right operation is already affordable since z = (x XOR z) XOR x. |
| calibrated in [crossing.ob](examples/crossing.ob) | Also admit a quarter phase turn | sign, x XOR z, x and low phase | I and iI separate. All 16 signed words now have different futures. |

For coupled, start at X. The next word is Z·X·X = Z. Start at Z instead and it becomes Z·Z·X = X. They alternate forever, always giving the same sign. With left alone the results are ZX = −J and ZZ = I. This is the entire first example by hand.

**The representation really disappears.** The [compiled coupled program](build/coupled.json) keeps two bits, say h and t. An interaction runs h ← h XOR 1 XOR t and leaves t alone. The running machine never needs x or z. A request to multiply its state by some arbitrary new word would be a type error. Equality at this boundary is deliberately weaker than equality in the full algebra.

The memory bound covers every possible input. If the program promised only X or Z at entry, the coupled sign trace would be constant and require zero bits. An input promise is part of the problem.

## What actually comes first

The historical corrections matter. [The earlier statement](../../../obelisk-target/_from-tmp-20261209/obelisk-run-dirs/obelisk-compose/arkenos-dialogues/0094.md#L986) places two fields and a boundary first. [The December 11 source records](../../axiom-backend/EVIDENCE.md#L10) include “1. positivity exists”, “two alternatives”, “there exist fields” and the correction “the dualities emerge”. [The algebra statement](../../obelisk-core/PROVENANCE.md#L3) says “the axiom is the algebra. y = binary x sign”. I would preserve the distinctions between those formulations in the type system. They do not constitute one historically fixed list of independent axioms.

1. **An attainable difference.** Under one explicit interpretation take a nonempty carrier, permit all its subsets and ask whether a subset is occupied. Empty and occupied are attainable even on a singleton. An inhabited type with the law other(a) = b iff a ≠ b has exactly two answers. Conversely two answers give a unique such exchange. Positivity alone leaves the probe and admissible domain unspecified. See the [conditional reconstruction](../../axiom-backend/Alternatives.lean#L15).
2. **Four responses emerge once all Boolean responses to that bit are allowed.** Read the two columns in the order empty, occupied. The rows 01, 10, 11, 00 are is, is not, both, neither. Reversing the input exchanges the first pair. Reversing both input and output exchanges the second pair. On names these permutations commute. A language that baked in four unrelated truth constants would lose this construction.
3. **A frame needs a realization.** Separately, the [port law](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L275) with three distinct ports a,b,e produces d = s(a,b,e) and reciprocal exchanges. With rational anchors 0,∞ and e = 1 the fourth is −1. On the ordered lines ∞,0,1,−1, reciprocal slope and negation give the two permutations above. The native frame and both rational exchanges agree. Choosing linear representatives retains a sign the lines forget.
4. **A crossing has a record.** In [BinarySign](../../../obelisk-v7/core/Obelisk/Readings/BinarySign.lean) X flips a binary position and Z flips a mark at position one. Switching their order alters the mark exactly when both moves are present. This gives AND, hence conditional selection by XOR. In the real matrix representation XZ = −ZX, J = XZ and J² = −I. With an independent i, Y = iJ has Y² = I. The prototype's signed type opts into the four phases and tensor composition. Its sign sensor reads the high bit of an explicitly ordered phase. It is a supplied calibration.
5. **The geometric boundary has its own tests.** [Primitives](../../../obelisk-v7/core/Obelisk/Primitives.lean#L34) defines the ordered fields, apex and interface r = 1−h. At a fixed meridian the exterior site (3/4,1/2) has radial and vertical setpoints (1/2,1/2) and (3/4,1/4). Both pass the closed cone test. With the extra chart r² = x²+z² and comparison D = ρ−hI/2, 4 det D = (1−h)²−r² = −5/16 here. An order test, a site and a state transition have different types. No time evolution follows merely from having a site.
6. **The compiler's obligation.** For admitted inputs S, a read r and target t, [recovery](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) gives a decoder on attained records precisely when r(u)=r(v) implies t(u)=t(v). For a live value, the target is the entire family of permitted future readings, including action availability if it varies. [Interface.lean](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L76) supplies the equivalence and its coarsest stable relation. The representation is the equivalence class. Its mathematical size, the cost of probing for it and its physical implementation can differ.

[Theory §2](../../../obelisk-v7/THEORY.md#L32) gives genuinely different entrances. System P supplies a projective line and exchange behavior, then normalized positivity and the chart. System O supplies sharp observables, state-independent next-port probabilities and unbiasedness. Removing unbiasedness leaves a free anticommutator parameter. Unseen multiplicity can remain even with unbiasedness. System Q uses a real quadratic algebra, formal reality and a nontrivial abelian special automorphism group for the real slice. A native compiler should mark which route furnished a result. It should never infer a physical Hilbert space from a Boolean table alone.

## What I would make first-class

The working language implements the signed boundary, comparison, replay, extension checks and the three demonstrations in [origin.ob](examples/origin.ob). This larger design is a proposal.

| Form | Meaning | Compiler obligation |
|---|---|---|
| field | Admissible values and any preparation promises | Supply an inhabitant or report emptiness |
| boundary | Left and right ports and an allowed interaction protocol | Preserve order, shared state and allowed actions |
| reading | A map out of a boundary, with an explicit calibration | State exactly what its equalities forget |
| distinction | Two admitted histories with different required answers | Return a shortest separating experiment when decidable |
| repair | A refinement of an inadequate record | Pair a lower bound with a decoder attaining it |
| seal | Replace a live implementation by its smallest sufficient record | Prove closure for the entire declared interface |
| link | Give an environment access to a boundary | Recheck both action and observation rights, including shared writes |
| witness | A replay, exact calculation or proof, carrying its assumptions | Keep those three evidence levels separate |

In particular I would give **a failed recovery a result type**. A caller can pattern-match on a decoder, a collision with a priced repair, or an unresolved obligation. An unresolved search limit can never mean two terms are equal. A blocked upgrade explains what must have been retained **before** sealing. It cannot retrieve an erased bit.

Here is proposed syntax for an ordinary function call through that type. Only the earlier signed examples are executable today.

```text
let archive = seal coupled(w)
match recover archive for left
  decoded f        => emit f(archive)
  collision u v p  => return p
  unresolved goal  => defer goal
```

At a link, take the union of permitted experiments before minimization. Two separately compiled records may share a bit, or alternating two ports may reveal a distinction invisible to either alone. The [earlier language study](../../../obelisk-target/language/EXPLORATION.md) gives a 3-by-3 port example requiring 27 joint states, a shared-port family with growing memory and an instantaneous-loop counterexample. Its [rerun](audit/futures.log) also shows why permission must be observable. Restrict the first network implementation to deterministic components with disclosed shared registers and at least one delay on each cycle. Prove more generous feedback rules separately.

## The quantum fault line

```text
interfere X*Z ~ Z*X
```

The input implementations are J and −J. Every density matrix has identical output under the two ordinary channels, since the two minus signs cancel. The [exact Swift run](build/origin-3.receipt.json) also checks the specific input |0⟩ and the |1⟩ effect, giving 1 and 1.

Now supply the known implementation J on the reference branch and the queried W on the other branch. Starting from |+⟩|0⟩, diag(J,W) gives |+⟩|1⟩ or |−⟩|1⟩. The effect |+⟩⟨+| ⊗ I gives **1 and 0**. This uses a specified coherent implementation. An arbitrary unknown channel does not furnish its controlled lift. [Araújo, Feix, Costa and Brukner](https://arxiv.org/abs/1309.7976)

That distinction deserves a compile-time rule. A signed implementation can be sent to a channel consumer. Passing a channel back into a program that interferes implementations requires extra data. The compiler can show the exact two representatives that make the attempted conversion ambiguous. The numerical sign in the first example is a software record, independent of this Born experiment.

## What belongs in the language versus its libraries

I checked the [18-operation native schema](audit/core.json), [local suite](audit/tools.json), [historical replays](audit/replays.log) and [supplementary cases](audit/compare.log). This map covers the current native operation surface. The names below are actual engine operations. The right column describes the proposed language boundary.

| Family | Native operations | What a program should declare |
|---|---|---|
| Alternatives and expressions | frame, comparison, boolean, word | Which distinctions can be named, tested, crossed and composed |
| Port geometry | projective, interpolate, links | Anchors, chart, order of transport and whether the reading keeps the determinant dual |
| Exact linear and probabilistic models | operator, quantum, dynamics | Scalars, tensor order, preparation, channel, effects, time step and any read/lift pair |
| Recovery | finite, apply | Allowed records, targets, probes and contexts, with executable decoders |
| Search and propagation | sat, force_compile, force_graph, phase_fold | The same constraint may have several presentations. Preserve counts only under a count-preserving translation, otherwise compare feasibility and mapped witnesses. |
| Table structure and limits | group_curvature, orthogonality | Explicit finite table and deletion model, or a supplied finite-state infinite sequence |

Overlap and exact covers, higher-order probes, trajectory width, noisy memory, entropy, formation and participation have separate hypotheses in [CANON](../../../obelisk-v7/CANON.md#L78). Express them as libraries with checkable obligations. For instance a shared setpoint provides an admissible read, a rule selecting a writer provides dynamics, and a later test of that write makes memory necessary. A sum of local costs needs an argument about allowed joint futures. A finite exact memory theorem does not price a noisy quantum simulator. This review does not individually verify every v7 theorem.

## Programming language choices

I would choose the **standalone boundary language** as the public interface, with a small typed intermediate representation shared by a Lean embedding and a native executor. Keep the current Swift engine as a replay oracle. Rust can host the parser, modules and long-running runtime when that engineering work earns its cost. The present parser uses Python and the browser demo uses JavaScript. The earlier [host-language study](../languages/README.md) gives the measured tradeoffs.

A Lean-first embedded language wins when most programs introduce new lemmas. It makes the cost of proving richer results visible, while ordinary users inherit elaboration and toolchain complexity. A Rust-only API wins when packaging is paramount, at the cost of awkward mathematical extension and explicit proof exchange. A circuit-first language handles linear resources well but starts too late for the question of how a distinction becomes an observable.

The precedents are real. Preserving and reflecting observable behavior under contexts is the concern of [fully abstract compilation](https://arxiv.org/abs/1703.09988). [Proto-Quipper-M](https://arxiv.org/abs/1706.02630) separates parameters from circuit states. [Quantum Circuits Are Just a Phase](https://arxiv.org/abs/2507.11676) explores higher-level descriptions of quantum programs. Obelisk's design bet is that a developer should be able to **change the allowed contexts and receive the exact representation cost, counterexample and replacement code together**. This is a design proposal, with no priority claim.

## Run it

From this directory, the playground is offline. The non-native signed examples require Python 3.9 or later. Native checks use the adjacent macOS Apple silicon launcher. Lean uses the shared read-only cache.

```sh
./ob examples/crossing.ob
./ob examples/dual.ob
./ob examples/wide.ob
sh run.sh
python3 tests.py
sh verify.sh
```

The playground accepts one one-cell boundary, read sign, named interactions and one comparison. The CLI allows multiple declarations, inheritance, products and tensor literals, explicit traces and the affine need query. All declarations in a block apply to every query there. A query reports a failure without adding permission. Wide ordinary contexts run symbolically up to 4,096 cells. With dual, one to three cells use exhaustive minimization and larger widths support symbolic pricing only. The check option enumerates at most two cells and 12 contexts on the affine path. The interference demo takes real one-cell implementations. This is a research compiler with a deliberately small grammar and no general recursion, network linker or verified code generator.
