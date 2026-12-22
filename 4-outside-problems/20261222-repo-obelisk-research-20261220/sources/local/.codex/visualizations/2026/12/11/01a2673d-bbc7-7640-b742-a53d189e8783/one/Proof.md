# One symmetry, two memory costs

**Obelisk · 11 December 2026**  
[Standalone Lean proof](OneAxiom.lean) · [Checked statements](verification.log) · [Replay script](replay.py)

A machine can choose one address at random and carry only the symbol at that address. A state required to obey all the observed affine identities has to answer for every address at once. We can derive the exact difference from **one symmetry of the preparation** in a specified experiment.

## 1. State the axiom

Use $h\ge 1$ addresses and $b\ge 2$ symbols. Each index starts at zero and wraps cyclically. Let $e_{i,a}$ be the unit vector for label $(i,a)$. Call $S=\{e_{i,0}:0\le i<h\}$ the blank alternatives. Start with an arbitrary real array $p\in\mathbb R^{hb}$.

**Axiom. Every reversible affine change of coordinates that permutes the blank alternatives leaves the preparation unchanged.**

$$
\boxed{T(S)=S\ \Longrightarrow\ T(p)=p\qquad
       \text{for every affine bijection }T.}
$$

There is no input condition on the signs, total or support of $p$. The affine maps are changes of description. They need not be physical channels. Section 4 reduces the entire symmetry test to **one explicit equation** with integer coefficients.

**The experiment.** The gate $A$ sends $(i,a)$ to $(i-1,a)$. The gate $B$ advances the symbol by one in address zero and fixes every other label. The sole binary probe reads the coordinate $(0,0)$. With matrices acting rightmost first, $f(w)=(P_w p)_{0,0}$ is the signal. Here $P_w$ is the product of the specified permutations. These choices define the problem.

**The theorem.** There is exactly one preparation obeying the axiom. It gives a valid probability for every word, and the two exact minimum state counts are

$$
\boxed{n=hb,\qquad m=b^h.}
$$

The first minimum allows any finite classical machine with one initial distribution, two fixed stochastic gates and one terminal binary probe. For the second minimum, require the future probabilities of each individual hidden state to lie in the affine hull of the observed future probabilities. In particular, every affine equality shared by all observed histories also holds in each such state. Both minima permit arbitrary stochastic transitions, including irreversible ones.

## 2. Derive the preparation

For each coordinate outside the blank alternatives, reversing the sign of that coordinate fixes $S$ pointwise. The axiom makes this coordinate of $p$ zero. Swapping any two blank coordinates makes their weights equal. Call the common value $q$.

Let $s(x)=\sum_i x_{i,0}$. The transformation

$$
x\longmapsto x+2(1-s(x))e_{0,0}
$$

fixes each blank and is its own inverse, because it takes $s$ to $2-s$. Invariance forces $s(p)=1$. Consequently $hq=1$, and

$$
p=\frac1h\sum_i e_{i,0}.
$$

Conversely this average is fixed by any affine transformation permuting the blanks. This proves uniqueness, existence and positivity. The mixture is forced once the blank alternatives and affine symmetry are specified.

## 3. Prove both minima

After any history the distribution has weight $1/h$ at one symbol in each address. Write the resulting assignment as $x=(x_0,\ldots,x_{h-1})$. To set any symbol, rotate its address to zero, advance, and rotate back. All $b^h$ strings occur. Every label can also be moved to the detector by a continuation. Since the gates are permutations the resulting table of yes probabilities is

$$
M_{x,(i,a)}=\frac1h\,\mathbf 1\{x_i=a\}.
$$

**Hidden states.** The machine on pairs $(i,a)$ gives $n\le hb$. For the converse, split any competing machine between the preparation history and the future test. Then

$$
M_{x,j}=\sum_{k=1}^n L_{x,k}R_{k,j},
$$

where $L$ is the hidden distribution after that history, and $R$ gives test probabilities from each hidden state. Both are nonnegative.

For every column $(i,a)$ select its positive entry in the row

$$
x^{i,a}_r=\begin{cases}
a+1\pmod b & r<i,\\
a & r\ge i.
\end{cases}
$$

No single hidden state can contribute positively to two selected entries. It would also contribute positively to both crossed entries. For the same address this demands two distinct symbols at once. For two addresses $i<j$ with selected symbols $a,d$, both crosses would require $a=d$ and $d+1=a\bmod b$. Either way there is a contradiction. The $hb$ selected entries force $n\ge hb$.

**States obeying the observed identities.** For each history $v$, its future is the function $f_v(u)=f(uv)$. The table uses one test word $u_{i,a}$ per column. Every observed future satisfies

$$
\sum_{a=0}^{b-1} f_v(u_{i,a})=\frac1h
\qquad\text{for each address }i.
$$

Each state in the affine hull inherits these identities. If hidden state $k$ contributes positive mass to row $x$, nonnegativity forces $R_{k,(i,a)}=0$ for every $a\ne x_i$. The sum rule forces $R_{k,(i,x_i)}=1/h$ at every address. A state used by $x$ therefore cannot be used by any other string. All $b^h$ strings require separate states.

The matching machine stores the string, rotates its entries under $A$, advances its first entry under $B$ and answers yes with probability $1/h$ if its first entry is zero, and zero otherwise. Each state is an actual history. Hence $m=b^h$.

**The step that costs exponentially many states is imposing an observed sum rule separately inside every hidden state.** In the cheaper machine the same sum is one for the occupied address and zero for all others. Its average is exactly $1/h$ at every address.

## 4. Reduce the axiom to one equation

The following single reversible affine map $U$ uses no averaging coefficient.

$$
(Ux)_{i,a}=
\begin{cases}
-x_{i,a} & a\ne0,\\
x_{i+1,0}+2\mathbf1\{i=0\}\bigl(1-\sum_j x_{j,0}\bigr) & a=0.
\end{cases}
$$

It cycles the blank alternatives. It is invertible because the output blank sum is $2-s(x)$, which determines the input sum. Undo the correction, invert the rotation and reverse the off-blank signs. A fixed point has zero off-blank coordinates, blank sum one and equal blank coordinates. Thus

$$
\boxed{ U p=p\quad\Longleftrightarrow\quad
       p\text{ obeys the symmetry axiom}. }
$$

The single equation is the only model premise in the Lean theorem [One.single_equation](OneAxiom.lean#L729). The map $U$ is a test of the preparation. The only operations repeatedly applied in the experiment are $A$ and $B$.

## 5. Scope and verification

For $h=10$ and $b=3$, the theorem yields **30 hidden states and 59,049 states constrained to the affine hull**. These are counts of classical states. They do not count bits, energy, or Hilbert-space dimension.

An existence theorem is even simpler to state. In ordinary mathematics this family can be constructed with no additional physical postulate. The axiom answers the stronger question of which preparation is forced by the stated symmetry. It does not determine the available controls. Keep the same preparation and probe, replace the symbol advance by the inverse block rotation, and the reading is constantly $1/h$. Both minima are then one. Lean verifies this control as well.

| Lean declaration | What it verifies |
|---|---|
| [One.Symmetry](OneAxiom.lean#L792) | The reversible affine symmetry condition |
| [One.unique_symmetry](OneAxiom.lean#L856) | Existence and uniqueness |
| [One.symmetry_iff](OneAxiom.lean#L818) | Equivalence with one fixed-point equation |
| [One.Cost](OneAxiom.lean#L277) | Both upper bounds and both universal lower bounds |
| [One.separation](OneAxiom.lean#L835) | The full theorem under symmetry |
| [One.example30](OneAxiom.lean#L861) | The exact numerical example |
| [One.existence and One.control_cost](OneAxiom.lean#L870) | Unconditional construction and the constant control experiment |

The standalone proof uses Lean 4.36.0 with Mathlib. The [clean replay](verification.log) verifies 25 axiom reports with warnings treated as errors. There is no new Lean axiom declaration. The model axiom is an explicit hypothesis of a theorem. The sole foundational dependencies reported are propositional extensionality, classical choice and quotient soundness.
