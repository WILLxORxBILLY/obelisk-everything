# Register concordance

Tokens in reader order, checked against the v3-sovereign receipt and the Complete edition. Prices here reproduce the old intrinsic change column. The older intrinsic tally differs from the later Algorithm narrative for produce. Neither is used to price real arithmetic.

| # | Word | Change | Receipt signature |
|--:|---|--:|---|
| 1 | `model` | 0 | `model(name, ports, cases, laws) -> ModelScope` |
| 2 | `port` | 0 | `port(id) -> PortId  \|  port(u: Rat, v: Rat) -> Port<Rat>` |
| 3 | `line` | 0 | `line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>` |
| 4 | `case` | 0 | `case([x_0, ..., x_{N-1}]) -> Domain<N>` |
| 5 | `word` | 0 | `word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>` |
| 6 | `bit` | 0 | `bit(b: Bool) -> Formula<k>` |
| 7 | `read` | 0 | `read(i: Fin k) -> Formula<k>` |
| 8 | `compare` | 0 | `compare(u, v) -> BitVal` |
| 9 | `other` | 0 | `other(a: Formula<k>, b: Formula<k>) -> Formula<k>` |
| 10 | `change` | 1 | `change(a: Formula<k>, b: Formula<k>) -> Formula<k>` |
| 11 | `branch` | 1 | `branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>` |
| 12 | `turn` | 0 | `turn(a: Profile, x: Profile) -> Profile` |
| 13 | `braid` | 0 | `braid(a: Profile, x: Profile) -> (Profile, Profile)` |
| 14 | `produce` | 0 | `produce(x: Profile, y: Profile) -> Profile` |
| 15 | `witness` | 0 | `witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>` |
| 16 | `compose` | 1 | `compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>` |
| 17 | `compile` | 0 | `compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine` |
| 18 | `enact` | 0 | `enact(word: SignedWord<n>, target: SignedWord<n> \| Dual) -> SignedWord<n>` |
| 19 | `covers` | 0 | `covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>` |
| 20 | `force` | 0 | `force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal` |
| 21 | `switch` | 0 | `switch(n_vars: Nat, clauses_3cnf) -> ForceVal` |
| 22 | `perp` | 0 | `perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>` |
| 23 | `cancel` | 0 | `cancel(W: [Fin N -> Bool]) -> Vec<u64>` |
| 24 | `derive` | 0 | `derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>` |
| 25 | `reuse` | 0 | `reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal` |
| 26 | `reversible` | 0 | `reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal` |
| 27 | `build` | 0 | `build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal` |
| 28 | `encode` | 0 | `encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal` |
| 29 | `decide` | 0 | `decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec` |
| 30 | `perp_inf` | 0 | `perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness` |
| 31 | `prove` | 0 | `prove(goal, cert) -> Verdict` |
| 32 | `refute` | 0 | `refute(goal, cert) -> Verdict` |

## Foundation source texts

Each F entry below links to its original register text at the consolidated commit. The source hash agrees with both register digests.

- [F1. Existence](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md)
- [F2. Otherness](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md)
- [F3. The query](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md)
- [F4. Recursion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md)
- [F5. The four distinctions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md)
- [F6. Neutrality](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F6/text.md)
- [F7. Fusion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md)
- [F8. Comparison between generated queries](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md)
- [F9. The nonlinear operation: change](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md)
- [F10. Ordinary logic emerges](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F10/text.md)
- [F11. A program](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md)
- [F12. Formulation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md)
- [F13. Derivation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md)
- [F14. Equivalence](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md)
- [F15. The preservation principle](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md)
- [F16. Force](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md)
- [F17. Derivability](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md)
- [F18. The turn](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md)
- [F19. The crossing](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md)
- [F20. Trace](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md)
- [F21. Trace becomes a query](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md)
- [F22. State emerges](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md)
