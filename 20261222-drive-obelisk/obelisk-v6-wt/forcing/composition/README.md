# Does otherness force indistinguishability to survive composition?

12 December 2026 · Obelisk

**No.** The exchange that gives the squaring identity also separates the two pairs. If even one fixed four-name comparison must survive that reply followed by any single fixed exchange, **every surviving yes/no test is constant**.

[One exchange](Local.lean) · [Collapse](Collapse.lean) · [Which tests survive](Detector.lean) · [Exact cost](Exact.lean) · [Signed records](Kernels.lean) · [Replay](check.txt)

## What the question presupposes

Start with the [one-operator sentence](../axiom/Axiom.lean), a frame of three distinct ports $i,o,e$, and $d=S_{io}e$. The frame names $o,i,e,d$ are *is*, *isn't*, *both*, *neither*. The exchange law makes the four distinct. The [convention already in the definition](../axiom/One.lean) is $S_{aa}t=t$. The argument using partners below avoids that convention.

Use the [previous possibility experiment](../duplication/README.md). A choice permits an outcome if **some** member permits it. Thus a yes/no test $Q$ balances the two choices when

$$
 Q(o)\lor Q(i)\quad\Longleftrightarrow\quad Q(e)\lor Q(d). \tag{B}
$$

Pooling by OR, the class of possible experiments and the demand that (B) survive inserting a machine are operational choices. The one-operator sentence has no such quantifier over experiments. A detector here means only a way to ask about the output. No detector has been added to the axiom. Tests are for the stated event, with no automatic closure under testing its complement.

For the direct comparison $Q_p(x)=[x\ne p]$, both sides of (B) are true for every $p$. This direct observation forgets which two ports were offered. It agrees on **every** two choices of two distinct ports.

## 1. A single exchange separates them

Hold the input $x$ and prepare a target at $o$. Apply

$$
 (x,z)\longmapsto(x,S_{i,x}z).
$$

Read only whether the target changed. The whole update is its own inverse. When $x=i$ the exchange skips, and when $x=o$ the target is an anchor. Otherwise the two anchors are distinct and fix only themselves. Therefore

$$
 \boxed{S_{i,x}o\ne o\quad\Longleftrightarrow\quad x\ne i\ \land\ x\ne o.}
$$

| Input | *is* | *isn't* | *both* | *neither* |
|---|---|---|---|---|
| Direct comparison with $o$ | no | yes | yes | yes |
| Target changed | no | no | yes | yes |
| Partner reply below | $o$ | $o$ | $i$ | $i$ |

The crossed event in the earlier copying argument is already the answer of **one target**. There is one occurrence of $x$, one exchange and one comparison. No copier or joint readout is needed. Reversibility of the two-register operation does not imply injectivity of the target viewed alone.

This cost is sharp for a single final inequality. With no exchange the argument is a constant or the input. Even an arbitrary chain of fixed exchanges gives a permutation. More precisely, for two disjoint pairs, $S_{a,x}b\ne p$ distinguishes them exactly when $p=b$ and $\{a,b\}$ is one of the pairs. [Proof and converse](Local.lean).

## 2. The connection to squaring, with distinct anchors throughout

Use the [partner already derived](../consequences/Partner.lean) and the [earlier squaring identity](../recursion/Tower.lean).

$$
 Jx=S_{io}(S_{ed}x),\qquad M_x=S_{x,Jx},\qquad
 E(x)=M_xo,\qquad T_x=M_xM_o,\qquad T_x^2=T_{E(x)}.
$$

The partner swaps $o$ with $i$ and $e$ with $d$, and $Jx\ne x$ for every $x$. The exchange $S_{io}$ fixes $o$. Reciprocity gives $S_{ed}o=i$. Consequently

$$
 \boxed{\{o,i\}\xrightarrow{\ E\ }\{o\},\qquad
        \{e,d\}\xrightarrow{\ E\ }\{i\}.}
$$

This is a [table identity](Preserve.lean). Its use as an experiment requires access to $E$ as an input-dependent operation. The expanded term uses $x$ twice. Algebraically knowing the squaring identity alone gives no permission to build this experiment.

### A stronger obstruction for any detector

Assume (B) for this **one** frame after $E$ followed by any fixed $S_{ab}$ with $a\ne b$. It says precisely

$$
 Q(S_{ab}o)\ \Longleftrightarrow\ Q(S_{ab}i).
$$

Choose $a=o,b=i$ to get $Q(o)\leftrightarrow Q(i)$. For any third port $t$, put $a=o,b=S_{it}o$. Reciprocity gives $S_{ab}o=o$ and $S_{ab}i=t$. Thus $Q(o)\leftrightarrow Q(t)$ for every $t$. Conversely a constant detector always works.

**No informative detector survives this requirement.** [Collapse.lean](Collapse.lean) proves the stronger result that even the one-way implication from the second output to the first forces constancy when all such final exchanges are available. Hence the same conclusion holds after the single-occurrence operation in section 1, where just one member of the second pair needs to give a different output.

## 3. Exactly what survives

Suppose the *same* informative test balances the direct comparison in **every** frame. If it rejected two different ports, use them as the first pair. Any third port can appear in the second pair, so it too must be rejected. Therefore every informative balanced test rejects exactly one port. Conversely each such test balances every frame. This derives the form $Q_p$ **conditional on** varying the frame with the detector held fixed.

For a unary transformation $f$ the following conditions are equivalent.

* Every frame remains balanced after $f$ for all direct tests $Q_p$.
* For one informative test balanced in every frame, every frame remains balanced after $f$ and any one final fixed exchange with distinct anchors.
* **$f$ is injective or constant.**

Indeed if $f$ merges distinct $a,b$, compare to $p=f(a)$. Both members of that pair fail. The other pair must fail too, and its first member can be any third port. The converse follows immediately. For the single detector version use the preceding one-way obstruction. The safe maps are closed under composition. [Proofs](Preserve.lean) · [Single detector equivalence](Detector.lean).

This gives a positive result for fixed-anchor words, and also for maps that preserve the entire table. In the single-occurrence language, requiring distinct anchors at every step on a common trial domain also suffices. Away from its skipped diagonal, a varying-anchor step is injective or constant on that domain. The partner example shows why this last conclusion needs the restriction on occurrences.

## 4. What information must a compositional description retain?

A different definition calls two choices equivalent when they agree in **all allowed future experiments**. With a class closed under composition, this is automatically preserved. Prepending a machine simply gives another experiment. The substantive question is which choices still agree. We can answer it without storing all experiments.

### One occurrence of the input

Allow arbitrary port constants. Follow the unique occurrence of the variable through an expression. Count one use each time its current value controls an anchor, $f(x)\mapsto S_{a,f(x)}b$. A fixed exchange $f(x)\mapsto S_{ab}f(x)$ costs zero in this count. This budget measures uses of a particular slot, independent of total running time. A final test asks whether the answer differs from a chosen port. No branching or additional test is allowed.

For finite supports $A,B$, let $A\sim_k B$ mean agreement on all such tests of cost at most $k$, pooled by OR. Then

$$
 \boxed{A\sim_k B\quad\Longleftrightarrow\quad
 A=B\quad\text{or}\quad \min(|A|,|B|)\ge k+2.}
$$

* **Lower bound.** Unless a step is constant, the only collision of $t\mapsto S_{a,t}b$ for $a\ne b$ is $a,b\mapsto b$. The common-anchor law gives injectivity away from $a$. A nonconstant expression loses at most $k$ distinct values on any finite set. No one output can collect more than $k+1$ inputs. [Proof](Fiber.lean).
* **Construction.** Choose $p$ in a nonempty finite set $U$. Start with $f(x)=x$. For each remaining $t$ in $U$ replace $f(x)$ by $S_{f(t),f(x)}p$. Here $f(t)$ is a precomputed constant. The replacement joins $t$ to the inputs giving $p$ and preserves all other distinctions. After $|U|-1$ steps the test fails exactly on $U$. Apply this to the smaller of two different nonempty supports. A direct probe separates the empty support from any nonempty one. [Proof of sharpness](Exact.lean).

In particular, two distinct nonempty supports first separate at cost $\min(|A|,|B|)-1$. At unrestricted finite depth every distinct finite choice separates. Two infinite choices still agree in this single-occurrence language because every nonconstant expression can exclude only finitely many inputs.

For $n$ available input labels in the ambient model, the number of different profiles, including the empty support, is

$$
 \sum_{j=0}^{\min(n,k+1)}\binom nj+\mathbf 1_{n>k+1}.
$$

Each small support is its own class, and all remaining supports share one class when any remain. On the four names the numbers are **6, 12, 16** at costs **0, 1, 2**. At $k=n-2$ for $n\ge2$, all $2^n$ choices are distinct. Their exact fixed-length representation takes $n$ bits, achieved by one membership bit per port. This counts the state needed to describe one arbitrary support. It requires no enumeration of all $2^n$ possibilities. The four named ports are a sample inside the full model.

### Two occurrences of the input

With the total exchange, form

$$
 R_i(x)=S_{x,\,S_{i,\,S_{o,x}i}o}e
 =\begin{cases} d & x=i,\\ e & x\ne i.\end{cases}
$$

The inner value $S_{i,\,S_{o,x}i}o$ returns $x$ except at $i$, where it returns $o$. The last exchange skips in every ordinary case. The table [proves this identity](Local.lean) without a case test in the expression.

For **any one nonconstant detector** $Q$ there exist distinct fixed anchors $a,b$ for which $Q(S_{ab}e)$ is false and $Q(S_{ab}d)$ true. Otherwise the one-way implication in section 2 would force $Q$ to be constant. So, with at most four exchanges and two occurrences of the input, a pooled experiment can ask whether **any selected $i$ belongs to the choice**. This separates even infinite supports, given the ability to name the tested port and choose the constants. Existence of an orientation does not give an algorithm for finding it from an unknown detector. [Proof](Detector.lean).

## 5. Does the signed exchange supply preservation?

The signed records give a second, independent check. Here the earlier [integer records](../duplication/Names.lean) and their operation $H$ are already available. None of these are premises in sections 1–4. At a fixed label $z$, validity of $Q$ means

$$
 Q(a+b)\lor Q(a-b)\quad\Longleftrightarrow\quad Q(z+Ha)\lor Q(z+Hb).
$$

This gives (B) on the four signed marks $x,y,u,v$ in the same order as before. If adding a fixed record before detection is allowed, a single reversible offset breaks it. Use $z=v$ and test positivity of the [earlier count](../reduction/Count.lean), which at this label is $w(a,b,s,t)=(a+b)^2+2s^2$.

| Inputs | $x$ | $y$ | $u$ | $v$ |
|---|---:|---:|---:|---:|
| Original counts | 1 | 1 | 2 | 0 |
| After adding $v-x$ to each | 0 | 0 | 3 | 1 |

All four translated records are nonzero. The first pair now has no possible positive result and the second has one. The calculation uses an offset on raw signed records. Whether it defines an admissible operation on a quotient of records is a separate question.

### Exact criterion at a fixed label

* [Kernels.lean](Kernels.lean) classifies the impossible sets of valid tests. Besides the empty set they are exactly the additive subgroups $N$ containing $z$, closed under $H$, with $2a\in N\Rightarrow a\in N$. The pair law gives closure under sums and differences and cancellation of doubling. Conversely these conditions and $H^2=-2I$ give the pair law. A test modulo three shows why arbitrary integer cancellation cannot be assumed.
* Adding $w$ preserves the original individual equivalence exactly when $w$ lies in every such $N$. Indeed $w$ and $-w$ initially agree, so any allowed translation by $w$ must leave $2w$ equivalent to zero. Cancel doubling. Conversely every such offset fixes each test.
* [AffineWord.lean](AffineWord.lean) proves that expressions using constants, addition, subtraction, $H$ and arbitrary repeated input are precisely $c+na+mHa$ with integers $n,m$. Two individual records agree after all these expressions exactly when their difference lies in every such $N$.
* [AffineChoices.lean](AffineChoices.lean) proves the pooled version for arbitrary supports. The two choices must agree on emptiness, and **each translate $c+N$ must contain both choices in full or neither in full**. Translations alone suffice to check all expressions. Indeed if an expression maps one nonempty choice into $N$, take any member $c$ of that choice. Subtracting its output leaves the linear part acting on differences from $c$. The inverse image of $N$ under that linear part is another subgroup of the stated kind. Its translate through $c$ is exactly the set of inputs the expression sends into $N$.

## Consequence for reconstruction

The exchange axiom constrains the table. It gives no general license to use a varying port as a control while preserving the earlier pooled comparison. If all substitutions are experiments, the two pairs are distinguishable. Requiring their comparison to survive while retaining informative tests restricts which operations can act before detection. In particular, the route from balance to [no unrestricted copying](../duplication/README.md) still needs an operational premise. There is no deduction of a physical restriction on quantum machines from this calculation.

## Replay

The [log](check.txt) includes nine new and seventeen earlier Lean modules. The general proofs have no finite search cutoff. The [small independent examples](verify.py) use exact rational and integer arithmetic and enumerate only tiny samples. The combinatorial profile count follows by counting the classes in the proved equivalence.

From this directory, use Python 3.9 or later. The full replay needs the prebuilt Obelisk v6 checkout with Mathlib at the revision recorded in the log. It compiles into a fresh temporary directory with warnings treated as errors.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS
