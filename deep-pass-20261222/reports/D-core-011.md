# D-core-011: obelisk-v6 WALL.md, part 11 of 13

## What this pack is

One file slice: `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, part 11/13. It is a listing of Lean theorem statements, with the axioms each one uses. It has no prose beyond section headers and "Definitions locked" name lists. It has no date. It starts and ends mid-statement. All claims are labelled speaker `ai`.

The task said the pack holds v6 and v7 documents. It does not. There is only this v6 slice, and no mention of v7.

## What it says the algorithm is

Nothing. There are no steps, loop, start condition or finishing rule. It does not say what Obelisk is, and nothing about otherness, the 32 words or the language. So it cannot settle how v6 differs from any other version.

## What is stated as proved

I did not build or run any of it. In the pack, 909 theorem entries list only the standard Lean axioms (propext, Classical.choice, Quot.sound), a subset, or none. No `sorry` appears. That is the file's own record, not a check of mine (001).

- **Ladder bound.** For a cocycle on n bits that vanishes on proper subgroups and is not trivial, degree+1 is at least 2^n - 2 (007). At that degree existence is stated, with its reading equal to the polynomial L n (009). For three bits, L is the product of the seven nonzero linear forms (010).
- **Memory and retention.** Best retention of single words is 1/d if all higher words are erased (024), and 1 - 1/d if only the top word is erased (025). A higher-degree optimum is given by a polynomial (026). Keeping d generators needs at least about d/2 qubits of memory as error goes to zero (027). The smallest "forgetting defect" has a closed formula (028).
- **First-order limit.** A channel that erases higher words can carry matrix M exactly when M's nuclear norm is at most 1 (029). A braid step exceeds this, so such channels cannot do it (030). One sharp projection reaches at most 1/2 (031).
- **Cone and cells.** A product cell sits on the lateral interface; an entangled cell sits at the centre (011, 012). There are 9 product and 6 non-product two-cell Lagrangians (013).
- **Histories.** States with the same summary stay within the summed step defects, capped at 1 (016). A rotation example shows they can still become fully distinguishable (017).
- **Other.** Lüders one-bit entropy bound (014), memory dimension bound (015), infinite-order Fibonacci braid word (018), pairing Gram rank 2^n (019), Q8 fusion join (020, 032), channel criteria (021, 023), eight-endpoint witness (035), five-cell Krylov polynomial (037).

## Changes and corrections

The one visible progression is in the ladder theorems. The file's order runs as follows.

1. The first versions assume cited results: Quillen polynomial and Bockstein exponent two (002), plus SqOneImage for existence (003).
2. Exponent two is reduced to an integral statement (004), then proved (005).
3. Quillen polynomial is proved for a reading called theta (006).
4. SqOneImage is proved (008). The final "proved" theorems carry no cited hypothesis (007, 009).

So the 23 entries flagged "takes a cited hypothesis" include ladder ones that later modules replace. I did not check that every one of the 23 is replaced.

One negative result: the "first map" is not a physical channel for two or more generators (022). Its meaning is my reading of nearby statements.

Nothing is marked withdrawn or retracted in this slice. No contradictions found. Claim 036 gives two facts about crossing bits that fit together: zero derivative at the maximum, nonzero derivative for an interior mixture.

## Not read, or not settled

- I read every line of the pack.
- I did not read parts 1-10, 12 or 13, or any `.lean` file. So definitions such as theta, `RetentionFeasible`, `negMass`, `QFactoring` and the cone predicates are names only here. Plain-English readings of them in the claims are inferred from neighbouring statements.
- The listing also uses names outside the `ObeliskV6` prefix (`Obelisk.Substrate`, `Obelisk.Readings`). This slice does not say where they are defined.
- Claim 001's "part 11 of 13" comes from the pack header, not the quoted text.
