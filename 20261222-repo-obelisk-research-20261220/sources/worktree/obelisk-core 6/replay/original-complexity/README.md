# Original Obelisk complexity derivation

This replay uses the original six-test construction and asymptotic argument. The [six-test proof](OneOther.lean) is copied byte for byte from the original Obelisk session and rechecked with Lean 4.36.0. The [asymptotic proof receipt](asymptotic-proof.json) records the separate recheck of the original finite signed calculus theorem.

## The common starting point

On the original two alternatives, s is exchange. The ternary relation T(a,b,c) is true when s(a)=b, s(b)=c, or s(c)=a. In binary encodings this is exactly (a XOR b) OR (b XOR c) OR (c XOR a). The native signed calculus reproduces its truth table. In particular T(u,u,v) forces opposite bits. A shared reference r represents false by agreement. Either orientation works.

For each clause a ∨ b ∨ c, the compiler emits the three literal-complement tests, the auxiliary complement test T(u,u,ū), and the two tests T(a,b,u) and T(ū,c,r). This is six tests per clause, including duplicates. Identical ordered clauses share their auxiliary names, as in the original proof. Every satisfying assignment extends to a realization. Every realization gives a satisfying assignment by reading each positive-variable bit relative to r.

## The two consequences

| Route | Original consequence |
|---|---|
| P=NP | A polynomial-time procedure decides whether finite systems of the ternary exchange test have a global realization. A certificate is one bit per name, checked against the triples. A witness can be recovered by testing whether prefixes extend. Conversely a polynomial-time decision procedure for exchange feasibility would give a polynomial-time 3-SAT procedure by this six-test compiler. |
| P≠NP | There is a sequence of opposite-SAT 3-CNF pairs on which each fixed deterministic polynomial-time test eventually agrees. Apply the same compiler to both sides. The resulting exchange-system pairs have opposite feasibility. Each polynomial-time exchange test pulls back to a polynomial-time test on 3-CNFs, so it eventually agrees as well. The converse follows because a polynomial-time exchange feasibility procedure would distinguish every pair. |

The second row combines the original asymptotic escape theorem with the six-test compiler. Its universal quantifier ranges over each fixed polynomial-time test, with an eventual threshold for that test. The Lean theorem treats a countable family of tests closed under finite signed formulas. The complexity-class instantiation and the transfer through the six-test compiler are written arguments. These are two conditional consequences for the same exchange problem. Choosing the true hypothesis is the general P versus NP question.

## What the deterministic native run checks

The representative examples both use one variable and two clauses. Two copies of x ∨ x ∨ x yield a witness. Conjoining x ∨ x ∨ x and ¬x ∨ ¬x ∨ ¬x yields no realization. The complete replay checks all 4,161 ordered 3-CNFs with zero, one or two clauses over two variables, allowing repetitions. Direct native SAT and native feasibility on the exchange constraints agree in every case. A second exhaustive truth table checks the source decisions. Each returned exchange witness is checked in both orientations and decoded back into an assignment satisfying the input.

For native solving each ternary test is encoded as the conjunction of (x ∨ y ∨ z) and (¬x ∨ ¬y ∨ ¬z). The original map is in OneOther.lean. The generator assembles literal data and independently validates certificates. The frozen replay requires no Node or Python.

From the extracted obelisk-core directory run

```sh
./replay/original-complexity/check.sh
```

The check verifies the pinned native binary and data hashes. It replays each request with its expected receipt and compares every result byte for byte. The [examples](examples.json) give the two formulas, ternary tables and results. The [summary](summary.json) gives coverage and the [ledger](receipts.tsv) gives individual receipts.
