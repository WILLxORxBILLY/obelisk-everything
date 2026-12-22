# A representation of the projective system from one exchange

**Scope correction.** This note works with the additional assumptions of System P. The step identifying a coordinate length with the setpoint label is a choice in P4. Obelisk’s locked primitives require no metric. See the [order-only setpoint reduction](exact/README.md) and [the history of the metric wording](exact/HISTORY.md).

Take one nonempty type $B$ and one unary operator $s$ on it. The entire primitive law is

$$
\boxed{\displaystyle \forall x,y\in B,\qquad s(x)=y\ \Longleftrightarrow\ x\ne y.}
$$

**Each thing has exactly one other.** Pick any $a$. Then $s(a)\ne a$, every element different from $a$ equals $s(a)$, and $s(s(a))=a$. Thus $B$ has exactly two elements. Either can be called $a$. The law specifies no preferred one.

There are two results here. The first is an equivalence between this law and a four-move experiment using only equality and $s$. The second reconstructs [Obelisk P1–P6](../chatgpt-intake/THEORY.md#L37-L55) by taking finite strings, signed counts, linear combinations and sums of outer products. Those constructions specify how we read the two alternatives. The law alone does not select that reading.

## The four moves

Write two entries $(b,t)$, each of type $B$. Call the first the position and the second the mark. Three abbreviations describe uses of the same operation.

| Move | What it does |
|---|---|
| $X$ | Apply $s$ to the position. |
| $Z_a$ | Apply $s$ to the mark exactly when the position differs from $a$. |
| $N$ | Apply $s$ to the mark. |

Starting with $(a,a)$ and writing $a'=s(a)$, perform $Z_a,X,Z_a,X$ in that order.

$$
(a,a)\ \xrightarrow{Z_a}\ (a,a)\ \xrightarrow{X}\ (a',a)
\ \xrightarrow{Z_a}\ (a',a')\ \xrightarrow{X}\ (a,a').
$$

**The position comes back. The mark is reversed.** This holds at every starting pair. Exactly one of the two positions visited differs from $a$. Consequently

$$
XZ_a=N Z_aX,\qquad (XZ_a)^2=N,\qquad Np\ne p.
$$

The converse is exact. Suppose the last two statements hold for every reference $a$ and pair $p$. The first coordinate gives $s^2=1$ and the changed mark excludes fixed points. If both $b$ and $s(b)$ differed from $a$, the mark would flip twice and return. Thus $b\ne a$ forces $s(b)=a$, recovering the single law. [Lean proof](Other.lean#L173-L208)

Why use this conditional move? There are only four reversible moves that leave the first entry fixed. At either position one can keep or reverse the mark. The four are $1,N,Z_a,NZ_a$. Ignoring a simultaneous reversal leaves exactly one nonidentity choice. Reversing the label $a$ replaces $Z_a$ with $NZ_a$. More generally any permutation preserving the partition into positions either fixes or exchanges those positions, giving eight moves in total. [Classification](Other.lean#L120-L171)

## How the four distinctions arise

Read $(b,a)$ as $e_b$ and $(b,s(a))$ as $-e_b$. Extend by addition. The same moves act on the two rational amplitudes as

$$
X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
Z_a=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\quad N=-I.
$$

Thus $XZ_a=-Z_aX$. Conversely, for an arbitrary set map $s$, write $Xf(b)=f(s(b))$ and $Z_af(b)=\epsilon_a(b)f(b)$ with $\epsilon_a(b)=1$ at $a$ and $-1$ elsewhere. Anticommutation for every $a$, tested just on $f=1$, gives $\epsilon_a(s(b))=-\epsilon_a(b)$. This is exactly the single law. Every amplitude difference $f-Xf$ is a multiple of this same contrast. [Two directions](Other.lean#L83-L112) · [Action on signed pairs](Other.lean#L211-L233)

The four distinctions are the two position lines and the two eigenlines of exchange. In [the project's convention](../chatgpt-intake/core/ObeliskV6/Forms/HarmonicQuadruple.lean#L7-L25) they are

| Distinction | Line | Meaning in the construction |
|---|---|---|
| is | $[0:1]$ | Second position |
| is not | $[1:0]$ | First position |
| both | $[1:1]$ | Sum |
| neither | $[-1:1]$ | Difference |

All six pairwise inequalities hold. The cross-ratio is $-1$. Each exchange fixes the other pair of lines. Changing the label affects the signs and names, leaving the projective configuration intact. [P1 and P2](Other.lean#L235-L274)

## What counts as a state

Write $J=XZ_a$. The loop gives $J^2=-I$. The rational matrices commuting with $J$ are exactly $uI+vJ$, with multiplication of Gaussian rationals and transpose acting by conjugation. Use a separate copy on the **coefficients** of both positions. This makes $i$ commute with the position operators, giving $Y=iXZ_a$. Using the original position matrix $J$ itself as the scalar would instead give $J^2=-I$ for $Y$. [P5](Scalar.lean#L16-L96)

For finite columns $v_j$ of two amplitudes, define a record by $M=\sum_j v_jv_j^\dagger$. Its quadratic readings are sums of squares. Every positive semidefinite rational or Gaussian-rational form has such a record. For

$$
M=\begin{pmatrix}a&\bar b\\b&d\end{pmatrix},\qquad a>0,
\qquad
M=\frac{1}{a}\binom{a}{b}\binom{a}{b}^{\!\dagger}
+\left(d-\frac{|b|^2}{a}\right)e_2 e_2^\dagger.
$$

If $a=0$, positivity forces $b=0$. A nonnegative weight $p/q$ can always be written as $pq$ copies of $(1/q)^2$ for integers $p\ge0,q>0$. Thus unweighted finite records suffice. Normalizing a nonzero record by its trace gives exactly the states of P3. [Gram equivalences](Gram.lean#L45-L132)

The [string encoding](Counts.lean#L19-L84) uses the first letter for the sign. Each following $a$ increments the numerator from zero and each $s(a)$ increments the denominator from one. Every rational occurs. Four strings supply the real and imaginary components of two amplitudes. A finite list of these columns gives exactly

$$
M(t,x,y,z)=\frac12\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix},
\qquad t\ge0,\quad x^2+y^2+z^2\le t^2.
$$

Here $t$ is the trace. Setting $t=1$ gives the state ball. Real amplitudes give its $y=0$ section. The finite lists, their arithmetic and the rule for forming records are part of the interpretation. [Image theorem](Counts.lean#L86-L97)

## The boundary as a removal test

A matrix fixed under conjugation by both $X$ and $Z_a$ must be diagonal with equal diagonal entries. The invariant share of trace $h$ is uniquely $hI/2$. Write $\omega=I/2$. Ask whether removing that share from a trace-one candidate leaves another record. This fixes the meaning of $h$ without presupposing a radius.

$$
D=\rho-h\omega=M(1-h,x,y,z),\qquad
4\det D=(1-h)^2-x^2-y^2-z^2.
$$

For $0\le h<1$ the test gives both fields and their interface.

| What remains | Obelisk predicate | $4\det D$ |
|---|---|---|
| A record permitting a further positive invariant subtraction | Interior | Positive |
| A record permitting no further positive invariant subtraction | Lateral boundary $\Gamma_0$ | Zero |
| No record | Strict exterior | Negative |

The exterior sites include the lateral boundary. A site is a cell exactly when the original trace-one candidate is itself a record. At $h=1$ the only attainable remainder is zero, the apex $A$. If $t>0$ and $u=x^2+y^2+z^2<t^2$, removing an extra trace $(t^2-u)/(2t)$ still leaves a record. This proves the boundary criterion even when $u$ has no rational square root. [P4 and the invariant share](Other.lean#L275-L325) · [Cells and exact boundary](Counts.lean#L98-L180)

Writing $r=\sqrt{u}$ recovers the two setpoints $h_{\max}=1-r$ and $r_{\mathrm{level}}=1-h$. For rational data with irrational $r$, the vertical threshold is a supremum over rational shares. The [project's rational coordinate reading](../chatgpt-intake/core/ObeliskV6/Bridges/FormBoundary.lean#L90-L98) requires a rational $r$ for an actual coordinate point.

### A calculation with all three contrasts

Let $v=(2,1+i)^T$. Combine its outer product with three copies of the identity and normalize.

$$
\rho=\frac{vv^\dagger+3I}{12}
=\frac1{12}\begin{pmatrix}7&2-2i\\2+2i&5\end{pmatrix},
\quad (x,y,z)=\left(\tfrac13,\tfrac13,\tfrac16\right).
$$

At $h=0$ this is an interior state. Removing $h=1/2$ leaves $vv^\dagger/12$, a rank-one record. Removing $h=3/4$ gives $4\det D=-3/16$, strictly outside. [Checked example](Counts.lean#L181-L186)

## Composition

Use all amplitudes on strings of length $n$, $V_n=K^{B^n}$. Concatenation takes pairs of basis strings bijectively to longer strings, so $V_m\otimes_K V_n\cong V_{m+n}$. The local actions intertwine on the entire tensor product. $X$ and $Z$ anticommute at the same position and commute at different positions. In normal order the accumulated sign for two words is

$$
(X^a Z^b)(X^c Z^d)=(-1)^{b\cdot c}X^{a\oplus c}Z^{b\oplus d}.
$$

This is P6 for the choice of unrestricted amplitudes on ordered strings. [Word multiplication](Words.lean#L86-L136) · [Tensor equivalence and compatibility](Words.lean#L154-L191)

## Exactly what is reduced

The single law and the finite loop imply each other. The P1–P6 reconstruction uses ordinary background mathematics. Iteration of $s$ on a single bare element produces only that element and its other. Every fixed finite power of $B$ is finite, so no fixed-arity first-order quotient of it can contain even the rational amplitudes. Unbounded lists and the rule for reading them do real work.

A [checked control](Counts.lean#L188-L201) exchanges two disjoint pairs. The same string encoding still gives the entire cone using one pair. Starting the loop on the other pair reverses the mark twice, returning it unchanged. The cone alone therefore cannot recover the axiom. The distinguishing test is the loop for **every** reference and starting pair.

This reduction addresses the mathematical system P1–P6. Energy orientation, physical interpretations, identification with a particular fusion system and dynamics remain separate inputs. No change to the locked project definitions was made.

## Verification

[Lean 4.36.0 log with file hashes](verification.log) · [Run script](check.sh) · [One-sentence characterization](Counts.lean#L202-L215)

From the workspace root, run `./one-law/check.sh`. A different built Obelisk v6 checkout can be passed as its first argument. The script compiles the five files against the existing Obelisk and Mathlib libraries in a temporary directory with warnings as errors. The printed theorem dependencies use only the usual Lean foundations. The law is a hypothesis, with an explicit model. [Sentence and nonemptiness](Other.lean#L14-L53) also gives a single formula for logics allowing an empty type.
