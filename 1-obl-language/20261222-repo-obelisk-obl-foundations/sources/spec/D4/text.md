## D4. One preservation rule (author's item 3)

**Statement (author).** What distinctions must survive?

$\boxed{R(x)=R(y)\implies q(x)=q(y)}$

`R` is what survives; `q` is what must remain determinable.

**Reading.** `q` is determinable from `R` iff `q` is constant on every R-class, equivalently `q` factors through `R` (`q = f ∘ R` for some `f`), equivalently `ker R ⊆ ker q`. Write this judgement `R ⊢ q`.

**Amendment (author).** "None needs a separate primitive instruction." The seven constructions in the table are derived uses of the rule, not language primitives. Where successors/traces come from (O4.3) is therefore expected to be supplied data (e.g. via the comparison relation), not syntax; still to be stated explicitly.

**Status in the language.** This is a _judgement_, not an expression. The language now has two layers: queries (D1–D3) and the preservation check over them. The check is the natural core of the "checker" the mission requires.

**Verified properties (brute force, |X| = 8, random R: `.arkenos` session cell 3)**

- _Compositional:_ if `R ⊢ p` and `R ⊢ q` then `R ⊢ other(p,q)`. The queries determinable from R form a GF(2) subspace. Consequence: checking the leaves (probes) suffices to check every program. Verified over 2000 random R.
- _Unique minimum:_ for a set of queries Q, the coarsest sufficient R is the partition by joint outcomes `x ↦ (q(x))_{q∈Q}`; every sufficient R refines it. Verified exhaustively on 21 trials only; it is also a short standard argument.

**Constructions reduced to the rule (author's table, with standard counterparts noted)**

| Concept        | Reduction                                                   | Known counterpart                                |
| -------------- | ----------------------------------------------------------- | ------------------------------------------------ |
| Force          | Restrict to one occupied record value                       | conditioning on an R-class                       |
| Recovery       | Check preservation across all cases                         | decoding / recoverability condition              |
| Memory         | Retain the distinctions required by future queries          | sufficient state for future queries              |
| Reuse          | Check preservation of permissions and successor records     | congruence / invariance under steps              |
| State          | Identify traces with identical observable futures        | Myhill–Nerode equivalence                        |
| Minimality     | Find the coarsest sufficient representation                 | minimal automaton / minimal sufficient statistic |
| Counterexample | Two indistinguishable cases with different required outcomes | the witness of `R ⊬ q`                           |

**Open (raised by D4)**

- **O4.1 Kind of R.** Is R a function into records, an equivalence relation, or itself built from queries (R = tuple of probes)? The last would make the language self-contained: "R ⊢ q" iff q lies in the span-closure of R's probes, when R is ⊕-generated.
- **O4.2 Deciding the rule.** Over finite X it is decidable by grouping by R (one pass). Over unbounded X it is not in general. Determinism of the _checker_ depends on X being finite or on a proof discipline.
- **O4.3 Time.** State, Memory and Reuse speak of traces, futures and successors. No construct yet supplies steps or traces.
- **O4.4 Quantum reading.** If R is a measurement record, `R ⊢ q` says q is determinable from the outcome. Whether a quantum analogue (coherence-preserving recoverability) is intended is open.
- **O4.5 Canonical counterexample.** If the checker emits counterexamples, which pair it returns must be fixed (e.g. least pair in a fixed order of X), or the trace will vary.

**Determinism notes**

- The judgement is a pure property of finite data: deterministic.
- Two places variation could leak in: choice of counterexample (O4.5) and choice of representative when computing the minimal R (fix it as the canonical partition, not a chosen labelling).

***

