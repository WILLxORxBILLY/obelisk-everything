# 04 · Repeated service changes the reversible price

## A native cycle with no phase in the receipt

Take the installed starting tag $t$ at site $i$. There are three distinct hitting positives $a,b,c$ with exactly the same nonzero projection $y$. For fixed $y$ the equations for $x$ are $x\cdot y=1$, $x\cdot y(t)=1+y\cdot x(t)$. If $y(t)\ne0$ take $y$ independent of it to get four solutions. Otherwise choose $y$ pairing to one with the nonzero $x(t)$ to get eight. The three actors are linearly independent since a sum of three has nonzero projection. They are pairwise polar-orthogonal by the shared $y$. All three therefore hit at **every** value in their affine cube based at $t$.

Write the current recipient as $r=t+u a+v b+w c$ on that cube. Apply the single turn whose actor is
$$
 g(r)=a+(u+w)(a+b)+(v+w)(b+c).
$$
Indeed $g$ is a sum of an odd number of the three actors, so it remains positive, has the same $y$ and pairs to one with $r$. The coordinate update is $(u,v,w)\mapsto(1+w,u,v)$. It is bijective. Starting at the installed tag gives six distinct directed payments, in actor order $a,b,c,a,b,c$, ending exactly at $t$. The next actor uses only the current value and fixed calibration. The two coefficient functions are polar probes on $r+t$, represented by actual profiles $h,k$ with pairings $(1,0,1)$ and $(0,1,1)$ on the three actors. Send the resulting rails to $a+b,b+c$ by fixed turns. Neither elapsed time nor the upcoming actor is a gate input.

At site 26 the [native control](Tour.obl) has $t=90$, $(a,b,c)=(3,19,67)$, $(h,k)=(33,160)$ in paired coordinates. It implements
$$
 90\to89\to74\to9\to10\to25\to90 .
$$
All six differences give the same panel word **417**. The whole-lap XOR is zero. [Tour.py](Tour.py) checks all eight cube positions per site and [all 63 cycles](certificates/tours.json). The interpreter checks each actual recipient, drive and internal difference on the site-26 trajectory against eight separating probes. The six unrolled steps use 36 turns and 78 sums after calibration, including the internal differences. This counts neither the full panel of Chapter 01 nor an independent pulse generator. The source retains its mutable recipient and fixed reference. It needs a calibrated profile per working slot and installed rule, opportunities to advance and protected comparison before losing the earlier value. The 63 local rules can be installed together, with a selected physical line advanced repeatedly. Switching the active site during a tour is outside this promise. The trajectory file describes the actual source. The observer is never handed the source states or the diagnostic probe results.

For Chapter 03 one can keep this source fixed at 26 and monitor an independent transaction before advancing it. A common monitored hit at 26 then supplies the unmarked advance, with a separate window or bank for the transaction. Here in Chapter 04 the paid event is itself the binding, delivered once per actual change. To permit unknown initial phase, retain $t$ as reference while preparing the live value at any of the six positions. The observer needs a preparation input identifying that initial phase for an exact phase answer. All later words at this site agree regardless of phase. Taking different starts with no such input makes even the first phase report impossible. An observer supplied the varying actor or the two complete versions could see more.

These six directed payments are a new realization of the six-phase service interface. Their targets are the six actual pre-turn operands on one line. [Origin 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-38.md) uses six ordered encounters on a triangle under its own incidence rule. Equivalence here is of the specified observer language after restricting what reaches it. The two internal action graphs need not coincide.

## The site is carried by the steps

In this variant there is no entry binding. A genuine step carries one actual captured site. All positive steps name the same unknown site $i$ out of $n=63$. Every repetition, including repetition of exactly the same projected word, is admissible. No first-step flag, duration or start name goes to the terminal decoder. Require phase sharply forever. Through age 36 ask for off at zero, the actual site at every positive age, and tour completion at six. An idle with no genuine step acts by identity. This protocol allows a genuine service at the same site on each step of the cycle. It does not assume that fixed phase determines site.

**Theorem 15.4.** With sharp site-or-off through 36, either exact or approximate completion costs exactly $1+36n=2,269$ points or dimensions for known start and $6(1+36n)=13,614$ for unknown start. In both cases the construction gives perfect completion.

**Proof.** With known start fix one positive word at each site and repeat it. For one $i$, any equality of support at two ages would pull back to zero and a positive age, distinguished by the off field. More precisely unitary invariance transfers their entire cross Gram, hence the two supports must be orthogonal. Different sites separate at every pair of positive ages. These are $1+36n$ disjoint alternatives. Give each site 36 private points labeled by age. On letter $i$ use a permutation cycling the common blank, those 36 points in order, then the age-one through age-five points of the next site in cyclic order, then back to blank. Fix unused points. The cycle has length 42 so phase is valid forever. The borrowed tail is beyond the site horizon. This uses $n\ge2$ and the same-site promise. A common terminal report reads the current point's assigned age and label.

At unknown start, every phase has all ages from 0 to 36. For each site compare two different ages ending at that phase. Undo the shorter word in the overlap calculation, separating an initial off preparation and a positive-age preparation, possibly from different starts. Thus the entire lower bound applies in each phase. For attainment keep phase and either blank or $(i,j)$ for age $1\le j\le36$. On $i$ advance phase and cycle blank through the $i$-points modulo 37. This is a permutation with one common read. The identical proof works with orthogonal quantum points. No independent phase copy was introduced in the known-start construction.

**The horizon matters.** Demanding the off distinction forever with any fixed advantage makes finite closed memory impossible. Powers of one permutation return exactly. Powers of one finite unitary recur arbitrarily close to a scalar by simultaneous approximation of relative eigenangles. The initial read probabilities would recur. Approaching a scalar already contradicts a fixed success gap, even with mixed blanks.

### A joint noisy construction without a first-step flag

Allow error $2/11$ on the pair (site-or-off, completion). At known start use one common phase-zero blank line and three phase-zero private lines per site. At phases 1 through 5 use four lines per site. Total $1+23n=1,450$. In each site's four-dimensional phase-zero span identify the blank with the uniform superposition on frequencies $2,4,5,6$ modulo 7. These complement $0,1,3$. The squared overlap on each of the first six positive wraps is $2/16=1/8$ since the two Fourier sums are negatives of one another. The site letter rotates its own six phase blocks, applying the diagonal phases on wrap. Extend by identity on the unused complement. The shared line belongs to each letter's own invariant six-block space. There is no need for a shared invariant direct sum across letters.

At phase zero project onto the blank for off and onto the site-private complements for the completed answer. At other phases the site is sharp and the initial-ray test distinguishes the first lap from later ones. Every error through 36 is at most $1/8$. At tolerance $1/4$, use the three frequencies of Report 14 with squared overlap $2/9$ instead, at $1+17n$ total. These are upper bounds. A general lower bound at $2/11$ is $\lceil s(1+n)\rceil+5\lceil2sn\rceil$ for $s=9/11$. Indeed phase zero has off and $n$ completed labels, and each other phase has $n$ before and $n$ after completion. Apply the trace bound on each phase. In this repeated-site case the operations themselves depend on the genuine site. The unmarked-word converse of Chapter 03 cannot be borrowed.

## Which sites have ever fired?

Now any sequence of the 63 actual sites is legal, with repetitions. A protected symbol identifies the site at each actual occurrence. Require exactly the set seen so far after every prefix through $T$. There is no independent calendar for the receiver. The register may ignore delivered blanks. The task is distinct from storing the support of an XOR aggregate.

**Theorem 15.5.** For $n$ sites, both exact prices are
$$
                  \boxed{D(T)={n+T\choose T}.} \tag{5}
$$
This is much larger than the number of possible support sets at long horizons. The proof requires no count questions. It is a concrete evaluation of the [09 sharp transport rule](../report-09/01-operational.md).

**Proof.** Let $d_S(t)$ be the dimension spanned by reachable supports with set $S$ through time $t$, or the number of such points. Distinct sets are orthogonal or disjoint. For any $j\in S$, applying that same letter to all histories with set $S$ or $S\setminus\{j\}$ preserves the entire direct sum, with destination $S$. Hence
$$
 d_S(t+1)\ge d_S(t)+d_{S\setminus\{j\}}(t).
$$
Since $d_\varnothing(t)\ge1$, induction yields $d_S(T)\ge{T\choose |S|}$. Sum by Vandermonde's identity. Conversely keep the vector of nonnegative site counts totaling at most $T$. Increment at $j$ is an injection on vectors with sum below $T$, extendible to a permutation. Read the positive coordinates. This proves (5) and identifies where lost predecessor distinctions have to reside. It does not force all optimal devices to literally encode counts.

With arbitrary order but at most one service per site, the price instead is $\sum_{k=0}^{\min(n,T)}{n\choose k}$. Each letter inserts a new site by a partial injection extendible by toggling it on the permitted pairs. If retaining the projected payload too, multiply the summand by $15^k$ and insert the corresponding value. Distinct required answers give both converses. For two contacts the three costs are 2,017 set labels, 440,371 labeled sparse vectors and 2,080 states for the set when repetition is allowed. The first and last already cross a fixed-width boundary, 11 versus 12 bits. If only an unordered set is requested, different payload letters at the same site can share a gate.

At unbounded horizon any one site with repeated genuine service obstructs even a uniformly noisy ever-fired predicate by recurrence. Extra time-indexed hardware, resets or a latching external record change this conclusion. For complete ordered history the obstruction is stronger. At fixed $T$ with a full $m$-letter alphabet the trace bound is $d\ge s m^T$ even for success $s$ and a quantum read. Exact recall at all stops through $T$ needs $\sum_{j=0}^T m^j$ if length is also requested without a public cut. The answer labels themselves give the lower bound. Append a letter on the prefix tree and extend each partial injection to a permutation. At one known length only, use the rotating register of Chapter 02. These statements price presented events. Unobserved attempts, erased operands and lost occurrence identities cannot be reconstructed by increasing the register.
