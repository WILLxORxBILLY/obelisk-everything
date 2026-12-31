# From single-coordinate exchange to the joint return

[Lean proofs](Exchange.lean) · [Replay](replay.sh) · [Axiom checks](lean.log)

## 1. Exactly what is forced

Let $F$ be a nonzero signed integer table on a finite set of inputs. Write $N(x)=\sum_i x_i^2$, $L(x)=\sum_i F_i x_i$ and $D=N(F)$. For a real charge $q$ assume

* $0\le q(x)\le N(x)$ on every integer table and $q(F)=D$.
* $\sum_i q(e_i)\le1$ on the coordinate letters.
* For every table $x$ and each coordinate letter, $q(x+e_i)+q(x-e_i)=2q(x)+2q(e_i)$.

Then `table_budget` proves $D q(x)=L(x)^2$ on every input. In particular the budget must be tight. These conditions are also necessary for this formula by expansion and ordinary Cauchy–Schwarz. For separately pooled outputs $x_j$, adding the forced charges and normalizing by the positive whole gives
$$
       \frac{\sum_j L(x_j)^2}{D\sum_j N(x_j)}.
$$
If the table indices are pairs, the same proof covers a joint comparison by taking the index set to be the product. The inputs are signed counts with unrestricted integer addition. The result invokes no continuity, real amplitudes or quantum channels. Its hypotheses still require the indicated tests on the stated domain.

## 2. Why generator shifts suffice

In an additive commutative group call $a$ a valid shift when the third condition holds with $a$ replacing $e_i$. For any nonnegative $q$ with $q(0)=0$, `closure` proves that a generating set of valid shifts makes every shift valid. Here is the key argument.

Write $R_x(d)=q(x+d)+q(x-d)-2q(x)$. A valid shift $a$ is valid also for the function $R_x$ of $d$ by substitution. The same function, viewed instead as a function of $x$, has zero second difference along $a$. For two valid shifts $a,b$, the recurrence on each line gives
$$
  R_x(n(a+b))=n^2 R_x(a+b).
$$
Indeed for any charge $r$ with these two valid shifts and $r(0)=0$, expand $r(na+nb)$ first along $b$ and then expand $r(na+b)$ along $a$. This is `Shift.diag`. The left side is bounded below by $-2q(x)$ for all natural $n$, forcing $R_x(a+b)\ge0$.

A nonnegative function $h$ of zero second difference along a generator is constant along it. The finite estimate `Flat.strip` is
$$
 n|h(x+a)-h(x)|\le h(x)
$$
when the two endpoints at $\pm n$ are nonnegative. Apply it for all $n$ to $h(x)=R_x(a+b)$. This gives constancy on the generated group. Evaluation at zero gives $2q(a+b)$, since $q(a+b)=q(-a-b)$ follows by the two shift equations. Thus sums are valid. Negatives and zero are immediate. This argument explains where arbitrarily long strips enter the proof.

## 3. What the budget excludes

The complementary charge $N-q$ vanishes at $F$. Its exchange identity along $F$ and nonnegativity give translation invariance along $F$. Apply this to $Dx$ and $Dx-L(x)F$. The theorem `residual` gives the exact slack
$$
           D^2 q(x)-D L(x)^2=q(Dx-L(x)F)\ge0 .
$$
On summing over the letters the left side is nonpositive by the budget. Each residual must vanish separately. The residual directions for general $x$ are integer combinations of those for letters. A zero-charge direction preserves every value by translation, so all those combinations also have zero charge. This proves the result.

The alternative `rank_generators` requires only $q\ge0$, $q(0)=0$, generator exchange, $q(F)=D=L(F)>0$ for an integer additive reading $L$, and zero charge on the letter residuals. The more general theorem does not require a whole $N$ or any budget. The explicit converse charge is checked in `sharp`.

The formal proof uses Lean 4.36.0 and the Mathlib revision printed in the log. Run `bash replay.sh` here with `MATHLIB` set to that prepared checkout. It builds in scratch with warnings treated as errors and reports the axiom dependencies.
