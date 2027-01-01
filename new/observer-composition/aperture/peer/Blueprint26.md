# 26 · Native admission and its linear circuit bound

[Compiler](build.py) · [Emitted Rust](run/generated.rs) · [Local formulas](run/formulas.json) · [Optimized terms](run/optimal.json) · [Native receipts](run/native.json) · [Results](log.txt)

## From the roots

[CommissionE](run/CommissionE.obl) and [CommissionU](run/CommissionU.obl) start from eight occupied root names, their pairings and the two commissioned schedules. The input assumptions are the ordered form and roots in [the prior contract](../../blueprint-derive/contract.json) and the path and socket fields of [the chosen installation](../../blueprint-derive/evidence/installation.json). Neither the outcome bank field nor the calibrated layout list is used. The model asserts positive birth, zero comparison against the held 64 and five positive turns. The silent sum is a profile expression. A host wishing to write that value to a resident needs the earlier explicit authorization.

Each roster evaluates five comparisons with the initial target and the full 5 by 5 comparison matrix. The [export](run/export.json) uses the values returned by the interpreter. U uses its own basis, so the profile coordinates are expanded against its own roots and all answer bits checked. E and U agree on the five grades 36, 96, 67, 99, 100 and the target comparisons 1, 0, 1, 0, 0. Each commissioned test obtains 30 scalar panel entries including redundant symmetric and diagonal readings, plus seven birth, silence and turn checks. Five native turn evaluations occur separately. These are evaluations of the supplied model, with no assumption that static profile terms measure a private or fresh physical event.

## Native derivation and contraction

[Derive](run/Derive.obl) specifies eight isolated local semantic questions of arity at most four. For example the paid question asks for a hit below quota at the correct phase with no pending dead end. The original interpreter returns each Boolean formula. Deleting one indicated input defeats derivation in every case. The compiler reads the emitted formula trees to construct their local truth bits, then recognizes affine forms, single nonzero minterms and affine forms plus a product of affine forms. This is a bounded synthesis step of at most 16 local assignments per target, independent of the history bank.

Each optimized local expression is verified pointwise against the returned term and attains its algebraic-degree lower bound on the complete Boolean domain. In a circuit with arbitrary XOR, constants and $b$ binary AND gates, the multilinear degree is at most $b+1$. For the induction replace the first product of two affine forms by an independent input. The remainder has degree at most $b$ and in its multilinear polynomial that input occurs at most once per monomial. Substituting back raises the degree by at most one. Möbius inversion in the compiler verifies the actual degrees. The claim is local to each template. Specialized shared code can save still more gates.

Only the count trits $c_i$ and issue bit $e$ enter the gate. The retained inputs are two Boolean columns per trit, open $o_i$ and closed $h_i$. The signed-prefix count and its arithmetic belong to a different operation. Write $P$ for the initially positive paid actors and $N$ for the remaining paid actors. On a live profile, balance says $o(P)-o(N)=k\bmod2$ at paid length $k$. Consequently

$$
\lfloor k/2\rfloor=\sum_{i\in P}h_i+\sum_{i\in N}(o_i\oplus h_i).
$$

In the four-actor fixture, before E the right side is in the range 0 through 2. Its second bit detects the cut exactly. Let $u,v,w,z$ be the four summands. That bit equals the carry of $u,v,w$ XOR $z(u\oplus v\oplus w)$. The carry itself is $u\oplus(u\oplus v)(u\oplus w)$. This costs two products before combining with the issue flag. When E has already committed the equality test is ignored.

A trap requires every P closed, every N non-open and some N unused. Entering one requires a closure at an odd paid slot, since the trapped length is even. Only P can close there. Thus the sole dangerous paid step is closing the last open P when every other P is closed and some N is still unfinished. After that closure balance forces every N to be non-open. This is why the gate can test the condition on the source counts, before any projection.

| Circuit on predecoded Boolean inputs | other | change |
|---|---:|---:|
| [Conventional sum and destination traps](run/reference.rs), all five outputs | 66 | 43 |
| [Balanced source gate](run/generated.rs), all five outputs | 28 | 20 |
| Standalone arbitrary count trap | 6 | 5 |

These totals are counts in the emitted Rust expressions with unused nodes removed. The mask is computed jointly. The current scalar entry point evaluates the whole mask for an in-range actor then indexes the corresponding answer. Rust trit comparisons, index validation, testing code and native diagnostic columns are outside this gate measure. The gate assumes an **attained live source** and is unsuitable as a validator for arbitrary raw trits. It rejects a trap even if projection would conceal it.

## Sharp order for all sizes

Fix $n$ paid actors with quota two, complete cross-hit, and one stationary zero-comparison E at an even cut $m$. On predecoded trits and $e$, a circuit reporting *all* $n+1$ permissions has $O(n)$ binary gates. Form the common parity and remove one open bit per actor to compute its guard. The half-length sum above needs $O(n)$ carry and XOR gates by a balanced tree of adders. At level $j$ there are at most $\lceil n/2^j\rceil$ additions of width $O(j)$. Compare the result with $m/2$ and also test that the paid length is even. Use two scans of prefix and suffix conjunctions to compute the all-other-P-closed bit simultaneously for every P. The common N-unfinished bit and every remaining gate have linear total size. This includes checking the boundary and producing the whole menu. It does not imply linear work for reading or learning an arbitrary Gram matrix.

**Linear lower bound.** For every $n\ge5$, every nonempty initial positive set and every even cut $0\le m\le 2n$, at least $n-1$ distinct binary products are necessary even with unbounded free XOR and constants. The lower bound improves to $n$ if $|P|\ge 2$, and to $n+1$ if $|P|\ge4$ and $m>0$. The latter two claims also hold for $n=4$. The interface can include any affine functions of the trit bits and $e$, including the current grade and hit bits. It provides no free higher-order predicate. Each product adds at most one dimension to the output span modulo affine inputs. We exhibit independent permission columns using only attained sources.

Write a pair of identical letters for two paid steps and insert E immediately upon reaching its cut unless explicitly stated otherwise. For each rectangle below, the XOR of its four input vectors is zero. Thus XOR of four answers kills any affine input. The independent resulting output vectors certify the rank. We write $u_i$ for a unit vector at actor $i$.

* With at least three positives, take a positive $i$ and another positive $j$. Use the empty word, $j$, $ii$ and $iij$. For negative $i$ choose different positives $k,j$ and use $kk$, $kkj$, $kiik$ and $kiikj$. These independently toggle closure of $i$ and opening of $j$. All starting paired lengths are even, so the even cut and hence $e$ depend only on the closure toggle. A spare positive prevents any trap. The two unused cases for $i$ have opposite hit bits while both closed cases refuse. All other answers agree across the closure toggle. This gives $u_i$.
* With two positives, use the same negative-actor rectangles. Here the $j$ closure traps in both settings of the toggle because at least one other negative is unused. The output XOR is still $u_i$. Now choose any positive $j$ and let $k$ be the other. Repeat the experiment with all negatives except $i$ already paid in consecutive pairs inside the $k$ pair. Closing $j$ is now permitted exactly when $i$ is closed. This yields $u_i+u_j$, hence also $u_j$.
* With one positive $k$, take any negative $i$ and another negative $j$. Start with $a=k$, except at cuts 2 and 4 where $a$ appends two other distinct negative pairs so all base lengths exceed the cut. Use $a,aj,aii,aiij$. The unused or open $j$ prevents lawful closure of $k$ in every case. The $e$ bit is constant across all four. Only $i$ yields a nonzero difference. This gives $n-1$ independent unit vectors.

For the extra E vector with four or more positives, reserve two positives $j,l$. At $m\ge4$, take a baseline of length $m-4$ formed of completed actors avoiding $j,l$. For positive baseline length include a positive to bracket all chosen negative pairs, then pay remaining chosen positives in pairs. Leave a spare positive unused when $m<2n$. Append nothing, $jj$, $ll$ or $jjll$, holding E unissued. All four are live, while only the last permits E. At $m=2$, use the empty word, $jj$, $llE$, and $llEjj$. Again exactly one permits E and the four input columns XOR to zero. This yields a rank increase beyond all paid coordinates.

Combined with the linear construction the order is tight. The proof concerns a joint output on live sources. It excludes a free menu oracle or nonlinearly encoded additional state. At $m=0$ the marker answer is already affine. An empty initial positive set has no complete history at positive quota.

[Independent tests](lower.py) give affine input rank 10 and augmented rank 15 for the concrete fixture, implying at least five products for the five outputs. The script also checks the rectangles through 12 actors. No global minimum of twenty is asserted.

## Falsification and reproduction

The first end-to-end tests are [CollisionE](run/CollisionE.obl) and [CollisionU](run/CollisionU.obl). Both pre-projection local guards pass for the proposed C after AACBEB and E after CDDC. The native candidate profiles are grade 128 in both cases. All eight pairings coincide and the projected four-bit codes are both 1111. Native paid crossing parity is computed from their letter incidences. The trap vetoes C and the stationary E is admitted. The indistinguishable candidates fail the simultaneous permission question by covers, force and derive.

Only after emission and these controls do [GateE](run/GateE.obl) and [GateU](run/GateU.obl) load [held-out historical rows](../../blueprint-derive/evidence/atlas.json). They replay the current profile using turns from the original target and check the five predicted hit bits against actual native comparisons on that profile. Independent output columns enter only the final error checks. Both rosters give the same 230 admissions out of 1,155 offers. Before and after E at ABCD the raw hit is the same, while the permission differs. The [Rust cross-check](check.rs) compares both implementations with direct grade-pair arithmetic and confirms 18 locally lawful proposals denied solely by the trap. All 80 native judgments are individually reversed with a fresh run, requiring exit 2, exactly one changed status and identical values.

From this folder, with the historical interpreter in OBL and rustc on PATH:

~~~sh
d=$(mktemp -d)
python3 -Bu build.py --out "$d/full" | diff - log.txt
diff -qr "$d/full" run
python3 -Bu build.py --synthesize-only --out "$d/blind"
cmp "$d/blind/generated.rs" run/generated.rs
cmp "$d/blind/export.json" run/export.json
~~~

The blind run omits the historical panel, per-offer answers and Rust regression. The emitted programs and gate formulas still require the original model, declared schedules and semantic predicates. No interpreter changes or new language rules are used.
