# Which part of a shared port can disappear?

[Obelisk program](Glue.obl) · [Native output](Glue.json) · [Exact fixtures](fixtures.json) · [Handwritten Lean](Rectangles.lean) · [Reproduction](verify.py) · [Log](verify.log)

## 1. What the Boolean theorem forces

Use a fixed future test and a fixed external record. Let $H$ be any type of shared boundary valuations. For $h\in H$, write $A_h,B_h\subseteq\{0,1\}$ for the sets of attainable local answers. We assume only that **after fixing the entire shared valuation** private completions combine independently, so the attainable joint relation is
$$J=\bigcup_{h\in H} A_h\times B_h.$$
An active $h$ has both sets nonempty. Any additional compatibility constraint between private completions must be accounted for before applying this statement.

**Criterion.** $x\oplus y$ is forced to $d$ on $J$ exactly when some $h$ is active and every active rectangle is a singleton $(x,x\oplus d)$. To prove necessity, fix a right answer at the active valuation. A second left value would flip the XOR. Do the same with left and right exchanged. Sufficiency follows by taking the union. The existential clause excludes empty support. This proof chooses no global map of port witnesses. See `singleton` and `criterion` in [Rectangles.lean](Rectangles.lean).

**The extent of forgetting.** Suppose additionally the projections of $J$ each attain both bits. The predicate $1\in A_h$ cuts the active valuations into two nonempty classes. On every joint attainment it is equivalent both to $x=1$ and to $y=\neg d$. This is `necessary_split`. It is a mathematical distinction about the port, with no assumption that its support can be efficiently recognized. In this setting the two local answers cannot erase **all** information about the boundary. They can still fail to determine either original coordinate. Whether an expression stores its answer, privately sees the boundary, or knows $d$ is outside this relational conclusion.

For a single Boolean port, two different left answers require two different active valuations. The two rows must therefore be $x=h\oplus b$ and $y=(h\oplus b)\oplus d$ for some fixed bit $b$. The converse holds. This is `binary`. For a two-bit shared port $(h,k)$ take
$$x=h\oplus k\oplus p,\qquad y=h\oplus k\oplus q.$$
At fixed offsets $p,q$ both projections are full and the XOR is $p\oplus q$. The simultaneous complement $(\neg h,\neg k)$ keeps the complete record $(x,y,p,q)$ while changing both port bits. Exactly the parity of $h,k$ survives at fixed offsets. See `twins`, `no_first`, `no_second` and `shared_bit`. This is the smallest Boolean **coordinate count** with full projections and a forced XOR in which both source coordinates are individually unrecoverable. Increasing port arity and discarding history are separate operations.

## 2. Native incidence controls

[Glue.obl](Glue.obl) enumerates all 16 cases in lexicographic order $h,k,p,q$. Its first experiment uses the two one-bit boundary ends separately. The local equations are $x\oplus h=p$ and $y\oplus k=q$. A wire identifies $h=k$. The crossed control instead applies a fixed complement to one end. The separate control omits the link. The program computes these selectors with `other` (XOR) and `change` (product). It queries `force` at selector value 1. The two-bit shared port in section 1 is a **second experiment** on the same 16 raw rows, with no equation between $h$ and $k$.

| Link | Admissible port pairs per offset | $x$ | $y$ | $x\oplus y$ |
|---|---|---|---|---|
| Same | 00, 11 | Free | Free | $p\oplus q$ |
| Crossed | 01, 10 | Free | Free | $1\oplus p\oplus q$ |
| Separate | 00, 01, 10, 11 | Free | Free | Free |

At $p=q=0$, erasing each boundary before gluing gives the full square. Identifying first and then hiding gives just 00 and 11. Pin $x=0,y=1$. The left pin admits raw row indices 0 and 4, the right admits 4 and 12. Their intersection is row 4, which the equality link excludes. The crossed link accepts it. Thus both local pins can have witnesses while the joined record is infeasible. Every universal implication about answers on that empty record holds vacuously. Native `force` reports `infeasible` there. It does not report either forced bit.

The unrestricted `covers` tests compare whole record maps across all 16 inputs. For instance $x,y$ suffice for the joint XOR, either alone can fail, and $x,p$ suffice for $h$ in the one-bit experiment. At a fixed offset, claiming the one-bit input is irrecoverable from its local answer would be wrong. The two-bit experiment demonstrates genuine coordinate loss even with both offsets available. Each local parity and the joint XOR use zero paid products from the stated banks. The selector for $p=q=0$ from $p,q$ takes one, as witnessed by the positive and negative `build` tests. These are costs of explicit wires once supplied with their operands. No actor is assumed to receive the other actor's answer.

The [archived algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/algorithm-20261223/ALGORITHM.md#L104-L117) already records the equal versus opposite support control. The [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L417-L460) distinguishes the two forced values, free and infeasible. The [language derivation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/obl-20261223/DERIVATION.md) cautions against identifying a set of charges with a running expression. Here the port values are Boolean variables in a supplied finite case model. We make no claim about automatic interaction or which continuation runs.

## 3. Independent exhaustive check

In [fixtures.json](fixtures.json), `rows` and `slices` describe the first experiment, `pins` supplies raw row indices and `doubled` describes the second experiment with paired twin indices. In `relations` the integer mask $A$ has bit $2h+x$ set exactly for the allowed port and left answer. $B$ uses $2h+y$. The visible mask has bit $2x+y$. Its `boundary` entry for each visible pair lists all shared port witnesses.

The [Python checker](verify.py) independently enumerates the $16^2$ possible pairs of one-bit relations. Hiding the port early gives the product of local projections. It is exact for 162 pairs and strictly enlarges support for 94. There are 18 pairs with both sides feasible but empty joint support. In 36 cases, the XOR goes from free in the product to forced in the join. Only four of those keep **both joint marginals** free. These are precisely the four choices of masks $A,B\in\{6,9\}$, as `binary` predicts. The checker also uses a right singleton at each port with right answer zero, which reads off the left row at that port. These are supplied test contexts. The enumeration does not assert that a running expression may perform arbitrary point tests.

## 4. Replay

Use Python 3.12, Lean 4.36.0, the [pinned CLI and dictionary](../../../native/README.md#reproduction-and-limits) and the [replacement import](../../../standard/README.md#unedited-native-certificates) on the enclosing Lean path. From this directory run

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

All 78 native judgments passed, comprising 54 Force, 16 coverage and 8 build judgments. Each isolated reversal returned exit 2 only at its changed index. Following the [previous protocol](../../exclusion/native/verify.py), the isolated dictionary run confirms the missing `StandardComplexity` diagnostic and checks the [certificate omitting that unused import](Glue.cert.lean). With the independent replacement the [unedited export](Glue.raw.lean) passes. The [78 exported reports](Glue.lean.log) and [eight handwritten reports](Rectangles.lean.log) have only standard Lean dependencies or none. The generated theorems check finite verdicts. The handwritten proof covers arbitrary port types with Boolean answers. Python connects the finite columns to the relational interpretation and checks all 256 relation pairs.
