# Does otherness require recovery?

[Lean proof](Recovery.lean) · [Kernel output](lean.log) · [Boolean census](boolean.py) · [Counts](boolean.txt) · [8K figure](recovery-8k.png)

I use the [relation proposed in the foundational text](../otherness/OTHERNESS.md#L13). A positive comparison exists, the relation is symmetric and nothing differs from itself. The text explicitly separates this from persistence. The [original source record](../unify-land/research/codex-studies/axiom-backend/EVIDENCE.md#L15) says “the dualities emerge”. I use no assumption of time reversal or compulsory decoding.

## The Profile Recovery Theorem

Every positive comparison already witnesses a difference between two complete answer profiles. If D(x,y) is true, ask both about y. One answers yes and the other no. The profiles exist mathematically even when there is no device capable of asking every question.

Suppose a record f(x) is available. A reader can recover D(x,z) for every original probe z precisely when

    f(x) = f(y) implies D(x,z) = D(y,z) for every z.

Necessity follows by substituting equal records. For sufficiency take any preimage of an attained record and return its row. The result is independent of choice. Thus the row itself is the coarsest sufficient record, unique up to renaming attained records. For symmetric D, it also supports comparisons between two records by substituting one argument at a time. This agrees with the [repository's profile criterion](../witness-independence/input/minimum-recovery/identity/Identity.lean#L10).

If rows separate all objects, the condition becomes injectivity. If two objects share a row, their original names can be forgotten while all answers survive. The Lean proof uses classical choice to exhibit a reader. It does not implement the reader.

## The Fold Theorem

Consider the path 0—1—2—3, with adjacency as D. Fold even vertices to 0 and odd ones to 1. Every positive comparison remains positive. Yet 0 and 2 merge, although only 2 was adjacent to 3. Even preserving every existing edge fails to preserve every answer. The formal counterexample is in [Recovery.lean](Recovery.lean).

There is an important stronger reading. If D means literal inequality and f is required to preserve every positive D, then f is injective immediately. The requirement on f is doing work. A static inequality relation is consistent with erasure, permutation, or no update at all. Even if all comparison answers must survive, the [archive](../Otherness-Reuse/README.md) can simply stop.

## The Recovery Minimum Theorem

For a map on the full binary cube count an input-output link if flipping that input alone can change that output somewhere. Every bijection on n bits has at least n such links since each output varies. Equality requires exactly one input per output and no omitted input, hence a permutation with optional bit flips. Four links suffice on four independent bits. Requiring every pairwise comparison to survive cannot exclude the identity.

The earlier [odd witnesses](../witness-independence/REPORT.md#the-relative-orientation-theorem) have only eight states. Single-bit flips leave that domain, so use a different explicit cost here, the number of ones in a binary linear table acting on ambient bits, with unrestricted four-bit outputs. Three links suffice by keeping three coordinates and appending zero. Recover the omitted bit by XOR of the three with 1. Fewer than three links yield at most four outputs. If outputs must also be odd, every column must be odd since singletons are inputs, so four is again minimal. These are distinct interfaces.

## The First Asymmetric Inverse Theorem

![Three reversible maps](recovery.png)

For any n at least three, the sparsest Boolean bijections with different forward and inverse dependency counts have n+2 forward links and n+3 inverse links. Up to separate coordinate permutations and output complements the only minimum is

    y₁ = x₁ XOR x₂
    y₂ = x₂ XOR x₃
    yᵢ = xᵢ for i ≥ 3.

This derives disagreement and the chain without imposing linearity, structural rigidity, a cycle, or a preferred name. The experiment still assumes independent binary coordinates, reversibility, unequal counts and minimization. Dependency count is a property of a function in specified coordinates. It need not equal gate count or physical communication cost.

**Proof.** There is a matching of outputs to distinct essential inputs. Indeed, any k outputs attain all binary patterns, so depend collectively on at least k inputs. For completeness, if a proper nonempty subset attains equality, match that subset recursively and delete its inputs. Applying the bound to its union with any remaining subset proves the bound after deletion. Otherwise every proper nonempty subset has slack, so match one output arbitrarily to a neighbor and recurse. The one-output case is immediate.

Name the matched variables alike and normalize constant complements at the output. With at most two extra links all but at most two outputs copy their input. If a single output has extra inputs, fixing the copies leaves a permutation of one bit. The output is its matched bit XOR a function of the copied bits. Undoing it uses exactly the same dependencies, even for a nonlinear function.

Otherwise two outputs each depend on two inputs. Each is balanced because every output word occurs once. A balanced two-input truth table has two ones. Adjacent ones on the Boolean square omit an input. Opposite ones give XOR or its complement. Thus both outputs are disagreements after normalization. Draw one arrow from each exceptional output index to its extra input index. A two-cycle would give identical normalized answers and destroy bijectivity. If neither arrow ends at the other exceptional output, both extra inputs are copies and the inverse has equal size. The only remaining case is a two-step chain. Then recovering the first bit requires y₁ XOR y₂ XOR y₃. This adds exactly one link and proves attainability.

**Count check.** On four bits the chain has a unique matching, and ordering the three chain positions fixes the fourth. There are 24 input orders, 24 output orders and 16 independent output complements, giving 9,216. On three bits the very same mechanism takes five links to six. The fourth wire passes through untouched. This explains why the mechanism alone does not force four names.

| Forward | Inverse | Labeled four-bit bijections |
|---:|---:|---:|
| 4 | 4 | 384 |
| 5 | 5 | 4,608 |
| 6 | 6 | 32,256 |
| 6 | 7 | 9,216 |

The checker groups all 65,536 support tables by independent row and column permutations with [census.py](census.py). Through six links it enumerates every balanced truth table on each exact support after setting its zero-input value to zero. It tests all 16 inputs, computes inverse dependencies by individual flips and restores orbit sizes and complements. A separate count gives 23,040 bijections with a single three-input row and 18,432 with two two-input rows. The two-input rows split equally between equal and unequal inverse sizes. Run **lean Recovery.lean** and **python3 -B boolean.py** here. Lean checks the profile results and fold only. The general sparsity argument is written and the four-bit case is exhaustive.

## What remains

The [previous minimum](README.md#the-six-to-seven-theorem) required every name to have a distinct structural role. This route trades that condition for a measurable question about direction. Recovery itself cannot demand unequal counts. To derive a preferred direction we need to explain what fixes the allowed probes. With arbitrary recoding of the output, composing any bijection with its inverse gives the identity. Even the asymmetry disappears unless the coordinate distinctions have independent meaning.
