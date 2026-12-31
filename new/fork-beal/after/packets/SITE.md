# Which selected gates actually fired?

[Report 14](REPORT.md) · [Uniform decoder](site.py) · [Exact data](site.json) · [Log](site.log) · [Lean](Site.lean) · [Dependencies](Site.log) · [Native schedule](native/Lane.obl) · [Native judgments](native/Receipt.obl)

## S1. What the compiler is allowed to see

The witness question has three different subjects.

1. A proposal $x$ is a string issued by the search.
2. An independently checked $F(x)=1$ proves membership. Exclusive nonblank colour, **if promised**, makes the colour unique. Two different seeds can still pass.
3. A particular protected slot changed on a particular invocation. The record must separate this fact in **every** allowed history compatible with acceptance. A recomputed valid execution proves feasibility.

Take as observation the whole accessible record, including available source, initialization, choices, operands, replies, side information and receipts. On finite histories a total Boolean decoder for a fact exists exactly if the fact is constant on each observation fibre. Necessity follows by composition. Sufficiency follows by assigning the common value on each attained fibre and zero on unattained values. This gives no polynomial decoder. For a one-sided positive verdict the exact condition is containment of every accepted fibre in the event. Empty fibres furnish no positive evidence. See [Observer 36 §§1,5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af835edcd5d77c8f40b5e3aa55c6f3404bbc94cd/new/observer-composition/REPORT-36.md), [Origin 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d07df444ced0ffaed3a8c97741df224624d0d4d/new/relational-origin/REPORT-38.md) and [39 §§2–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d07df444ced0ffaed3a8c97741df224624d0d4d/new/relational-origin/REPORT-39.md). Compulsory recurrence on a continuing finite tree under the local cycle hypothesis still permits recurrence on wrong operands.

If actual installed code and input are bound and deterministic execution to completion is guaranteed, one may simulate that schedule, paying its clock. If an unobserved deviation remains admissible, a simulation of the intended code cannot exclude it. In particular the bypass examples below compare **specified cuts**. They have different full source texts. A reliable identification of the actual text and a trusted execution guarantee can distinguish them.

The fixed $D_m$ hypothesis of the [report](REPORT.md) does not change this criterion. Equal observations give equal adaptive computations for the same machine and any fixed common lawful response rule, by induction on calls. No guarantee attaches to the contents of a failed query. A rule informed about hidden events would enlarge the interface. A correct capacity walk can find a different valid seed without learning which seed was previously used.

## S2. A fixed positive-turn program and its controls

Use adjacent binary alternating pairing $B$, $T_a x=x+B(a,x)a$, $e=64$, $f=128$. At site $i$ among 1 through 63 the installed profile is $t_i=i+b_i e$. Take $y_i$ the first low axis pairing to one with $i$. The protected opportunity has a drive $g=s y_i$, $s\in\{0,1\}$. With $z=T_g t_i$, $z'=T_g z=t_i$,

$$
 B(z,z')=s,\qquad T_{z'}g+g=s t_i.
$$

The success receipt $i+64b_i+128c$ binds the selected site, private bit and **actual** lane $c$. Idle has code 0. There are 253 distinct outcomes requiring eight bits for a standalone lossless record. This calculation imports [Blueprint 13 §§2,4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference/REPORT-13.md)'s assumptions of exclusive opportunity, separate trusted ingress, fresh position, protected actual versions and exactly-once execution. It does not identify every earlier choice.

| Packet | Positive turns from 10 | Next two actors | Site | Receipt at bit 1 and lane 0 |
|---|---|---|---|---|
| 11089 | $10\to11\to15$ | $1,20$ | 26 | 90 |
| 11090 | $10\to14\to15$ | $1,20$ | 26 | 90 |

An extra protected middle bit separates this pair. [Entropy 29 §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eb7f28180f018e5e8b059053a69194e41912d9c4/new/entropy-geometric-frontier-20261228/receipt/Peers.md) also explains why disclosing an actual choice can reveal an earlier hidden reading.

**New fixed schedule.** [Lane.obl](native/Lane.obl) uses $y=1,t=79$ (site 15), $u=e,v=f$. Inputs $a,b,c,d$ are four incidence rails, each installed as $0$ or $u$. For $w\perp u$ write

$$M(su,w)=T_{w+v}(su)+su+T_{u+v}(su)=sw.$$

Request $a$ arms the pilot by $M$. Enable $b$ masks it by a second $M$. Turn the live target by the drive, then restore it. The actual tap $T_z z'+T_{z+u}z'=B(z,z')u$ emits $ab\,u$. Echo using the requested pilot and the restored site, giving $a t$ even on disabled contact. Repeat from the restored output with $c,d$. The body is identical on all 16 installations and uses 18 turns, 19 profile additions and two nine-entry comparison reads. [Exact runs](native/lanes.json) check successive active slots, restored slots, taps, parity and echoes. We count **effective changes of the two forward slots**. Both restoration turns also execute. No runtime conditional branch or list of winning assignments supplies the two changes.

[Receipt.obl](native/Receipt.obl) separately materializes the finite case table for the two opportunities. [The checker](native/verify.py) compares the native results on all four input bits with this table. Holding both requests high and changing the two enable bits gives

| Enables | Active taps | Echo bits | Restored private bits | XOR | Any |
|---|---|---|---|---|---|
| 00 | 00 | 11 | 11 | 0 | 0 |
| 01 | 01 | 11 | 11 | 1 | 1 |
| 10 | 10 | 11 | 11 | 1 | 1 |
| 11 | 11 | 11 | 11 | 0 | 1 |

Giving the enables away changes the problem. At the echo and terminal cut, occurrence stays free. At the XOR-zero cut it still stays free. From both taps, OR costs exactly one product in the declared binary build bank, since $p\lor q=p+q+pq$ and all four words occur. At most one hit would make XOR sufficient. This is the same obstruction as the idle, $A,C,AC$ alternatives at 121 in Origin 39 §3.

**Independent peer replay.** [Six unmodified sources](native/peer.py) are read by exact revision and SHA-256. [Raw output digests and observations](native/peer.json) show that Blueprint's [consumer](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference/CONSUMER.md) Sample1 and Bypass differ among reported values only in the active profile and one trace probe. Both reply one. NoReturn preserves the active change but replies zero. At site 26 Live and Substitute agree on the first four presented **profiles** while the latter uses a shadow and has no actual change. The slot read distinguishes them. Suppress gives the negative control. Neither the native scripts nor their certificates physically bind a device to the declared installation.

## S3. Sharp address degree for sparse acquisition

Consider a sequence of opportunities with protected fire bits and $d$-bit labels. Retain XOR over fired labels of each chosen Boolean polynomial in that label, including the constant 1. Let $S$ be the set of labels occurring oddly. Every such statistic is a function of $S$, even with adaptively chosen polynomials. Two occurrences of a label contribute zero to **every** degree. To ask about individual events, bind a distinct tick and subslot or equivalent identity to each eligible occurrence before accumulation. Pay for the address extension, freshness and update. No order is recovered beyond what the label records.

**Theorem.** Suppose $d\ge1$ and $|S|\le t$, $1\le t\le 2^d$. On the full address cube the exact minimum degree for universal recovery in this additive observation model is

$$r_*=\min(d,\lceil\log_2(t+1)\rceil).$$

Moreover there is a deterministic, nonadaptive, polynomial-size list of that degree, constructible and decodable in time polynomial in $d,t$. The bound is on address degree. Generating a fire bit is a separate charge. Special address promises can lower the required degree.

**Why sharp.** Two sets $A,B$ agreeing through degree $r$ have symmetric difference with vanishing low moments. If that difference is nonempty, some moment is odd, since a word indicator is a product of literals. Pick a least-degree odd moment on coordinates $J$. Every word on $J$ has odd population in the difference by expanding its indicator. Thus $|A|+|B|\ge 2^{|J|}\ge 2^{r+1}$. This is precisely the projected full-cube mechanism of December 21, as reconstructed in [Passage.wordCube](../../Cube.lean) and [the Fano projection](../../Fano.lean), now for the disagreement of two possible actual records. [SiteReceipt.sparsePair](Site.lean) checks the inequality implication over arbitrary finite coordinate types. At degree $d$ the full word indicators suffice directly.

Conversely if $r<d$ and $t\ge 2^r$, split the $(r+1)$-cube into two parallel halves, padding other coordinates by zero. Each half has $2^r$ labels. Every monomial of degree at most $r$ has even total on the cube, so the two halves give identical answers to every such polynomial. Induct over adaptive calls. The missing top product separates. For $r=1$ the indicators of $\{00,01\}$ and $\{10,11\}$ both give parity 0 and the same two first moments. Their joint moments are 0 and 1. [Data](site.json) include sharp examples through $r=5$.

## S4. Uniform acquisition and decoding at the sharp degree

Listing all degree-$r$ monomials in $d$ variables can be too large when $t$ grows. Here is an explicit compression. Set $r=r_*$. Take the smallest $w\in[r,d]$ with

$$q=2^w>\binom t2\lfloor(d-1)/w\rfloor=:K.$$

It exists at $w=d$ and $q=O(t^2d+t+1)$. If $w=d$ use the identity alone. Otherwise evaluate each label, as the coefficient blocks of a polynomial in $\mathbb F_q[Z]$ of block size $w$ (least significant block first), at each of the $q$ field elements. Each map $L_u$ is binary linear and precomputable on the basis. Enumerating monic polynomials and testing all smaller possible factors through degree $\lfloor w/2\rfloor$ to build the field is polynomial in $q$. Every pair collides at most $\lfloor(d-1)/w\rfloor$ times by the root bound. Some map is injective on $S$.

For each map retain all moments through $r$ of its $w$ output bits. Also retain all products of one original coordinate and a projected monomial through $r-1$, omitted for the identity case. Thus the same panel gives the low moments after appending **any one** original coordinate. Projected labels that merge contribute by parity. Their odd support still has size at most $t$.

**Small-cube decoding.** For dimension $h=w$ or $w+1$ recover the sparse table $f$ from its moments. Index points and monomials by subsets. The moment at $J$ is $\sum_{X\supseteq J} f(X)$ over binary arithmetic. This transform is self-inverse since the intermediate interval has size $2^{|X\setminus J|}$. Fill missing moments by zero and invert to get $a$. The discrepancy $a+f$ has degree at most $h-r-1$ since each omitted moment at $J$ contributes the function $[X\subseteq J]=\prod_{i\notin J}(1+x_i)$. If none were omitted, stop.

Remove discrepancy coefficients in descending degree. For index set $I$ at current degree $k$, take parity of the current table over each subcube varying exactly $I$. Only the monomial $I$ survives from the residual polynomial, identically on every subcube. At most $t$ subcubes are spoiled by the unknown sparse $f$, out of $2^{h-k}\ge 2^{r+1}>2t$ whenever coefficients need recovery. The strict majority returns the coefficient. XOR its monomial out. Terms of equal degree do not interfere. At the end the table is $f$. This is the classical Reed–Muller majority-logic argument (I. S. Reed, *A class of multiple-error-correcting codes and the decoding scheme*, 1954), specialized here to incomplete moments.

Among projected odd supports choose one with maximum cardinality. Its cardinality is $|S|$ because some projection was injective and any collision strictly reduces it. Decode that projection with each individual address bit appended. Each projected label now has exactly one lift per bit, so assemble all true labels. This also works at $S=\varnothing$.

**Clock and products.** Set $M=\sum_{j=0}^r\binom wj$, $L=\sum_{j=0}^{r-1}\binom wj$. Let $P$ be 1 for the identity case and $q$ otherwise. Set $H=M$ for identity and $H=M+dL$ otherwise. [site.py](site.py) retains exactly $PH$ bits, including redundant copies of constants. For variable labels, start each map with the fire bit. Form each nonempty indexed monomial times fire from its immediate predecessor using one more product, then append raw bits to appropriate predecessors. This schedule issues $P(H-1)$ binary products per opportunity. The linear preprocessing takes at most $Pwd$ XORs per opportunity. Accumulation takes $PH$ XORs. With fixed slot labels the products reduce to compile-time 0/1 routing. These are upper schedules in the shared-product language with free XOR, separate from turn, storage and bit clock. Inspection of $N$ opportunities still costs $N$ passes through this update, including silent positions under a fixed schedule. A bound on odd support alone gives no bound on $N$.

The simple decoder spends $O((P+d)q^2)$ elementary table iterations plus assembly and validation, with polynomial index overhead. Construction enumerates at most $2q$ candidate moduli, at most $2q$ divisors per candidate and $Pd$ basis evaluations of $\lceil d/w\rceil$ field blocks. Multiplication and reduction take $O(w^2)$ bit operations per block by schoolbook methods. Loop counters and wire names take logarithmic widths in the displayed sizes. No exponential-output query is hidden. For $d=72,t=2$, the executed decoder uses $w=5$, 32 maps and 14,336 receipt bits. For $d=12,t=3$ on $0,16,32$, the first projection yields only 0 and a later projection recovers the three labels.

**Corrupt packets.** If at most $e$ entire projection packets can be corrupted *after* true generation, take $q>2(K+e)$ and decode each map with its lifts separately. If $w=d$ is reached first, repeat identity $2e+1$ times. Mark malformed or inconsistent outputs as failures under a fixed clock. All uncorrupted injective maps vote for the exact set, hence a strict majority recovers it in polynomial time in $d,t,e$. The [control](site.py) uses $d=8,t=2$, labels 0 and 72, and replaces each one of eight packets in turn with a rival packet. The difference polynomial $Z+Z^2$ already collides at two points. All eight controls recover the correct labels. This does not correct corruption of the common tap before packet formation.

## S5. Proof boundary and replay

The power here comes from **paid access to selected changes**, with a promise on odd support. These measurements say nothing about the number of completions of an unobserved prefix. An execution with two equal untagged hits is indistinguishable from idle under every additive address statistic. Even exact knowledge of the fired gate set need not identify a law, an unrecorded actor order, a preimage seed or a safer prefix capacity. The result neither needs nor derives $D_m$.

Run `python3 -IB site.py` for the 756 local controls, 1,398 exhaustive small-support checks, larger examples and corruption trials. [Site.log](Site.log) reports the new Lean statements for sparse uniqueness, cancellation and the two-history obstruction. The polynomial compiler, cost proof and robust extension are mathematical proofs with executable examples. Only the designated Lean statements and generated certificates have kernel checks.

Run `python3 -IB native/verify.py "$BIN" --kernel "$KERNEL"` as in [Report 13](../issue/README.md). This checks 14 native decisions, 14 individual reversals and 18 generated dependencies including model validity and profile calculations. [Log](native/verify.log) · [Unedited certificate](native/Receipt.raw.lean) · [Axioms](native/Receipt.lean.log). The 16 additional compiled Lane runs are direct native evaluations. Run `python3 -IB native/peer.py "$BIN"` with the Blueprint 13 commit available locally for the six independent native controls. For a ZIP extraction set `OBELISK_PEER_REPO` to the Git checkout holding that object. [Peer log](native/peer.log). SHA-256 binds literal bytes for reproducibility. It does not establish physical provenance.
