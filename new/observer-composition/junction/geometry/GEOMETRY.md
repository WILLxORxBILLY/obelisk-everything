# Counting the live pop states from crossing measurements

[Exact integer and rational checks](check.py) · [All eleven cuts](data.json) · [Independent Lean](Geometry.lean) · [Native join](Cross.obl) · [Physical test generator](probe.py) · [Replay](verify.sh)

## 1 · One ambiguity on the same inputs

Use the [Blueprint 09 experiment](../../collapse/peer/scan/PROOF.md) with nonzero rank-six actors. A word is present if at least one start survives every guarded call. Membership is existential, and each effective word is one possible history. A start is not a second copy of that word. A word need not work for every incoming target. Rank-six comparisons pair adjacent bits.

In the [Origin 23 join](../../collapse/peer/origin/REPORT-23.md) declare four actual ports $p,q,s,r$ whose comparison rows equal those of profiles $10,11,14,15$ respectively. Include the six basis ports so the profile readings separate. This is an explicit port assignment. Take start 10.

| Actor word | Passing target path | First constituent | Outer line | First pop | Address |
|---|---|---|---|---:|---:|
| $(1,4)$ | $10\to11\to15$ | $E_{pq}$ | $E_{pr}$ | 4 | 69,353,063,684,157 |
| $(4,1)$ | $10\to14\to15$ | $E_{ps}$ | $E_{pr}$ | 1 | 3,448,637,544,685,005 |

The two complete partial actions agree on their 16 passing starts and on refusal elsewhere. The actors commute and each hit test is unchanged by the other. In this label-only line model composition requires matching intermediate labels and distinct outer ends. It imposes no hit condition on the pair of outer ends. Indeed $B(10,15)=0$. Both actual joins succeed and their line values coincide. Appending $E_{qr}$ to the first constituent succeeds on exactly one path. The readout $B(2,\text{junction})$ on these two rows is respectively 1 and 0. The first pop supplies the missing distinction. With a known final target the returned actor recovers its predecessor by an actual reverse hit. Returning a word by itself does not disclose which of sixteen successful targets was used.

[Cross.obl](Cross.obl) tests the port joins, mismatches, both forward and inverse target paths and a failed coverage by endpoint probes. [The checker](check.py) also compares the returned line values, separately from execution evidence. None of the generated profiles is passed as a newly created endpoint. Removing the stipulated link between target and actual ports breaks the reduction. Two possible junctions uncorrelated with the actuator word can double the required states at the very same word. Four distinct endpoint labels are minimal for ambiguity of a known single binary join.

## 2 · The observable at every depth

Let $\Omega$ be the effective words of lengths zero through ten. The decoder accepts one pop command, returns the removed nonzero actor and the predecessor, or publicly refuses at the root. Test $Y_k$ by popping up to $k$ times and stopping at the first refusal. Encode that refusal by 0 in the answer alphabet. A word of length exactly $k$ yields $k$ actors without a refusal. A shorter word yields all of its actors in reverse order and a refusal. No call after refusal is needed. $Y_0$ has one cell. $Y_{10}$ identifies every word. These are nested cuts on the very same origins. For $k<10$ the cut prices a bounded question and need not be reusable for an additional pop.

Write $G(h,r)$ for the [Blueprint recurrence](../../collapse/peer/scan/PROOF.md). A rank-$r$ effective prefix has $\lfloor2^r/2\rfloor$ effective inside choices and $64-2^r$ outside choices. Including the option of stopping gives

$$G(0,r)=1,\qquad G(h+1,r)=1+\lfloor2^r/2\rfloor G(h,r)+(64-2^r)G(h,r+1).$$

Omit the last term at full rank. Every suffix is effective and any effective word can itself be presented. Consequently $Y_k$ has exactly $M_k=G(k,0)$ cells. **The occupancy of a cell revealing $k$ actors whose span has rank $r$ is exactly $G(10-k,r)$.** Reversing a word reverses a successful path because a hit remains a hit. Prepending earlier letters to a fixed suffix is thus bijective with extending its reverse. Each cell ending earlier by refusal is a singleton. The rank counts follow by iterating the two multiplicities above without the stopping term. This computes the complete occupancy histogram in [data.json](data.json) without a list of histories. For example $M_1=64$, $M_2=4,033$, $M_3=250,174$ and $M_{10}=70,964,974,101,017,809$.

## 3 · Which geometry counts the cells?

Fix one already available exterior label. Work on the attained histories in that fibre. Denote their number by $M$, and supply strictly positive masses $p_i$ normalized within it. For each complete pop transcript $i$ use the active sign $f_i=1-2\mathbf1_i$. It is the sign of an equality test of the actual pop results, including first refusal for a shorter history. A single schematic test takes a word parameter. Its physical realization from a valid address is priced below.

Take a deterministic disclosure $Z$ of these histories, for example $Y_k$. Write $m_i$ for the mass of the cell containing $i$, $q_i=\Pr(i\mid Z)$ and $V_i=\operatorname{Var}(q_i)$. Then $q_i=p_i/m_i$ on that cell and zero elsewhere. In the [entropy 26 area convention](sources/Area.md) the local swept area divided by $\pi$ is $\Delta_i=4V_i$. Thus

$$
\boxed{\quad |\operatorname{im}Z|
=1+\sum_i \frac{\Delta_i}{4p_i}
=1+\sum_i\frac{V_i}{p_i},\qquad
V_i=p_i(p_i/m_i-p_i).\quad}
$$

Indeed $\sum_{i\in C}p_i/m_i=1$ on each cell. With the unscaled singleton indicators put $C=\operatorname{diag}(p)-pp^\top$ and $C_Z=\operatorname{Cov}(q)$. Then $C\operatorname{diag}(1/p)C_Z=C_Z$ since the columns of $C_Z$ sum to zero. The Moore–Penrose inverse $C^+$ therefore gives $\operatorname{tr}(C^+C_Z)=\operatorname{tr}(\operatorname{diag}(1/p)C_Z)=|\operatorname{im}Z|-1$ by cycling the trace and projecting onto the zero-sum subspace. Scaling both covariance matrices by four preserves the result.

For **any** sign panel and a fixed cut this trace works iff its centered span contains every centered cell indicator. In weighted origin coordinates the trace is the sum of squared lengths of the projections of an orthonormal basis of centered cell functions onto the panel span, as in [the source proof](sources/Area.md). Every length is at most one. For all cuts the span must have dimension $M-1$. Distinct answer vectors alone are insufficient. The 56 address bits can separate the full tree, but their centered covariance rank is at most 56. Already on the four effective words $(), (1), (4), (1,4)$ the two membership bits distinguish all rows while missing the centered joint parity at equal weights. Nonlinear indicators close the gap. For the singleton panel one may omit any one test in the covariance formulation, since the missing indicator is one minus the rest.

If the exterior label is usable throughout decoding the worst-case conditional alphabet is the maximum cell count over its fibres. If it must be retained, count the joint rows. Conditioning on a label unavailable to the implementation forfeits that bound. Dropping a positive-weight assumption can erase a required class. A two-word fibre carrying all mass on just one word has zero measured variation despite the mandatory distinction. A random report can give a fractional trace, since its posteriors no longer have the deterministic form above. The geometric count applies to the specified cut. It gives an executable minimum only when the cut is operationally exact, installed and closed under the actual joint trials.

## 4 · Turning the crossing identity into a counter

The calibration comes from [entropy 26, Appendix I](sources/Transport.md), at the original [peer source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/triangle/Transport.md). Put

$$
\alpha=4/147,\quad d_0=6/7,\quad t_0=d_0^2+\alpha=16/21,\quad
R(u,v)=3((d_0+\alpha u)^2+\alpha(1-v))^2-64\alpha(1-v).
$$

These constants and the positive history law are supplied measurement conventions. The history tree has no built-in inactive flats, clock or 512-cycle. This uses the same calibrated functional on a new active experiment. The measured sign on a flat stays fixed when the **active** polarity changes. Here $u$ is the active mean, and $v$ the active second moment of its conditional prediction. Use $u_i=1-2p_i$ and $v_i=u_i^2+4V_i$. The two polarities have means $\pm u_i$ and the same $v_i$. Averaging them cancels the linear term of the original crossing identity exactly.

**A differential identity.** Let $\delta R_i^\pm=R(\pm u_i,v_i)-R(\pm u_i,u_i^2)$, comparing the refined prediction to the original prior. Factoring a difference of squares gives

$$
\delta R_i^- -\delta R_i^+=96d_0\alpha^2u_iV_i.
$$

Hence, if no mass equals $1/2$,

$$
\boxed{\quad |\operatorname{im}Z|=
1+\sum_i\frac{\delta R_i^--\delta R_i^+}{96d_0\alpha^2u_i p_i} .\quad}
$$

For the uniform full tree the multiplier of the **mean** oriented difference is $M^2/(96d_0\alpha^2(1-2/M))$. Every effective history has odd-denominator mass here. In particular no sign on this unweighted odd set can be balanced. Importing the packet's zero-crossing conclusion without changing the question would fail.

**A single weighted aggregate with no exceptional mass.** Define $X_i=u_i^2$, $K(X)=4\alpha(64-6t_0+6\alpha(1-\alpha)X)$. By expansion

$$
\tfrac12(\delta R_i^-+\delta R_i^+)=K(X_i)V_i+48\alpha^2V_i^2 .
$$

Form $S$ by summing these means divided by $K(X_i)p_i$. Since $0\le V_i\le p_i$, $\sum V_i\le 1$, and $48\alpha^2/K(0)=1/182$,

$$
\boxed{\quad 0\le 1+S-|\operatorname{im}Z|\le 1/182.\quad}
$$

Nearest-integer recovery is exact. This margin refers to the **calibrated sum**. A unit-scale error on the raw average does not meet it. At uniform masses the conversion factor is $M^2/K((1-2/M)^2)$, so the required precision on that average scales as $M^{-2}$. No physical counter with that precision is inferred. [Geometry.lean](Geometry.lean) proves both counting theorems for arbitrary rational masses grouped into nonempty normalized cells, with the crossing polynomials, bounds and sharp failure at the two-word junction. The proofs here also cover real weights.

**Where the two tests separate.** Restrict to the two displayed junction paths with equal weights and the exposed common composite. A single balanced sign for the first pop has $(u,v)=(0,0)$ before refinement and $(0,1)$ after. It sweeps area $\pi$, raises the count from one to two, and takes $R$ from zero to $3888/2401$. Both polarities give the same value. The differential is zero despite full disclosure. The symmetric rule's estimate is exactly $2+1/728$. This is the smallest nontrivial deterministic failure of the differential test.

**What minimizes the unadjusted crossing?** Before disclosure the mean of the two orientations is
$$
B(X)=(12d_0^2\alpha^2+6t_0\alpha^2+\alpha(64-6t_0))X+3\alpha^2(1-\alpha)^2X^2.
$$
It is strictly increasing and convex for $X\ge0$. Since $\operatorname{mean}_i u_i=1-2/M$, Jensen's inequality gives minimum $B((1-2/M)^2)$ over all priors and disclosures, attained exactly when $p$ is uniform and each $V_i=0$. This is conditional uniformity of the word given the record. A deterministic such record is constant. The minimum is strictly positive for $M>2$. This resolves the difference between asking an observable to stay hidden and retaining a record capable of revealing the history.

## 5 · The cost of actually testing an atom

The geometric test indexed by $i$ is an optional observation. Here is one way to realize it *without* taking a destructive pop trace and copying the operands. Under the verified preorder numbering, a valid 56-bit code is transcript $i$ exactly when it agrees at every bit. Supply one initialized answer profile and access to the live code rails, also encoded by profiles 1 and 2. Select the query at program construction. Negate its $z$ zero positions with fixed 3, toggle the answer by the conjunction of the 56 wires and undo the negations. During this observation the code must be private to the script. Read the answer by comparing it with 1. For an unknown accumulator this gives a toggle, and recovering the sign requires the prior accumulator value. A fresh answered rail is a separate resource. To clear it reversibly while the code is still present, run the script backward after the read. Holding the result externally requires an additional destination. Opposite orientations can be computed from the same measured conditional means. To demand an opposite physical bit instead, apply one fixed 3 on the answer.

| Concrete scheme | Occupied rank-four slots | Turns per test | Live actor routes | Fixed actor uses at 3, 5, 8 | Maximum possible values on a temporary recipient |
|---|---:|---:|---:|---|---:|
| Balanced commutator | 56 inputs and one answer | $16{,}384+2z$ | 6,656 | $1{,}664+2z$, 6,656, 1,408 | 10 |
| Clean product chain | 56 inputs, 54 blanks and one answer | $2{,}507+2z$ | 872 | $436+2z$, 763, 436 | at most 4 |

Each fixed use also needs a route and an addressed recipient. These are counts of activations for a prewired schedule, with no equivalence of route cost and gate cost assumed. A selector issued afresh for the first schedule can name the current actor among 59 sources (56 code slots and three names) in six bits. In the product chain any slot can in principle act and 114 source names fit in seven bits. A selected recipient among 57 or 111 slots fits in six or seven bits respectively. These are simple interface upper bounds. The actual script has a fixed name and target at every step, including repeated reads. It can be hardwired, at the cost of the program, routing and sequencing resources. Dynamic query choice among all $M$ tests would need at least 56 bits of program selection if sent independently. The implementation above prices a *chosen fixed query*. It has no such dynamic selector. Raw inputs must already have been installed by the codec. Fixed profiles, terminal comparison access and the right to issue a call remain supplied.

* [The balanced construction](probe.py) uses the [five-vertex turn action](../../REPORT-26.md) to realize any even permutation conditioned on one live input. Split the requested conjunction in half, choose two even permutations with commutator the target, and run the two conditional subwords and their inverses. A failed half kills the commutator on the entire edge set. At the root select $(1\,2)(3\,4)$ on vertices, which flips the two stored rails. The split is by disjoint sets of controls. For each node and each truth value of its conjunction the checker tracks possible incoming edges. For the two children enumerate both truth bits, transporting those sets by the known complete branch effects between subcalls. A subtree visited again can depend on the same assignment. Its previous final permutation depended only on its conjunction truth, so no additional correlation is needed at the next entrance. This computes the [exact peak and uses](probe.json) on the full reversible cube with both answer polarities. It does not assume that the ten reachable edge names are ports. The implementation allocates 228 coordinates plus the fixed actor supply.
* [The chain count](check.py) uses 54 temporary products up to order 55, one final conjunction into the answer and the 54 inverse products. All 109 use [the 23-turn four-value template](../../collapse/kit/Narrow.obl) or its reverse. The chain requires 444 profile coordinates plus the fixed actor supply. It returns all 54 initialized blanks. The checker verifies the complete template and counts the chain. It does not issue the whole chain natively.
* Across one sweep of the fixed queries, $\sum z=1{,}990{,}384{,}606{,}470{,}226{,}111$ from the binary digits of addresses $0$ through $M-1$. Issuing each once therefore costs 1,166,670,904,884,016,234,878 or 181,889,959,284,192,099,385 turns respectively, before clearing answers. This is a count for these particular routines. A single sweep on one history cannot supply population means. Computing the exact histograms by the recurrence is substantially cheaper and does not run the measurement menu.

For the actual query $(1,4)$ there are 32 negative literals. [The generator](probe.py) emits its native 16,448-turn program and tests the matching code, the nonmatching $(4,1)$ code and the reverse at the matched result. All 57 outputs are checked against four basis probes. The direct observation uses the frozen code convention and assumes rail bindings. The historical evaluator retains intermediate names. No memory bound for its process is inferred.

```bash
# In this directory with B set to the pinned interpreter.
bash verify.sh
demo=$(mktemp -d)
python3 -B probe.py 69353063684157 3448637544685005 0 > "$demo/query.obl"
"$B" run "$demo/query.obl"
```

## 6 · Scope of the checks

The [script](verify.sh) runs the standalone Lean 4.36 proofs using Std, reverses each of the 33 native judgments separately, checks 831 small weighted cuts by exact covariance arithmetic, and checks all 42,691 rank-four prefixes through four calls and all 250,174 rank-six prefixes through three by enumerating literal surviving targets. It uses the proven counting recurrence at the full horizon. All fractions and large integers in [data.json](data.json) are strings where binary floating-point conversion would lose information. The source mirrors for [area](sources/Area.md) and [crossing](sources/Transport.md) are unchanged bytes from [entropy 26](https://github.com/WILLxORxBILLY/obelisk-everything/tree/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/triangle). Links internal to those copies resolve at their original commit.

## 7 · Sharp error of the symmetric counter

The $1/182$ bound in §4 admits a sharp analytic refinement. Set $b=64-6t_0$, $c=6\alpha(1-\alpha)$ and $H(x)=b+c(1-2x)^2$, so $b>3c>0$. For a fixed number $M\ge2$ of positively weighted histories the exact largest possible overcount $1+S-|\operatorname{im}Z|$ is
$$
\boxed{\frac{12\alpha(1-1/M)^2}{H(1/M)}.}
$$
It is attained precisely by the uniform law and full disclosure. Indeed $V_i\le p_i(1-p_i)$, with equality for all $i$ exactly when all the cells are singletons. The error is therefore bounded by $12\alpha\sum_i \phi(p_i)$, where $\phi(x)=x(1-x)^2/H(x)$. The tangent at $t=1/M$ dominates $\phi$ throughout the unit interval. Clearing denominators gives the factorization
$$
\begin{aligned}
&H(x)H(t)^2[\phi(t)+(x-t)\phi'(t)-\phi(x)]\\
&=(x-t)^2(b+c)\left[(1-2t)(b+c)+(1-x)(b-3c+4ct(2-t))\right].
\end{aligned}
$$
This is strictly positive at $x\ne t$ with $0<x<1$. Sum over $x=p_i$ to cancel the linear term. Over all finite sizes the sharp supremum is $12\alpha/(b+c)=294/53651$. Indeed $H(t)-(1-t)^2 H(0)=t[2(b-c)-t(b-3c)]>0$ on $0<t\le1/2$, and uniform full disclosure approaches that supremum as $M$ grows. This last extremum is a written proof. The Lean theorem uses the simpler uniform bound from §4.
