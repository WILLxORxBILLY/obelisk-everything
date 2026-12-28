# Obelisk, starting with one pair

Open [FirstPrinciples.html](FirstPrinciples.html) locally. It has no network dependencies. Its tables compute from the displayed definitions in JavaScript. The checked example and the proof sources are separate files.

## What to change

Start with two anchors a, b that compare positively. Let p = a + b and let 0 = a + a. On the four targets 0, a, b, p the readings u = B(a,−), v = B(b,−) take all four bit pairs in order.

| Target | u | v | d = u ⊕ v | j = uv | After turn a | After turn b |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| a | 0 | 1 | 1 | 0 | a | p |
| b | 1 | 0 | 1 | 0 | p | b |
| p | 1 | 1 | 0 | 1 | b | a |

1. **Change the record.** Keep d and ask for j. The pair (0,p) refutes recovery. Keep (d,u) instead. Now v = d ⊕ u, so the answer follows. One more bit is necessary and sufficient if the original record stays and any binary supplement is allowed.
2. **Change the cases.** Exclude 0 and d alone determines j. With a supplied 1, j = 1 ⊕ d works on the remaining three cases. Try the same expression on the omitted row to see why the claim depends on the domain.
3. **Change the cost question.** On all four cases, j is recoverable from u,v. To compute j directly costs one product in the shared affine model. Every affine column has even parity on the four rows, whereas j has odd parity. To send one bit to an unrestricted decoder also costs one product. Any nonconstant decoder on one bit is identity or complement. Sending two bits costs zero products before decoding, since u and v can be sent unchanged.
4. **Change the menu.** Observe u. A turn by a preserves it, so two states suffice. A turn by b makes the next reading u ⊕ v. Current and next readings together distinguish all four profiles, proving the four-class lower bound. Retaining the full pair gives the matching construction. With 0 excluded the same argument gives three classes. This argument supplies minimality independently of the emitted class count and reuse certificates.
5. **Keep the sign.** XZ and ZX differ by a sign in the signed model. The binary calculation predicts that difference. Recovering which order actually happened requires an observation that separates the orders.
6. **Move the geometric point.** The meridian chart and normalized symmetric forms are supplied realizations. At h = 1/2 and r = 3/4 the two depths are 1/2 and 3/4. At h = 1/2 and r = 1/2 the ends meet. The chart's weak cell inequality includes this limit, while an active line requires two distinct ends.

## What ran

Source base [5d1b7f0](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). The evaluator was built with Cargo and Rust 1.90.0 using the repository walkthrough's obelisk-core stand-in. The same build matched the dictionary and five reference examples in the prior execution and selection replay. Lean 4.36.0 checked the local files. No changes to the reference compiler or the archived mathematics.

| Input | Command | Outcome |
|---|---|---|
| [OnePair.obl](OnePair.obl) | `obelisk-lang run OnePair.obl` | Exit 0, all 18 judgments satisfied. [Receipt](OnePair.json) |
| [ZeroBudget.obl](ZeroBudget.obl) | `obelisk-lang run ZeroBudget.obl` | Exit 0, the single refutation is correct. [Receipt](ZeroBudget.json) |
| Each of the 19 judgments reversed separately | `obelisk-lang run negative.obl` | Exit 2 every time, with just that verdict refused |
| Both native inputs | `obelisk-lang certify NAME.obl NAME.raw.lean` | Exit 2, the isolated build lacks StandardComplexity. See below. |
| [OnePair.lean](OnePair.lean) | `lean -DwarningAsError=true -DmaxRecDepth=100000 -DmaxHeartbeats=4000000 -o OnePair.olean OnePair.lean` | Exit 0 after deletion of the unused import, 24 declarations audited |
| [ZeroBudget.lean](ZeroBudget.lean) | `lean -DwarningAsError=true -DmaxRecDepth=100000 -DmaxHeartbeats=4000000 -o ZeroBudget.olean ZeroBudget.lean` | Exit 0, three separately written theorems audited |

Run `python3 replay.py` with Lean 4.36.0 on PATH. The script rebuilds 20 dependencies in a temporary directory from the bundled Lean sources or the indicated Git revision. It checks their hashes against [modules.txt](modules.txt), then checks both proof files. The successful declarations use at most propext, Classical.choice and Quot.sound. No sorryAx appears in them. The replay verifies Lean, while the JSON files record the separate compiler runs.

### Certificate issue isolated by ZeroBudget.obl

The main emitted certificate needs only ForceDictionary. Removing the unused StandardComplexity import matches the language walkthrough's isolation procedure. After that removal the automatically emitted **ZeroBudget** certificate still fails with exit 1. The evaluator asks whether one output bit can carry j with **zero** paid gates. The emitter instead claims no **one**-gate realization exists. A single gate computing j is a counterexample, and Lean rejects the emitted statement. The discarded certificate is excluded from the verified results.

The source of the mismatch is [engine.rs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2772-L2785), where the negative payload loses the budget, followed by [lean_cert.rs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/lean_cert.rs#L812-L826). ZeroBudget.lean independently uses the actual u,v,j columns from OnePair.lean. It exhibits the existence of a collision for each of eight affine formulas, rules out every Boolean decoder, and checks the three-case identity.

## Primary reading

- [The register D1–D7 and F1–F22](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec)
- [The v6 theory and its premises](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md)
- [The algorithm and the six original steps](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ac38cd47e8a741284ae7c3cb15d12ba9c913a43/algorithm-20261223/ALGORITHM.md#L964-L978)
- [The language walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/11d7a01c67dc1a640438f6dc1b27eb2c3f091c64/obl-20261223/OBL.md)
- [The framework walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc753bae508a06e98b40684446f6cbc84b9d126f/framework-20261223/CHAIN.md)
