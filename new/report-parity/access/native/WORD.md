# One final comparison reads an odd cut

Use the original complete five-name table. Let X be any one of its fifteen reached inputs. Start a separate moving target at A. In time order apply

```text
C X C B X C X B C D X B
```

**Compare the final target with E. The result is the coefficient of C in X.** Every occurrence of X uses the same original input. Each letter acts by the existing `turn(actor,target)`. There is no decision between turns, intermediate bit record, Boolean combination of observations or extra name. The inputs are the five seeds and their ten distinct pair sums, each pair sum available from a single positive turn.

Here is the complete list of tests in [Word.obl](Word.obl). Each row is a separate experiment. A cut lists the coefficients whose parity the final comparison reads.

| Word in time order | Final probe | Cut | Turns |
|---|---|---|---:|
| `BXBXCBXCXC` | E | ADE | 10 |
| `BXBCDXCXCBX` | E | ABCDE | 11 |
| `CXCBXCXBCDXB` | E | C | 12 |
| `BXCDAEXBCX` | D | C | 10 |
| `BXACBXCX` | D | ACE | 8 |
| `BXBXCXCXDX` | C | ABCDE | 10 |

The first three experiments reserve A and E. Neither is used as a **constant** actor. The variable X can of course equal either one on an individual input. The ABCDE cut distinguishes all five singletons from the ten pairs. Every cut in the table has odd size. A fixed comparison with any old XOR query has even parity on the five seeds, so none of these cuts is available from such a query alone.

The words rely on the permission to reuse X as an actor and on having the indicated old names available. They give possible tests. They do not supply an autonomous choice of test or make the C coefficient invariant under renaming. The [earlier experiment](README.md) has a different interface, using the input as the initial moving target and reading several interaction bits.

## Minimum lengths in two classes

[The replay](word.py) performs exhaustive breadth-first search. The cost counts every turn, including each use of X. Setting up the input and the one final comparison are outside this count.

| Allowed constants and probe | One-name cut | Three-name cut | Five-name cut |
|---|---:|---:|---:|
| Any of the five for each constant and the probe | 10 | 8 | 10 |
| Only B,C,D as constants and E as probe | 12 | 10 | 11 |

Both searches start at A and allow X throughout. The goal is **some cut of the stated size**. The displayed witnesses attain each lower bound, including C itself in both classes. By renaming, the first class also covers every choice of initial seed. These bounds concern fixed words using just the listed actors. They do not cover arbitrary derived constants, conditional tests or reading a transformed probe.

The search represents seed $i$ by edge $0i$ on six vertices and the sum of seeds $i,j$ by edge $ij$. The comparison of two edges is positive exactly when they have one endpoint in common. A turn swaps the endpoints of the actor in the target edge. The replay checks this representation on all 225 ordered pairs.

A search state records the current target edge on each of the fifteen inputs. A constant permutes all fifteen entries by the same swap. X applies the corresponding input swap to each entry. Identical states have identical possible futures. For speed the search also orders interchangeable constant names by first use and remembers how many have appeared. This loses no shortest witness. In the first class, permuting B,C,D,E relabels the probe and input rows and preserves cut size. In the second class, permuting B,C,D has the same effect while fixing A,E. The [log](word.log) gives the layer sizes.

## Verification

Native cases spell out each word separately for all fifteen inputs. Literal bit lists in `force` are expected answers used only for checking. [WordRows.lean](WordRows.lean) checks by definitional equality that all six target lists come from the respective single fixed words. It also checks the input domain, closure under positive production and each complete output column against the named mask cut.

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u word.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u word.log -
```

The [runner](../../six/native/replay.py) checks all twelve judgments, rejects each individual reversal at its changed index, and compares the saved evidence. Raw `certify` exits 2 on the missing `StandardComplexity` module. Removing just that unused import lets Lean check the [certificate](Word.cert.lean) and bridge. Their 23 and 4 axiom reports have standard dependencies or none.
