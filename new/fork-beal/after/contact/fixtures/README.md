# Report 20 · Reusing the two resident banks

[Bridge.obl](Bridge.obl) and [the exact tables](data.json) use the rank-six and rank-eight resident fixtures and their actual PairFold writer. The two rank blocks share a file only. No expression tests their mutual entries. The proof of silent contact takes place **inside each block**. No signed reference, permission to copy physical residents, movement clock or probability law enters this test.

## 1. Sources and installation

* Origin [59](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/REPORT-59.md), [61](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/REPORT-61.md) and [the executable selector](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/next). The replay extracts both incidence forms from the installed E blocks of Actual6.obl and Actual8.obl, verifies **every** original matrix entry against the expanded roster and executes the unmodified files first.
* [PairFold at 560c721](https://github.com/WILLxORxBILLY/obelisk-everything/tree/560c721dd4dfafa05f01aecf28b5fd124dedafd0/new/paper-frontier) supplies 07-walk/six.json, pairfold.py, 08/orders.py, 10/core.py, 12/source.json and the Plant, Source and Joint contracts. The exact declared bank vectors, votes, schedules, positions, trades and initial preparations are checked or independently reconstructed here. See data.json for full revision, path and SHA-256 of each input.
* This is new code following the [joint battery](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md). A supplied rank, roster, initialization and genuine resident service are assumptions. Public answers do not establish any of these.

Write + for other. On a permitted vector pair let D(v,x) = turn(v,x)+x = B(v,x)v. Define L(x) = Σ D(v,x) over the *same* roster F. The E roster consists of the binary basis. U replaces its first four positions by 14,13,11,7. This change of columns is orthogonal for the binary coordinate dot product since the changed block is I+11ᵀ of size four. Hence L is the same map for both and has the extracted Gram matrix. Indexing is used to check profiles externally. The service sums themselves do not select or decode coordinates.

Install left x=7. The named initial contact at position 5 produces y=39 on both banks. At rank eight retain t by a second actual program call on auxiliary 3 at the same position, yielding 35. At rank six use t=L³(x+y)=10 at the initial pair. At successive pairs use the fixed retained t at eight, recomputing L³ on the current difference at six. In both cases write a=x+y. Let u=t+D(x,D(a,t)) at eight and u=t at six. The contribution at v is D(D(D(v,x),y),u). This is the original selector with the same resident across the nested calls. Add the sum of contributions to y. Exactly one contributes in every tested step.

| Rank | Five successive vertices | First departing actor b | S=L(x) | Z=L(third vertex) | E / U comparison B(S,C) |
|---|---|---:|---:|---:|---|
| 6 | 7,39,55,23,7 | 16 | 59 | 56 | 1 / 0 |
| 8 | 7,39,103,71,7 | 64 | 118 | 112 | 1 / 0 |

The next vertex is again 39. Here C=Σ D(D(v,x),y). Its E/U labels are 58/48 and 100/109 respectively. S and Z are sums of already evaluated lane results. Retaining those sums is an explicit extra memory assumption. It costs n−1 binary additions to form each sum from its n inputs. A protocol exposing only the final voted bit does not entitle its receiver to either vector.

## 2. Sharp number of additional independent retained profiles

Set z=y+b, h=x+z=a+b. For the actual three vertices B(x,y)=B(y,z)=1, B(x,z)=0. Thus h is the radical of their three-space. The same retained t that enabled the selector satisfies B(t,h)=1. Project t off the pair (x,y) by

    R(v;p,q) = v + D(p,D(q,v)) + D(q,D(p,v))
    r = R(t;x,y).

For B(p,q)=1 this removes the two hyperbolic components. Now W=span(x,y,r,h) is a nondegenerate four-space with two orthogonal positive pairs. The silent choice (r,h) and the all-one choice (r+a,b) have the **same** second actor r+h. They are independent of the first pair. Their second actor differs from the cycle actor b. The actual adjacent parents (x,y,y,z) instead share y, so a four-independent-mark proof cannot be applied to them.

| Rank | Silent | All-one | r+h | k | dual |
|---|---|---|---:|---:|---:|
| 6 | 7,39,10,48 | 7,39,42,16 | 58 | 44 | 4 |
| 8 | 7,39,36,96 | 7,39,4,64 | 68 | 54 | 97 |

**Theorem.** With first parents x,y fixed, W alone realizes exactly ten of the sixteen cross matrices on independent positive pairs. A single additional vector outside W realizes all sixteen as distinct ambient labels. Two additional vectors with nonorthogonal projections are necessary and sufficient to do so with a nondegenerate retained span.

**Proof.** For row-major cross matrix M, let P₁,P₂ denote the projections of the second parents onto span(x,y). Each is the bottom entry of its column times x plus the top entry times y. Then B(P₁,P₂)=det M over F₂. The remaining two components in the orthogonal complement must be independent and pair to 1+det M. In W that complement is a symplectic plane. Any two independent vectors there pair to one. This proves necessity of det M=0 and sufficiency by taking r,h. There are ten such matrices.

Project the additional S outside W off both pairs to get k=R(R(S;x,y);r,h). It is nonzero and perpendicular to W. For the other six matrices take r,k as complement components. Now the five-space has radical k. Equalities of signs tested only against that five-space can therefore lose a distinction. To expose it requires another independent vector pairing to one with k. One suffices, as its analogous projection supplies a hyperbolic dual. This is minimal because every alternating form in dimension five is degenerate. The lower bounds concern retained spans, with no additional named ports or outputs beyond the stated span. Each other or turn remains in the operand span, even with branching on comparisons. ∎

**Implementation.** S is already an operand of the first vote. Take J=S+Z=L(h), using the third selector step. Project J off W as above. At both ranks B(k,J)=1. This uses **zero new resident calls** beyond retained selector and vote outputs. It still uses local terms. Each projection off a pair uses four turns, with D formed by one turn and one addition. The six named profiles are g8eChartP, Q, R, H, K, Dual with the common prefix g8eChart repeated. The other three prefixes are g8uChart, g6eChart and g6uChart. Native operations on these profiles do not create a physical port.

**Holding the actual actor b.** The second pair must now be c,c+b. Each row of M has opposite entries because B(x,b)=B(y,b)=1. Within W write c=P+αr+βh. Independence modulo the first plane forces α=1. Then B(c,b)=1 forces B(P,a)=0, so the two rows coincide. Take c=r and the reverse for both cases. In the five-space c=y+k gives the other two patterns with reversal. It reproduces the adjacent cross matrix without the shared parent. Native code checks all four, including the pair 17,81 at rank eight and 11,27 at six. The values in data.json under patterns.reused and reusedFixed are the actual compiled labels. Entries under local and ambient are independent enumeration witnesses only.

## 3. Where retained ancestry stops

A different demand is to generate the **entire** ambient vector space. Keep W and all four sums L(xᵢ) at the successive cycle vertices. The ranks are six and seven respectively. At eight the seven-space is exactly the hyperplane of labels with bit 3 zero (least significant bit indexed 0), with radical 134. Every individual E contribution D(v,xᵢ) lies there, because B(8,xᵢ)=0 on the entire cycle. Retaining even those individual outputs and the subsequent C contributions cannot exit the hyperplane by internal terms. At U, the vote operand C=109 already exits. Thus a uniform E/U claim from the earlier receipts alone fails at E. One additional permitted whole-roster call L(r)=219 suffices at eight and is worst-case necessary **if the only extra access is by such calls**. At six none is required. This extension is an independently computed span test in replay.py. Bridge.obl stops at the six-dimensional chart. A new raw port would change the access model.

## 4. PairFold, refusal and bills

Four deterministic rows represent EE, EU, UE, UU. Only the computed E/U comparisons enter the two writer controls, complemented so U is one. For each trade (i,j,s), enable one unit at (5−i,5−j) precisely when s=2·bit−1. The trades supply two and four units. Integer path counts use four attempted moves at each tick, holding at a blocked boundary and sorting the moved endpoints. The compiler propagates each unit cell independently and sums the enabled counts with actual native binary adders. Superposition is exact because both the move-count operator and cumulative right-endpoint tap are linear over the integers. Partial counts never exceed 6·4ᵗ, so the chosen bit widths suffice. A separate replay propagates whole preparations directly and checks every output bit, all ten paired positive controls and all named profile answers.

The ten installed taps and the additional (2,2) tap use zero-based inclusive cut indices. At (2,2) the counts are 3,3,4,4 over 96 paths. At (3,2) they are 21,18,21,18 over 384 paths. In each case bit 2 suffices, complemented for the second bank. Each tap leaves the opposite bank free. These are exact fractions of paths. A law for drawing observations, drift, adversarial cost, or a physical commissioning experiment would be separate premises.

The generated battery uses 766 turn occurrences, 1,365 other, 717 compare and 14 change. Those are source counts across every test and roster, including arithmetic and controls. The checker charges at most one expanded paid change per binding and zero for either decoded bit. These totals are not a claim of optimal acquisition. On these four rows every count bit is a constant or a literal of the appropriate bank, so its specialized post-vote minimum change count is zero. This does not remove the service bill.

Rows for the acquisition countercontrol are declared histories. They compare a selected E turn, skip and matching U substitution. Immediately after action, the comparison with x distinguishes action from skip but cannot identify the issuer. On reversing the turn the entire profile coincides across all three. The original and issued columns are supplied truth labels used solely as external checks. No operation recovers the missing history. A signed or physical attachment claim requires separate evidence.

## 5. Replay

With REPO pointing to a Git repository containing both pins and BIN to the native executable, run in this directory with shell pipe failure propagation enabled.

```bash
set -o pipefail
python3 -IB replay.py "$REPO" "$BIN" | diff -u replay.log -
```

Default mode regenerates in memory and checks byte identity. An explicit trailing --write regenerates the local Bridge.obl and data.json. The replay checks all 110 new judgments and 8 original judgments, inserts the opposite mode immediately after each, requires exit 2, and verifies that exactly the 118 opposite judgments fail without changing any bound values.
