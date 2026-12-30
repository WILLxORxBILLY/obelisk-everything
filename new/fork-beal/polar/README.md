# One attained record distinguishes one shared change from two

[Balanced.obl](Balanced.obl) gives a two-bit panel on eight inputs. Every record occurs 64 times and every record indicator has degree three. A panel costing one change can have exactly those same statistics. Yet the **sixth-order joint parities at record 11 alone** exclude every one-change panel for this example.

These are new finite checks. They use the [Obelisk bit and shared cost dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L48-L94), [the checked Build recursion](../ALGORITHM.md) and [the recovered question about shared intermediates](../FORK-READING.md).

## The test

Start with raw bits $x_i$, numbering from zero. The targets $Y_i=1+x_i$ are free. Work over the binary field and put $f=[Q=r]$ for a single two-bit record. For $i\ne j$, define

$$
P_{ij}=\sum_x f(x)\prod_{k\notin\{i,j\}}Y_k(x)
      =f(0)+f(e_i)+f(e_j)+f(e_i+e_j).
$$

Set $P_{ii}=0$. Only four assignments survive each product. The verifier compares the two calculations separately at every level on the full cube.

For a width-two panel with at most one paid change, both output bits are affine in the inputs and the one product $AB$. An invertible linear transformation of the two readings and the selected record collects this product in the first reading. Add constants so the chosen record becomes 11. Its indicator now has the form $(AB+D)E$ with all four letters affine. If no output uses the gate, set $A=B=0$.

Write $a,b,d,e$ for the four constant terms and $x,y,z,t$ for their four linear coefficient vectors. Here juxtaposition between coefficient vectors denotes entrywise product. Put $u\wedge v=uv^T+vu^T$. Expanding the four corners gives

$$
P=x\wedge[y(t+e)] + y\wedge(xt) + t\wedge(xy+z+ay+bx).
$$

[Match.oneGate](Match.lean) proves this entrywise for all constants and both column increments. Each wedge has image contained in the span of its two vectors, so **rank is at most six**. Independently, Python takes all 16 possible four-bit column types once each, for each of the 16 choices of constants. Every resulting $16\times16$ matrix has rank six. Repeating or deleting row/column types cannot raise this rank. No assumption about disjoint operands enters the argument.

## Sharp examples

Write $l_0,\ldots,l_{t-1}$ for linear forms on $n$ raw bits. A list of $n$ integers gives their coefficient columns in little-endian order, with bit zero corresponding to $l_0$.

* Take every nonzero $t$-bit column except the all-ones word, in consecutive complementary pairs. Expose $(l_0\cdots l_{t-2},l_{t-1})$ for $s=t-2$ changes. At record 11, zero and all singletons miss. A pair hits exactly when its columns are complements. The matrix exchanges partners, so its rank is $n=2^{s+2}-2$. [verify.py](verify.py) exhausts $t=2,3,4$ on 4, 64 and 16,384 inputs. [Six.obl](Six.obl) checks the middle case on all 64 inputs.
* [Eight.obl](Eight.obl) retains only the unit words and their complements at $t=4$, giving columns $1,14,2,13,4,11,8,7$. Rank eight already rules out one change for these sixth-order parities. This particular indicator has degree four, which also detects the extra cost if the entire indicator is known.
* [Split.obl](Split.obl) attains exactly the same matching with a **cubic** indicator. Put
  $q=(x_0+x_3)(x_1+x_2)+(x_4+x_7)(x_5+x_6)$ and $E=x_1+x_3+x_5+x_7$. Expose $(q,E)$. At 11 the four matched pairs are the only hits of weight at most two. There are 48 hits on the whole cube.
* [Balanced.obl](Balanced.obl) exposes $(q+x_0+x_2,E)$. Every record now has mass 64, degree three and rank eight. For comparison, form $A,B,D,E$ from columns $1,10,2,9,3,8,4,4$ and expose $(AB+D,E)$. Each record has mass 64 and degree three, with rank six. These two panels cost exactly two and one changes respectively. The second needs at least one because two affine readings give indicators of degree at most two. The eight-input comparison is minimal in dimension for rank greater than six because an alternating matrix has even rank.

At record 11 the balanced example and its one-change comparison both vanish at zero and every singleton. All moments of orders seven and eight therefore agree. The one-change comparison hits $e_0+e_1$ and misses $e_0+e_2$. A permutation of the inputs can move either value to any prescribed off-diagonal entry, preserving mass, degree and all those order-seven and order-eight moments. It is the demand for the sixth-order entries **simultaneously** that excludes the cheaper panel.

The cost statements concern producing the **two readings**. The extra `hit` change in each program tests record membership externally. Nothing requires forming these joint target products as additional outputs. This test yields no lower bound for arbitrary widths or uniform complexity classes.

## Evidence and limits

The [64-case truth-mask limit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L644-L650) leaves room for every required corner. The three eight-input programs use exactly 37 rows of weight at most two. Each checks the free linear forms, each AND separately, and both implications between the 11 mask and the specified rows. Python checks the native columns against the formulas and independently scans all 256 assignments for complete record sizes, indicator degrees by subset inversion and ranks by binary row reduction. The 14-input example and the one-change comparison use Python only.

[Match.lean](Match.lean) checks that the three exported 11 targets coincide with the formulas on the 37 labels and that these labels contain all the corners. It checks the two matching matrices and their row dot products, plus an explicit inverse transpose for the balanced example. The passage from those identities to ranks and the gate normalization argument above are on paper. For the general upper bound see [Polar.lean](../Polar.lean). The finite program tests address the witnesses separately.

The [replay log](verify.log) records the 37 native judgments and 37 single reversals, generated exports and Lean checks. As in the [native replay](../native/README.md), raw `certify` exits 2 for the missing `StandardComplexity` module. The checked exports omit precisely that unused import. [Match dependency log](Match.lean.log). The tested Rust binary had SHA-256 `b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606`.

## Reproduce

From this directory use Python 3.12. The first command checks the full cubes and regenerated source bytes. The second also runs the native tools and Lean 4.36.0 with the same [dictionary build](../native/README.md#reproduction-and-limits). The recorded run reused the compiled dictionary via `--kernel`. Omitting that flag rebuilds it from the [manifest](../native/modules.txt) and adds one build-status line.

```bash
set -eo pipefail
python3 -IB verify.py
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/compiled/dictionary | diff -u verify.log -
```

### Additional certificate check

The [second replay](../standard/README.md#unedited-native-certificates) supplies the independent reconstruction of the missing dependency. All seven unedited exports passed `certify` in that environment. The [first replay](../native/replay.log) preserves the original missing-import diagnostic.
