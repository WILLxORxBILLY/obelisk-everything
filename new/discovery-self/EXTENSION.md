# Exact price of making products available as comparisons

[Lean obstruction](Extension.lean) · [Constructor](completion.py) · [Exhaustion](completion/exhaust.json) · [Native triangle](completion/Triangle.obl) · [Cancellation](completion/Cancel.obl) · [F8][F8] · [F9][F9] · [F22][F22]

## The obstruction already occurs on one positive pair

For a positive comparison B(a,b)=1, suppose a single p represented change(a,b) at every generated probe x. Then B(p,a)=B(p,b)=0 by self-silence, so B(p,a+b)=0 by bilinearity. The product at a+b is 1. Contradiction. [Lean](Extension.lean) checks this without axioms. Adding hidden dimensions cannot fix this if the probe for a+b must still be the sum of those for a and b and all three values must be respected.

A different and achievable task is to compare correctly on the **original occupied probe set**. A newly generated algebraic argument need not stand for a previously occupied raw probe, even when their old readings coincide.

## Exact joint theorem

Take any finite symmetric zero-diagonal positive comparison matrix. Keep one representative of each distinct nonzero row. Identical rows have identical columns. With no supplied unit the all-zero probe has value zero for every query and can be represented by zero. Write m for the remaining number of probes, D for the restricted matrix and r for its binary rank, unchanged by these deletions. Use only other and change on jointly available raw readings.

* Let k be the minimum number of shared products preparing all constructible readings for free linear readout.
* Let d be the minimum dimension of an alternating binary space containing raw representatives e_i with the original comparisons D_ij and a comparison representative for every constructible query on those probes. The representatives can be chosen per query. We do not require that all old linear relations among the e_i persist.

Then

    k = m − r             d = 2m − r = r + 2k.

Moreover the **same productive products** witnessing the first price supply the missing columns for a minimum-dimensional extension. Only k of the extra 2k dimensions are new query directions. The other k restore distinctions among formal old sums previously identified as silent.

### Derivation with no constant one

Every occupied nonzero row pattern has a singleton indicator. Start with a coordinate that is high there. Multiply by the other matching high coordinates. For each required zero coordinate x replace the current u by u + ux. This only uses other and change and leaves zero probes silent. Thus the final observation space has dimension m.

Each productive shared product adds one dimension. Until the span is full its basis cannot be closed under pairwise products, since bilinearity would make that span an algebra containing all the indicators. Select any independent product, growing the rank by one. This proves k and shows that **every** productive saturated chain has the same length. The earlier [free-readout argument](../force-discovery/README.md) used a supplied unit. Here no global unit or supplied target columns are needed. The decision to support all constructible queries is still an interface requirement.

### Lower bound on the extension

In any solution the m raw representatives must be linearly independent. A dependence would be detected by comparing their sum with the singleton for any included probe. The [parity lemma](Extension.lean) formalizes this witness. Their span E has dimension m and restricted comparison rank r. Evaluation against the m representatives maps the whole ambient space onto the m-dimensional query space, while mapping E onto just r dimensions. Thus at least m−r further directions are necessary. This argument even permits degenerate ambient pairings.

### Matching constructor

Collect the k productive product columns in an m by k matrix P, extending the column space of D to the whole query space. In the formal raw and product basis use

    [ D    P ]
    [ Pᵀ   0 ].

This is alternating. Its kernel equations are Du+Pv=0 and Pᵀu=0. Independence modulo D forces v=0. Then u is orthogonal to all columns of D and P, hence zero. Comparisons against the raw basis give exactly the demanded evaluations. Product-product comparison zero is one convenient convention. The dimension is forced, the added comparisons need not be unique.

If the original identifications of all silent sums must survive, one cannot gain even a single new query direction. The old raw span would still have dimension r, making its dual at most r-dimensional. Thus the construction explicitly splits old equivalences invisible to raw probes. It does not define a multiplication law on the full extension.

### Consequence for the trace question

Use this extension in the [relative display construction](DECODER.md). For any query choose a representative x. The actual final bit after commands x and e_i is the query value on probe i. No separate probe tag is needed. A full generated command alphabet on the minimum extension has a minimal silent relative machine with **2m−r+1 internal bits**. The extra bit is demanded by the positive triangle. This bound is conditional on keeping the pairing, acting on that whole space and using the specified two-observation interface. It is not a lower bound on arbitrary machines looking up a truth table. The mere existence of the representative does not choose or physically issue it.

## Concrete cases

On the three nonzero charge profiles the raw rows are 011, 101 and 110 in probe order. Their XOR vanishes. The first two have product 001, odd on the old three-probe cancellation. A single product raises rank 2 to 3. A fourth ambient coordinate is necessary and sufficient. See [actual matrix](completion/Rank2.json) in low-bit-first format. This example explains why collapsing a raw sum into an earlier profile before allowing new comparisons can lose necessary distinctions.

| Full nonzero probe set | m | Rank after each product depth, including initial | k | d | Relative bits |
|---|---:|---|---:|---:|---:|
| [Rank 2](completion/Rank2.json) | 3 | 2, 3 | 1 | 4 | 5 |
| [Rank 4](completion/Rank4.json) | 15 | 4, 10, 15 | 11 | 26 | 27 |
| [Rank 6](completion/Rank6.json) | 63 | 6, 21, 56, 63 | 57 | 120 | 121 |
| [Rank 8](completion/Rank8.json) | 255 | 8, 36, 162, 255 | 247 | 502 | 503 |

At depth j the span consists of nonempty squarefree monomials of degree at most 2^j on the linear readings. The upper degree bound follows by multiplication, and balanced products attain it. On the full nonzero binary cube these monomials are independent because they vanish at zero and are independent on the entire cube. The exact saturation depth here is ceil(log₂ r). The constructor freezes each layer before testing pairs and skips repeated pairs. This simultaneously attains minimum product count and depth for complete readout. Basis order affects which products, not those prices.

## Discovery bill and replay

The code tests every nonempty simple labeled comparison graph of sizes 2 through 6, 33,861 matrices, including duplicates and zero profiles before contraction. It tests 88,962 basis pairs after contraction across that census. The full rank-eight case additionally tests 13,041 pairs for its 247 retained products. The [source](completion.py) checks rank, alternation and forward product values on the saved examples. Native force, covers, derive and change verify the triangle. Swift checks the one-bit repair on the parity task. The sharp general dimension and count statements above are mathematical proofs.

With [these exports](REUSE.md#native-replay), run from this directory

```bash
lean Extension.lean | diff -u Extension.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B completion.py
diff -r completion "$tmp"
```

Exit 0. CPython 3.12.14, Lean 4.15.0. No sorry. The obstruction has no axiom dependencies. The parity and hidden equality lemmas use propext. The first inside-process measurement was 476 ms including the native checks, graph census and four extended examples.

[F8]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
