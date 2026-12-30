# 02 · Two bounds that remove the quartic root

[Lean source](Chord.lean) · [Axioms](lean.log) · [Pairing theorem](../../geometry/README.md) · [Pole formulas](../../cells/README.md) · [Root issue](../../bulk/README.md)

This is a reduction of the penalty in **each pole**. Bounds on the remaining terms, including the sign losses and kernel values, are still required. Write $s$ for the sum of the four magnitudes, $e_i$ for their elementary symmetric functions, $U\ge V\ge0$ for the two product bounds and $Z=e_4=UV$. Put $b=\sqrt U$. The penalty to be upper bounded is $\Phi=P e_2+g e_3$. Both $P$ and $g$ are held fixed when comparing spectra with the same $s$.

## The chord in the determinant

On the **entire** simplex of four nonnegative magnitudes of sum $s$, any real $P,g,L$ satisfy
$$
\Phi\le LZ+\max\left(0,\frac{Ps^2}4,C_3,C_4-\frac{Ls^4}{256}\right),
\qquad C_3=\frac{Ps^2}3+\frac{gs^3}{27},\quad
C_4=\frac{3Ps^2}8+\frac{gs^3}{16}.
$$
Indeed, choose a maximizer of $\Phi-LZ$ with as few positive entries as possible, using compactness. For two unequal positive entries $x,y$ with the other two entries fixed, the objective is a constant plus a multiple of $xy$ since $x+y$ is fixed. A positive coefficient would allow an improvement by averaging. Otherwise move to a pair containing zero. Both cases contradict the choice. Hence all nonzero entries are equal. Their four possible counts give the formula, also true when $s=0$.

When $P\ge0$ and $2P+gs\ge0$ we have $C_3\ge Ps^2/4\ge0$. The ordering $C_4\ge C_3$ needs the extra check $18P+11gs\ge0$ when $s>0$. For example, $P=s=1,g=-2$ gives a negative slope. The global verifier checks the stronger sign explicitly whenever using the equal-magnitudes bound. The chord itself allows either slope. For $s>0$ use $L=256(C_4-C_3)/s^4$. This gives
$$
 \Phi\le (1-\lambda)C_3+\lambda C_4,\qquad \lambda=256 Z/s^4\in[0,1].
$$
It is sharp at $Z=0$ and at the multiple root $Z=(s/4)^4$. Those two equality cases show no affine majorant in $Z$ can improve it anywhere if one uses only the simplex. The polynomial version, also valid at $s=0$, is
$$
27s^2\Phi\le (9P+gs)s^4+(288P+176gs)Z .
$$
At $s=0$ use $\Phi=0$ directly. For boxes meeting $s=0$ one may use the maximum formula with a **constant** $L$, so there is no division by a small number. The $LZ$ term can share the derivative bounds for the determinant constraint. The choice of $L$ need only be checked by substituting it into the displayed inequalities.

[Chord.lean](Chord.lean) proves the polynomial version independently. Sort the entries as $x+d,y+d,z+d,d$ with $x\ge y\ge z\ge0$. Here $d$ denotes the minimum magnitude, unrelated to the shape coordinate. The right minus left side is the sum of
$$
 (2P+gs)(s^4-27s e_3+176Z),\qquad
 P(7s^4-27s^2 e_2+54s e_3-64Z).
$$
The two factors in parentheses are nonnegative by explicit decompositions into squares and the three-variable Schur inequality, itself proved by factorization. Thus no quartic solver or limiting assumption enters this estimate.

## A sharper bound above the cap threshold

Assume $P>0$ and $2P+gs\ge0$. Let $b>0$ and
$$
       s\ge 3b+V/b. \tag{1}
$$
The maximum in the relaxed pairing problem is attained at the top products $U,V$, even when the unconstrained top vertex is infeasible. Hence **for every** $\eta\ge0$,
$$
 \Phi\le P(s^2/4+U+V)+g(U+V)s/2
        +\frac{(g(U-V)-\eta)^2}{4P}-\frac{\eta}{2}(4b-s).
 \tag{2}
$$
The minimizing $\eta$ is $\max(0,P(4b-s)+g(U-V))$. A constant $\eta$ works on a whole box. A lower bound on $b$ suffices on the right of (2). The term with $1/P$ can instead be cleared by multiplication by $4P$. The choice $\eta=0$ recovers the usual free upper bound, valid without (1).

**Proof.** Write $p=r^2\ge p'$ for the products with $pp'=Z$ and $Z^{1/4}\le r\le b$. For $Z=0$ put $p'=0$ including at $r=0$. Write $a,s-a$ for the associated pair sums. Relax the constraints to $a\ge2r$, discarding the second sum constraint. The penalty at fixed $r$ is
$$
 P(a(s-a)+p+p')+g(p(s-a)+p'a).
$$
The free vertex is $a_*=s/2-g(p-p')/(2P)$. Its value increases weakly with $r$ because $p+p'$ and $(p-p')^2$ do, and $P+gs/2\ge0$. If this vertex is feasible at $b$, it gives the answer. Otherwise move any feasible vertex to the last feasible $r$, which exists by compactness and satisfies $a_*=2r$ by continuity. Thus it remains to maximize the penalty at $a=2r$.

For $r>0$ that doubled expression has derivative
$$
 2(P+gr)(s-3r-Z/r^3).
$$
On the given interval $3r+Z/r^3$ is nondecreasing and its value at $b$ is $3b+V/b$. Also $r\le s/3$ by (1), so $P+gr>0$. The doubled penalty is nondecreasing up to $b$, with continuity at zero if needed. At the top products add $\eta(a-2b)\ge0$ before maximizing over all $a$. Completing the square proves (2), as verified in Lean by `ResidualChord.cap`. If $b=0$ then $p=p'=0$ and the free bound suffices.

Together, the chord for $s\le 3b+V/b$ and (2) for $s\ge 3b+V/b$ cover every positive $b$, with both valid at the interface. One can test the threshold without radicals by comparing $s^2U$ to $(3U+V)^2$. No feasibility test for a rounded vertex and no choice between nearby roots is needed. This does not guarantee the resulting scalar lower bounds have the required sign for the kernel on every box.

## Replay

Run `lake env lean -j1 /absolute/path/to/Chord.lean` from Mathlib v4.36.0. The log records all printed axioms. The maximizer arguments and derivative sign proof are analytic. The formalized parts are the polynomial inequalities on sorted magnitudes and the square completion for fixed top products.

## Exact test separating the bounds

Take $w=1/2$, $m=d=0$ on both sides, identical normalized matrices with spectrum $((1+\sqrt7)/4,1/2,0,(1-\sqrt7)/4)$. These matrices have trace one and squared Hilbert–Schmidt norm $5/4$. Here $s=5/4$, $b=3/8$, $V=0$, $\xi=3/8$ and $s>3b$. At the positive pole the sign coefficients are positive and the absolute $R$ estimate is attained. The slack obtained using the chord alone is less than $-1/200$, while using just the free bound gives less than $-3/125$. In contrast (2) with **fixed** $\eta=3/8$ certifies slack greater than $1/500$. Thus even the minimum of the chord and free penalty upper bounds is insufficient. This is a failure of the relaxation on a genuine pair where the desired comparison holds.

[example.py](example.py) evaluates the pinned kernel at this example by rational intervals, bracketing $\sqrt 2$ by integer square root and explicit squared inequalities. Run `python3 example.py /path/to/eleven/kernel_all.json` for the [exact outputs](example.log).
