from pathlib import Path
p=Path("A-Theorem.tex")
s=p.read_text()
def change(before, after):
    global s
    assert before in s, before
    s=s.replace(before,after)
change(r'''\newcommand{\R}{\mathbb R}
\newcommand{\Q}{\mathbb Q}
''','')
change(r'''\newcommand{\col}[2]{\binom{#1}{#2}}
''','')
change(r'''keep a record. They lead to a question about memory. How much
can we keep if we may compare two letters for equality but may
never ask which letter is which?''',r'''keep a record. We then ask how much memory it takes to answer
questions unchanged by renaming the points, and what it costs to
add a single question that uses a name.''')
change('For sharpness take $a','For sharpness on $B=\\{a,b,c\\}$ take $a')
change(r'''The restriction to three concerns the size of each sample. The
inequality must hold for \emph{every} such sample, even when $B$
is infinite. No finiteness or reversibility of $s$ was assumed.''',r'''The number three bounds the size of each sample. We require
\eqref{eq:disk} for \emph{every} such sample. The set $B$ may be infinite
and the map $s$ need not be reversible at the outset.''')
change('What does the exchange do twice? On a single point it does nothing.\nOn a pair we can let the first point decide whether to change the\nsecond. Then the first can come back while the second remembers\nthat it left.',r'''Twice exchanging a point restores it. If we let the point decide
whether to change a second entry, the first can come back while
the second remembers that it left.''')
change(r'''Assume \eqref{eq:exchange}. We now ask for additive records in
which opposite readings cancel. Form the free abelian group on''',r'''Assume \eqref{eq:exchange}. How much choice was there in $M$?
A permutation leaving the first entry alone can flip the second
independently over $a$ and $b$. This gives precisely $\id,F,M,FM$.
Up to a common flip, $M$ is the only move that depends on the
first entry.

Now require additive records in which opposite readings cancel.
Form the free abelian group on''')
change('There is also very little freedom in how to measure these records.\nAny symmetric bilinear form preserved by $Z$ has zero off-diagonal\nentries. Invariance under $X$ makes the diagonal entries equal.\nThus a positive definite pairing, once requested, is unique up to\nscale. We give either generator squared length one.',r'''A real symmetric bilinear form preserved by $Z$ is diagonal.
Invariance under $X$ makes its diagonal entries equal. A positive
definite pairing is therefore unique up to scale. Give each generator
squared length one.''')
change('Allow rational multiples of records. A direction $[p{:}q]$ is a','Allow rational multiples of records. Write $[p{:}q]$ for a')
change(r'''is represented by a diagonal matrix, hence has the form $w\mapsto kw$. A nonidentity involution of this form
has $k=-1$. Thus once the third point is $1$, the fourth must be
$-1$.''',r'''acts by $w\mapsto kw$, since its matrix is diagonal. If it exchanges
$1$ with a fourth point, then $k^2=1$ and $k\ne1$. This forces the
fourth point to be $-1$.''')
change(r'''The two operations
commute on directions because a common sign disappears there.''',r'''The directions are harmonic. On them $X$ and $Z$ commute
because a common sign disappears.''')
change(r'''Thus the disk inequality in \eqref{eq:disk} can be recovered from
the exchange by squaring a sum. Conversely even the indicated
uniform choices recover the exchange from that inequality.''',r'''We have recovered the disk inequality by squaring a sum. In
the reverse direction, Theorem~\ref{thm:return} needs only the
uniform weights on at most three points.''')
change('give $x_f^2+z_f^2\\ge 5/4$. This is sharp.',r'''can be chosen with $x_f^2+z_f^2\ge 5/4$. This is sharp.''')
change('Both inequalities are equalities at','They are simultaneously sharp at')
change(r'''A single real column gives a point on the circle. To describe several
records whose individual identities we have lost, we add their outer
products. This choice retains the sum of the squared readings in
every direction, since $w^T(\sum_j v_jv_j^T)w=\sum_j(w^Tv_j)^2$.''',r'''A real unit column gives a point on the circle. To combine records
we retain the sum of their squared readings in each direction. The
symmetric matrix storing these sums is uniquely determined, since
\[
 w^T\!\left(\sum_j v_jv_j^T\right)w=\sum_j(w^Tv_j)^2
\]
and evaluating at $e_a,e_b,e_a+e_b$ recovers its three entries.''')
change('A general Hermitian matrix has the form','A Hermitian two-by-two matrix has the form')
change('For real symmetric matrices take $y=0$. Write $r=\\sqrt{x^2+y^2+z^2}$.','Here $t,x,y,z$ are real. In the real symmetric case $y=0$. Write\n$r=\\sqrt{x^2+y^2+z^2}$.')
change(r'''A finite sum $\sum_j v_jv_j^*$ equals $G$ for some
columns if and only if $t\ge r$. This holds also for rational entries
with rational columns, and for Gaussian rational entries with Gaussian
rational columns.''',r'''The matrix $G$ is a finite sum $\sum_j v_jv_j^*$ if
and only if $t\ge r$. When the entries lie in $\mathbb Q$ or
$\mathbb Q(i)$, the columns can be taken over the same field.''')
change(r'''The eigenvalues are $(t\pm r)/2$, so positivity is necessary and
equivalent to $t\ge r$. For sufficiency, write the diagonal as $A,D$''',r'''Every such sum is positive semidefinite. The eigenvalues of $G$
are $(t\pm r)/2$, so this requires $t\ge r$. Conversely assume this
inequality. Write the diagonal as $A,D$''')
change(r'''Both weights are nonnegative. If $A=0$, positivity gives $w=0$ and
only $D e_b e_b^*$ remains. A real weight can be absorbed by taking''',r'''Since $AD-|w|^2=\det G\ge0$, both weights are nonnegative.
If $A=0$, we get $w=0$ and only $D e_b e_b^*$ remains.
A nonnegative real weight can be absorbed by taking''')
change(r'''Conjugation by $Z$
eliminates off-diagonal entries of any fixed matrix, and invariance
under $X$ equalizes the diagonal. Their unique common invariant
state of trace one is therefore $\omega=I/2$.''',r'''A matrix fixed by
conjugation by $Z$ is diagonal. Invariance under $X$ makes the
diagonal entries equal. The unique state of trace one fixed by
both is $\omega=I/2$.''')
change(r'''In the language of Obelisk, below $h=1$ the interior, the boundary
$\Gamma_0$ and the strict exterior correspond respectively to a
positive definite, rank-one and indefinite remainder. At $h=1,r=0$
the remainder vanishes. In a fixed meridian the two projections
onto the boundary are $(1-h,h)$ and $(r,1-r)$, in $(r,h)$ coordinates.
An exterior site $r\ge 1-h$ below the apex with $0\le h<1$ has both
projections on the finite boundary exactly when $r\le1$. These
are the cells. This last bound is the positivity of $\rho$ itself.''',r'''To see the two fields of Obelisk, let the radius $r$ vary freely,
temporarily allowing even trace-one matrices outside the state
space. For $0\le h<1$ the eigenvalues $(1-h\pm r)/2$ give
\[
\begin{array}{rcll}
 r&<&1-h & \text{interior, positive definite},\\
 r&=&1-h & \text{boundary }\Gamma_0\text{, rank one},\\
 r&>&1-h & \text{strict exterior, indefinite}.
\end{array}
\]
At the apex $r=0,h=1$ the remainder vanishes. In any fixed radial
direction an exterior site $r\ge1-h$ has two projections onto the
line $r+h=1$. Holding height fixed gives $(1-h,h)$ and holding
radius fixed gives $(r,1-r)$. Both lie on the finite segment with
$0\le h\le1$ exactly when $r\le1$. This is the additional condition
for an exterior site to be a \emph{cell}. It says precisely that
$\rho$ itself is positive semidefinite.''')
change('On a string of $n\\ge1$ letters\nwe can ask whether two positions agree without choosing a name\nfor either letter.',r'''We can ask whether two positions in a string agree without
choosing a name for either letter.''')
change('We now use the finite-dimensional quantum model. Take all complex\namplitudes on $B^n$.',r'''We now use the finite-dimensional quantum model. For $n\ge1$
take all complex amplitudes on $B^n$.''')
change('All input states are allowed.','All input states $\\sigma$ are allowed, meaning all positive semidefinite\nmatrices of trace one.')
change('Keep the following sharp questions exact, with just one chosen\nafter storage. Subscripts specify positions.',r'''We require one memory to preserve the following sharp questions.
We choose which one to ask after storage. Subscripts name positions.''')
change(r'''agreement. All commute with the simultaneous change of names
$R=X_1\cdots X_n$. Let $\Pi_\pm=(I\pm R)/2$.''',r'''agreement. Swapping the two names changes every $Z_i$ to $-Z_i$,
leaving $Z_iZ_j$ unchanged. All the questions therefore commute
with the simultaneous exchange $R=X_1\cdots X_n$. Write
$\Pi_\pm=(I\pm R)/2$.''')
change('These questions generate precisely the algebra of all','These questions generate the unital complex algebra of all')
change(r'''eigenspaces of $R$. Each contains half the strings.\fin''',r'''eigenspaces of $R$, since $R|t\rangle=(-1)^{\sum t_i}|t\rangle$.
Each contains half the strings.\fin

For instance, at $n=2$ the two blocks have bases $00,11$ and
$01,10$ in the exchange eigenbasis. The comparison $Q_{12}$
couples the two vectors within each block. In contrast, $Z_1$
flips just the first bit and connects the blocks.'''.replace('In contrast, $Z_1$', '$Z_1$'))
change(r'''$\sum_{j,\ell} K_{j\ell}^*K_{j\ell}=I$. A choice of memory effects
$F_j$ produces the input effect''',r'''$\sum_{j,\ell} K_{j\ell}^*K_{j\ell}=I$. The unnormalized output
for label $j$ is $\sum_\ell K_{j\ell}\sigma K_{j\ell}^*$.
For each question we may choose different memory effects
$0\le F_j\le I$. Their yes probability is $\tr(\sigma D)$, where''')
change('We count $\\max_j d_j$ as the quantum dimension. The worst error\nin a yes probability is $\\|E-D\\|_{\\op}$, by taking an eigenvector\nof the Hermitian difference with largest absolute eigenvalue.',r'''Our quantum dimension is $\max_j d_j$ and the total dimension
is $\sum_j d_j$. The worst error over inputs for a question $E$ is
$\|E-D\|_{\op}$, attained on an eigenvector for an eigenvalue of
largest absolute value.''')
change('$2^{n-1}$. At any dimension from $2^{n-1}$ through $2^n-1$, the\nleast possible worst error on one further effect $E$, keeping the\noriginal questions exact, is',r'''$2^{n-1}$, and the least total dimension is $2^n$. Both minima are
attained together. For every quantum dimension budget $d$ with
$2^{n-1}\le d<2^n$, the least worst error on one further effect
$E$, keeping the original questions exact, is''')
change('Any smaller error requires quantum dimension $2^n$.',r'''For any tolerance $0\le\delta<\varepsilon(E)$ the least
quantum dimension is $2^n$.''')
change('If every $d_j<2^n$, each $K$ kills at least one entire eigenspace.\nHence any effect read from this memory satisfies $RDR=D$. It follows\nthat',r'''Two different joint eigenvectors $|t\rangle,|u\rangle$ differ on
some $P_i$. In each label their images under all the corresponding
$K_{j\ell}$ lie in opposite eigenspaces of the same $F_j$. Thus
the $2^n$ inputs have pairwise orthogonal, nonzero output supports,
which proves the total dimension bound.

If every $d_j<2^n$, each $K$ kills at least one entire eigenspace
of $R$. Thus every attainable $D$ satisfies $RDR=D$, and''')
change(r'''\|E-RER\|_{\op}\le 2\|E-D\|_{\op}.''',r'''\|E-RER\|_{\op}=\|(E-D)-R(E-D)R\|_{\op}\le 2\|E-D\|_{\op}.''')
change(r'''For equality store the sign of $R$ as a classical bit and retain
the corresponding eigenspace coherently. Measuring the restriction
$\Pi_\pm E\Pi_\pm$ on each block realizes
$D=(E+RER)/2$, exactly preserving the original questions. Storing
the input unchanged gives zero error in dimension $2^n$.\fin''',r'''For equality, project onto the two eigenspaces of $R$. Record the
sign as a classical bit and retain the projected state in its block.
This uses two blocks of dimension $2^{n-1}$. Measuring the
compression of $E$ to each block gives
\[
 D=\Pi_+E\Pi_++\Pi_-E\Pi_-=\tfrac12(E+RER).
\]
This preserves each original question and attains \eqref{eq:price}.
The identity encoder gives zero error in dimension $2^n$.\fin''')
p.write_text(s)
