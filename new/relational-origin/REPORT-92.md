# 92 · A meeting can write its direction into the charge of its recipient

[Origin 89](REPORT-89.md) · [Origin 91](REPORT-91.md) · [Lean](bearing/Role.lean) · [56-state native proof on E](bearing/ChargeE.obl) · [U](bearing/ChargeU.obl) · [Exact test](bearing/charge.py)

**Conditional answer.** One genuine effective encounter between the two moving residents writes a readable source/recipient distinction into the recipient. The original actor dependency and both mobile charges survive. Every ring action preserves the new distinction, even off the intended trajectory. An exact inverse destroys it. The direction of a first encounter between fully symmetric residents cannot be selected from their bare relationship.

These are three different assertions about writing, keeping and starting. We derive the first two from the actual update. We give a minimal obstruction to the third. The result also explains why the new bit cannot reside in an unchanged copy of all 49 old states.

## 1 · The missing two cases were present throughout

Take the charged seven-circuit of [89](REPORT-89.md) with nondegenerate six-span S in the original eight. Write a resident as $v=p+u$ with p in S, u in the perpendicular plane H. In S use even subsets of seven positions. Adjacent pairs are actors, the polar form counts intersection mod two and $Q(p)=|p|/2$ mod two. The seven old phases have two-element projections at circular distance three. The exterior components of the two charged residents are distinct nonzero singular vectors e and f, with $B(e,f)=1$. The only other nonzero member of H is $z=e+f$, charged.

**Intersection theorem.** The intersection in grade coordinates of all 21 minimal charts from 91 is exactly {e,f}. Already the seven Y-return charts have this intersection. Indeed each such chart comes from a five-set of positions. It contains the five nonzero singular points of its even subspace and the five of the perpendicular four-space. The latter contains e and f. In the former space a common nonzero singular point would require four fixed positions contained in every five-set. In the latter it would require a projection constant on each five-set. To exclude switching between blocks, write a candidate $p+u$. For u nonzero, only the perpendicular blocks are possible. Their overlapping five-sets force p constant, hence zero by evenness. For u zero, singularity outside zero forces weight four. No such vector is constant on a five-set, nor supported inside every five-set. The seven cyclic five-sets have empty total intersection. This proves both claims.

The pair is therefore intrinsic and unordered. The turn by z interchanges e and f and fixes S pointwise. It fixes **each** of those charts as a set. At equal projections it exchanges the residents, even given all 21 charts. At any charged v in a given original coset, one retained member e would read the role by $B(e,v)$. Naming that member would assume the very distinction in question.

| Bank | e, f for the displayed assignment | Exchange z |
|---|---|---|
| E | 179, 96 | 211 |
| U | 93, 87 | 10 |

The grade numbers are in common E coordinates, as in 91. [All 21 charts, both roots](bearing/roles.json). These numbers do not enter a decision.

## 2 · The intrinsic write

For the two roles let x=p+e and y=q+f. A real F18 hit of x on y is possible exactly when $B(p,q)=0$. At that hit,

$$y'=y+x=(p+q)+z,\qquad Q(y')=1,\quad Q(p+q)=0,\quad Q(z)=1.$$

In particular the resident remains charged. The **location of its charge** has changed. Define

$$\rho(v)=Q(v)+Q(\pi_S v)=Q(\pi_H v).$$

Before the hit both bits are zero. After it the source reads zero and the destination reads one. If the opposite direction actually occurs the opposite assignment is written. A ring turn adds an element of S, leaving the entire exterior component unchanged. This holds for every word in the ring actors, their inverses, and even any additional acts whose displacement lies in S. No updates to a role register occur. Issuing the same source hit again restores both grades and negates the recipient in the signed lift. The true inverse also restores its sign. Both remove the new bit.

This is a transfer within the original nine working positions. The pair of mobile exterior components remains independent. The sole dependency remains exactly the seven original actors at every cut. A hit between these two residents is **outside** the stationary work menu of 89. F18 defines it, and dependency preservation allows it. Permitting and delivering the extra encounter are distinct operational commitments.

**Sharp establishment count.** No S-only word can write this distinction. A direct positive encounter suffices. From the exact U entrance the residents compare positively. From E they are silent, so at least two hits are needed. To toggle the pair bit by an actor write the actor must be hot on **both** residents. In these E rows each has four hot actors among seven, so such an actor exists. Choose one of the common hot actors. [Breadth-first certificates](bearing/charge.txt) also test the actual masks. Equal-projection residents already compare positively. Either direction can write there, but nothing has selected one.

**More general law.** For any nondegenerate S and perpendicular projections u,v the change of the recipient bit under an active cross hit equals $Q(u)+B(u,v)$. The forced toggle is exactly the case where this equals one. With two independent singular exterior components in a hyperbolic plane it always equals one. If a wider menu is proposed, the role survives a particular recipient displacement w iff $Q(w_H)+B(v_H,w_H)=0$. This is the exact local boundary for this bit. Requiring it of every admitted continuing edge is necessary and sufficient for its persistence on all traces.

## 3 · F15–F22 determine its price

Only the seven actor comparisons h are observed. They sum to zero. Six recover the projection by the nondegenerate Gram matrix. On charged inputs the role is one plus the quadratic form on that projection.

The seven actors are the adjacent transpositions on positions, generating the full symmetric group. If the hit is at unequal projections these two two-sets are disjoint, so the new projection has weight four. The subsequent projection orbits have sizes 21 and 35. Each is transitive under ring calls. Thus **up to interchanging output names this is the unique nonconstant binary invariant on the 56 attainable rows**. The native program constructs those actual grades from both banks, computes the bit and proves `reuse` under all seven commands. At equal projections the new projection is zero and cannot move under the ring. Its bit persists, but service is now impossible. This rules out equating successful storage with sustained activity.

The full-row cost on the 56 states is exact.

* Six fixed linear bits. For each nonzero translation a in S there are 32 points where $Q(p+a)+Q(p)=1$. Excluding the eight missing rows and their translates removes at most 16 points. Every nonzero kernel therefore conflates opposite roles.
* Five adaptive raw comparisons. [Exact recursion](bearing/charge.py) partitions the remaining set by each informative actor, takes the larger child depth, adds one and minimizes over actors. Pure sets cost zero. The exhaustive root value is five on each bank. A raw panel fixed in advance still needs six.
* Three `change` operations with free affine logic. In cyclic order with h₆ dependent, the projected charge is

$$ h_0+h_1+h_4+h_5+h_0(h_1+h_3+h_5)+h_2(h_3+h_5)+h_4 h_5.$$

The truth table transformation is checked on all 64 projections. Any circuit with two products has at most four independent linear parts entering its two multiplication gates after affine substitution. In a nonzero joint kernel direction both products are unchanged and the output difference is constant. Yet both derivative values of Q occur among the surviving pairs by the same 32 versus 16 argument. This covers nested as well as parallel gates.

These are exact costs for the specified observation tasks, not bits of Shannon entropy or elapsed physical time. No probability law is used. The formula reads a role from current responses without requesting either unobservable exterior grade as a new port.

## 4 · Can the relationship decide which participant goes first?

**Minimal countermodel.** A two-dimensional charged plane with two offered residents a,b, $B(a,b)=1$, $Q(a)=Q(b)=1$, is sufficient. Both forward hits exist. Exchanging a,b preserves the entire pointed *unordered* input and has no fixed directed hit. Any equivariant unique decision would have to equal its reverse. Neither fewer than two participants nor rank below two supports a positive alternating pair. The empty trace is admitted as well. This is the same reversal obstruction exploited by [Observer 51](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28cc1fd52b63afc4eec5b6e75508e6dd6d60978/new/observer-composition/encounter/blind/README.md).

At the seven diagonal cuts the obstruction survives the external actor ring, chart sets and relative closed word signs. The six independent actor lifts together with x,y are a basis presentation. Swapping x,y preserves squares and all commutation rules and fixes the dependent cap. It extends to a signed group automorphism fixing central scalars. A calibrated external coefficient or an ordered port is different data. Arbitrarily long equivariant deterministic preprocessing cannot help because the symmetry propagates. If a process branches and realizes one hit, the branch itself supplies an asymmetric fact.

At unequal projections a **relative orientation** can be recovered given access to the signed closing product of the prepared actor circuit. Reversing cyclic order changes the scalar sign because seven anticommuting edges are reversed. There is a unique direction with $A_0=A_1\cdots A_6$ at any chosen cyclic start, independent of that start. Each phase is a directed three-edge arc. For two distinct phases the two directed phase gaps in clean-step units are g and 7−g, exactly one even. Choosing the end with even incoming gap is an equivariant policy, selecting the displayed X at both entrances. Odd instead would also work under the bare symmetry requirement. Orientation access and a policy have been explicitly supplied. A graph with no relative word sign or distinguished preparation has a reflection interchanging the two arcs even off the diagonal.

## 5 · What is still missing

The original seven equal-row cuts remain genuine collisions if their physical rows are restored and nothing else changes. Writing a distinguishable role into the recipient necessarily changes its encoding. In particular the 56-state charge partition does not prove that a seven-step service cycle exists, that a reader may act on a derived profile, or that the geometry of 91 is unchanged. The next tests must pay for precisely these differences.
