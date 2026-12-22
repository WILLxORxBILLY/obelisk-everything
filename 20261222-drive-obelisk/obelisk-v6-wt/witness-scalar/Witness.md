# When a witness can be replaced, a partner swap can be halved

**In the completed comparison algebra, a particular witness is dispensable exactly when the partner swap has a square root on the same witnesses.** Every such root gives a four-step cycle. Any one witness can distinguish its four positions by two consecutive readings. The cycle carries an operator squaring to $-I$ on ordinary differences of answers.

[Lean proof](Root.lean#L66) · [Exhaustive example](cycle.py) · [Replay log](checks.txt) · [Consequences for P5 and P6](Reduction.md#L109)

## The bridge

Use the [completed algebra](input/minimum-recovery/identity/Identity.lean#L55). Each profile is determined by all its comparisons. A sum compares by XOR on the same probe. The resulting binary pairing $B$ is symmetric, alternating and separating. For an active distinction $d$, take exactly its witnesses $F_d=\{t:B(d,t)=1\}$. The [partner lemma](input/minimum-recovery/witness/Family.lean#L53) supplies a fixed-point-free involution $J(t)=t+d$ on $F_d$.

Fix any $x\in F_d$. Here *dispensable* has the exact meaning in [Cells.lean](input/minimum-recovery/witness/Cells.lean#L129). Some subsystem containing $d$, closed under joins and able to separate its members with its own probes, can omit $x$.

| One four-profile cell | Any larger completed algebra |
|---|---|
| Every witness is indispensable | Each particular witness can be omitted |
| Two witnesses, interchanged by $J$ | A permutation $R$ of the witnesses satisfies $R^2=J$ |
| A binary square sign survives all witness flips | Every binary square sign fails some witness flip |
| Distinguishability and direct positive comparison coincide on active profiles | Some active profiles are distinguishable yet compare negatively |

These equivalences require no finite rank, coordinates, probabilities, metric or time parameter. See [the sign equivalence](Root.lean#L132) and [the direct comparison equivalence](Sign.lean#L147).

## The construction

In a single cell $J$ exchanges two elements. A map squaring to this permutation would itself be bijective, but both two-element permutations square to the identity.

If $x$ can be omitted, there are $a,b$ with

$$B(d,a)=B(d,b)=0,\qquad B(a,b)=1.$$

To see this, choose a witness $y$ outside the first cell. Then $x+y$ is silent on $d$ and lies outside $\{0,d\}$. If it tested zero on every nonwitness of $d$, its readings would be constant across witnesses because their differences are nonwitnesses. It would equal $0$ or $d$ by separation. So take $a=x+y$ and let $b$ be a nonwitness of $d$ that detects $a$. [Checked proof](Root.lean#L9)

For each witness $t$ form

$$\boxed{R(t)=t+a+B(t,b)d.}$$

The last term means to add $d$ exactly when $t$ detects $b$. This keeps $t$ in the witness family. One application toggles the answer against $b$. In two applications, $a$ is added twice and $d$ exactly once. Therefore

$$R^2(t)=t+d,\qquad R^4(t)=t,\qquad R^2(t)\ne t.$$

[Lean checks the formula](Root.lean#L54). The choice of $a,b$ supplies a construction. There is no preferred choice in the theorem.

## What one probe sees

For **any** square root $R$ on the witnesses and any fixed probe $p$, the four replies around one orbit read

$$u,\quad v,\quad u\oplus B(d,p),\quad v\oplus B(d,p).$$

If $p$ witnesses $d$, the last two answers complement the first two. The consecutive answer pairs, including the wraparound pair, then use each of $00,01,11,10$ once. A nonwitness repeats after two positions. This is an exact test of whether a probe sees all four positions within an orbit. It need not identify the orbit or establish a universal starting position. [Lean equivalence](Root.lean#L114)

In the smallest example write two cells in four bits with $B(u,v)=u_1v_2+u_2v_1+u_3v_4+u_4v_3$ modulo two. Choose $d=1000$, $a=0010$, $b=0001$ and $p=0100$.

| Current witness | Next witness | Fixed probe now | Fixed probe next | Pair |
|---|---|---|---|---|
| 0100 | 0110 | 0 | 0 | 00 |
| 0110 | 1100 | 0 | 1 | 01 |
| 1100 | 1110 | 1 | 1 | 11 |
| 1110 | 0100 | 1 | 0 | 10 |

[The check](cycle.py) tries all 40,320 permutations of the eight witnesses. Exactly twelve square to $J$, and the construction realizes every one in this example.

## Where the imaginary unit enters

Read the signed difference of the original two answers, $g_p(t)=B(t,p)-B(Jt,p)$, now as integers. It is always $+1$ or $-1$ for a witnessing probe. On any reading $g$ satisfying $g(Jt)=-g(t)$, let $Ug=g\circ R$. Since $R$ commutes with its square, $Ug$ remains odd and

$$U^2g(t)=g(R^2t)=g(Jt)=-g(t).$$

[Lean checks the operator identity and the nonzero reading](Root.lean#L146). If we take rational linear combinations, $g_p$ and $Ug_p$ are independent because no rational number squares to $-1$. On their span $U$ carries $g_p$ to $Ug_p$ and $Ug_p$ to $-g_p$. This gives a copy of $\mathbb Q(i)$ acting on that plane. Reversing the root reverses the choice of $i$ on odd readings. This is the scalar step in [P5](sources/THEORY.md#L53). It supplies neither a probability rule nor a preferred complex orientation.

On ordered pairs the diagonal operation $k(u,v)=(Ru,Rv)$ commutes with slot swap $X$ and second-slot partner $Z$. Its square is simultaneous partner reversal $C$. It therefore provides the [central correction](Reduction.md#L147) on the same set of pairs. The eight original operations have only $1,C$ in their center. Adjoining $k$ doubles them to the sixteen operations of the one-plane four-phase model. This construction uses the larger witness family to realize the operations of a single plane.

## What still has to be earned

**Every such root necessarily changes comparisons.** For every witness $t$,

$$B(Rt,R^2t)=B(Rt,t+d)=B(t,Rt)\oplus1.$$

So no automorphism preserving the entire table can implement this step. [Lean proof](Root.lean#L89). Iteration here is mathematical composition. The existence of $R$ does not supply a law of evolution.

The construction preserves as many independent fixed probes as possible. Its change against $p$ equals $B(a,p)\oplus B(t,b)B(d,p)$. As $B(t,b)$ toggles, **the unchanged fixed probes are exactly those perpendicular to both $d$ and $a$**. None is a witness of $d$. [Lean checks the exact set](Root.lean#L191).

For every square root and any starting witness $t$, an unchanged probe must miss both $d$ and $t+Rt$ by [fixed_bound](Root.lean#L179). These are independent. A displacement of zero would fix $t$ and a displacement of $d$ would give $Rt=R^2t$, also impossible. Thus in rank $r$ at most $r-2$ independent probes, or $2^{r-2}$ probes in total, can keep all their readings. The formula attains that bound because $a$ and $d$ are independent. In two cells that means four of sixteen probes.

The [subsequent gate and scalar theorems](THEOREMS.md) give exact circuits in three computational models and a test for which choices of gates can share one phase.

## Scope and replay

The statements about the witnesses, the root, the contrast, and the two consecutive answers are formalized in [Root.lean](Root.lean). The rational span and the paired group identification are written deductions. Run **bash check.sh** and **python3 -B cycle.py** in this directory. The longer [reduction](Reduction.md) gives a separate minimization over groups of reversible records, with an interactive [two-cell test](flips.html).

For the complete replay run **bash replay.sh** here. This uses the bundled Lean sources by default. Pass **/Users/will/Developer/obelisk-v6-wt** as an argument to check against the current workspace instead.
