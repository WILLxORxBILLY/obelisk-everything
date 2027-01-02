# 29.1 · From two occupied ports to one charged experiment

## Contract of the reduction

Assignment 4 of the [pinned wave](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md) matches **Check What to Pursue Next**, integrative-20261229-d92abba, [Report 28](../report-28/README.md) at 6b4a3ff579. We start at the actual eight. The handoff leaves the game to be specified. We give a single terminal comparison with a nested return indication. Its probability table is specified before choosing a memory model.

**Supplied at the finite level.** Use the [original chart](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0c8d741f4a081865dafed947998a5c94731b63f0/obl-20261223/contact/emit_square.py#L11) in mask order $1,2,4,\ldots,128$. Its eight comparison rows are $(22,41,73,134,97,146,148,104)$. Supply their availability, the ability to keep one new profile after a successful production, and the quadratic convention $q(e_i)=1$. The latter fixes a refinement of $B$ by polarization. Adding a linear form would preserve $B$. Declare the same chart on both ports. All comparisons, transports and query labels below refer to this chart at that point in the history. No coordinate resampling. No scheduler follows from incidence.

[Algorithm §4.1](inputs/Algorithm4.1.md) steps 0–2. [D1–D7 and F1–F22](inputs/spec) and the [32-word dictionary](inputs/Dictionary.md) give the native vocabulary. Mathematical prose, masks, entropy, Hilbert spaces, logarithms, time and probability are adjacent language. In F12 terms, $X$ is initially the ordered pairs of actually generated grades, $S$ the immediate comparisons, $T$ all the late comparisons below, the allowed constructions are the given production, F8 pairing, F9 bit operations and F18 transports, with costs counted separately for discovery, additional labels and execution. The semantic tests concern sufficiency, transition and memory. No physics of producing an occurrence is inferred.

### Produce before computing the carrier

[Native generator](native.py) starts with precisely the eight rows. New cases are named only by returned nonzero coordinates from `produce`. Each round tests every untried pair. The interpreter yields 8, 20, 68 and 120 retained grades after respectively 0, 28, 190 and 2,278 cumulative tests. A final 4,862 tests give closure. The 112 new profiles each have two parents in the [certificate](data/native.json). For a positive pair the sum of odd parents is odd. Direct independent expansion of $q$ finds 120 odd grades, so this is exactly $A=q^{-1}(1)$. The full search costs 7,140 pair tests. Replaying just the parent tree with sharing takes 112 successful binary productions, minimal with one new profile per call. These production facts are [Master II's](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa0e85bf774dc210a95b620a3a499ed187a1ad24/new/master-unification/routed/LIFT.md). The new service starts with the resulting pairs.

Each write supplies $u,v\in A$, including equal pairs. Each late question supplies $w,t\in A$. These are actual ordered grades in the mathematical domain. Denote $x=u+v$, $z=w+t$ in $V=\mathbb F_2^8$. No even grade must have been produced as an actor. Every $x\ne0$ has 56 ordered witnesses and zero has 120. Define
$$
 D(x)=\#\{a\in A:B(a,u)\ne B(a,v)\},\qquad K(x)=1-2D(x)/120.
$$
The corresponding four-port difference is $D(x+z)$ by F8. The derived values are

| Difference | Grades | Ordered writes | $D$ | $K$ |
|---|---:|---:|---:|---:|
| zero | 1 | 120 | 0 | 1 |
| odd | 120 | 6,720 | 56 | $1/15$ |
| nonzero even | 135 | 7,560 | 64 | $-1/15$ |

For example the nonzero Fourier coefficients of the indicator of $A$ are $-8(-1)^{q(x)}$ by shifting the quadratic sum $256-2(120)=16$. The nonzero autocorrelations of that indicator are $(256-32)/4=56$. The [independent integer audit](bank.py) computes the table again from the square-free polynomial.

## The game and its legal continuations

One version has no vertex. A write replaces the current pair. Between writes any number of specified simultaneous turns $(u,v)\mapsto(T_i u,T_i v)$ are legal, with $i$ one of the installed eight actors. We also solve a version with a readable destination and a **hidden** previous destination below. In both cases a stop is legal after every nonempty write prefix, including after any intervening transports. $T$ counts writes. Only the stop issues an answer. No use of an expired answer, free current time or receipt. Ordinary group inverses of the eight turns happen to be legal turns. There is no reverse write in the language.

The stop accepts a freely chosen pair $w,t$ once. Set $d=x+z$ in the current chart. Supply a uniform common comparison index $a\in A$ as the definition of the **law** of agreement. The bit of disagreement is the XOR of its four comparisons. The index is not an additional output, input, shared coin or free stored register. Only the distribution is required. Asking for a correlation with an independently held index is a different contract. The reference law is equivalently given by these three exclusive outcomes
$$
 \begin{aligned}\Pr(\text{return})&=p_d,\\
 \Pr(\text{other agreement})&=m_d-p_d,\\
 \Pr(\text{disagree})&=1-m_d,\end{aligned}\qquad m_d=1-D(d)/120 .
$$
A return indicates a proposed coincidence of the two differences. It is always required on zero. For $d\ne0$ require $p_d\le c$. The adversary chooses every write, transport and late pair. The exact frontier below even attains $p_d=c$ for each nonzero $d$. The distinguished calibration is
$$
    p_d=K(d)^2,\qquad c=1/225 .
$$
This is the squared count contrast suggested by the [shared frame calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/new/joint-acquisition-frontier/CHARGE-ENTROPY-TIGHT-FRAME-20270102.md). It defines a perfectly classical terminal rule too. On agreement mark return with conditional probability $p_d/m_d$. It is a chosen reward specification, not a derivation of the Born rule. The fair sampling law for the input histories used later for a lower bound is separate.

A closed machine has one initial distribution or density, one permutation or unitary per command at all depths, and one common terminal measurement indexed only by the late pair. All persistent registers count including blanks, random seeds, direct-sum alternatives, programme state and clocks. No resource restriction on a terminal stochastic map or POVM beyond positivity and normalization. Real and rational versions constrain matrix entries in fixed coordinates, including the initial density and effects. Real density matrices may also be treated inside complex quantum theory. Write $D_T$ for the minimum number of classical points or Hilbert dimension for this entire stop language. Rates are $\lim T^{-1}\log_2 D_T$. The terminal experiment requires exact probabilities, even on atypical histories. Returning the earlier pair after another write is not required.

## Theorem 1 · The exact semantic record and its least repair

The minimal reusable deterministic profile has 256 values in the no-vertex game, already if only agreement is requested. Keeping $D(x)$ needs precisely 135 **additional labels** in the worst fibre. Keeping $K(x)^2$ needs 255. Keeping only immediate magnitude, but demanding just the current signed agreement at zero, needs two. Actual common-frame transports preserve the quotient.

**Proof.** If $x\ne y$ the question $z=x$ gives agreement one at $x$, at most $8/15$ at $y$. All questions factor through $x$. So does transport, since $T_i u+T_i v=T_i x$. A write replaces the profile by a function of its supplied arguments. Induct over every suffix (F21–22). Now label the distinct $x$ in each old fibre by their relative indices and reuse indices between fibres. The fibre counts in the table give both necessity and sufficiency. Eight retained bit comparisons suffice by nondegeneracy and seven bits have at most 128 values. For a comparison revealed deterministically on request for **each** $a$, this exact distinction forces mutually orthogonal supports, or disjoint classical supports, for every two differences. With arbitrary writes the span or support count therefore grows by a factor 256 at every step, attained by a rotating tape of the differences with componentwise transports. This is a stronger request than reporting the averaged law.

Steps 3–7. [Generated](Generated.obl) compiles the first comparison under all eight turns on the occupied bank. Its one-step reuse fails, and all 120 classes are needed. Forming both endpoint columns from those native comparisons checks all 14,400 ordered pairs. First representatives in encounter order preserve every difference. [Paired](Paired.obl) runs on these 256 rows. The least collision for charge from the coincidence bit is (1,5), with differences 3 and 6. The algorithm finds late target 1 and collision (1,120) at distance 56, differences 3 and 1. F15 coverage of the full residual behind that distance record returns the 135-label worst fibre. [Repair](Repair.obl) places differences in numerical order. Every one-bit deletion from the derived comparison basis fails, with a separate witness. The lower bound by 256 distinct answers excludes all seven-bit alternatives. These tests use the existing interpreter, with the [engine qualification](06-ledger.md).

**Adversary against detachment.** At $u=v=1,z=0$ shared comparison gives disagreement zero. Independent uniform choices for the two ports give $2(56/120)(64/120)=112/225$. Performing $T_2$ on both leaves zero, applying it to the left only gives difference 2. Thus neither a fresh comparison at each port nor separate frame motion implements this law. The F18 transformation itself cannot prove which physical sites shared the operation.

## Theorem 2 · A smallest guard menu for a hidden origin

In the vertex game the initial vertex is known to be 0. Each write also supplies $j\in\{0,1\}$ and an actor $b$ from a fixed menu. It sends either previous vertex $i$ to $j$ and loads $(T_b^i u,T_b^i v)$. The same choice governs both endpoints. Read $j$ at the stop in addition to the single terminal answer. It stays fixed during interposed common turns. Enabled from both vertices, writes have **one** action per full command. The conditional routing by $i$ is a supplied service operation. With no separate $i$ input at the decoder, the coincidence needed for a lower bound is
$$
 \forall x\ \exists b\quad T_b x=x .
$$
It holds exactly when the menu has an odd binary dependency. Indeed failure is feasibility of $B(b,x)=1$ for all its rows. A contradictory linear combination is precisely an odd zero sum by nondegeneracy. Thus three distinct nonzero actors are minimal. On this bank there are exactly 1,120 such triples ($120\cdot56/6$). Discovery in increasing size gives $1,2,3$, where 3 is the hot sum of 1 and 2. A single actor is active on 128 grades. No command here is an unconditional copy on all inputs. For the full menu these three suffice. For the initial eight alone the test fails by independence. This is a sharp criterion for the **silent cover**, not a necessity claim for rate equality.

The later lower bound uses one allowed command for each $x$ on which the two origins give the same response to every late test. Their physical images still have to transport the orthogonal prior vertices. The upper bound serves **all** commands, including the active ones. With vertex only the deterministic profile count doubles, since the current vertex is required. The ability to concatenate writes is an independent supplied operation throughout.
