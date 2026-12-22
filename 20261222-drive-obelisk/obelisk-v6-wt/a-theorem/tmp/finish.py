from pathlib import Path
p=Path("A-Theorem.tex")
s=p.read_text()
def change(before, after):
    global s
    assert before in s, before
    s=s.replace(before,after)
change('The number three bounds the size of each sample. We require\n\\eqref{eq:disk} for \\emph{every} such sample. The set $B$ may be infinite\nand the map $s$ need not be reversible at the outset.',r'''The bound is on sample size. We test \emph{every} such sample.
We assumed neither finiteness of $B$ nor reversibility of $s$.''')
change('Every singleton gives $1$. The pairs $ab,ac,bc$ give $1,1/4,1$,\nrespectively. Only the triple detects the failure.',r'''Every singleton gives $1$. The pairs $ab,ac,bc$ give $1,1/4,1$,
respectively. Only the triple violates \eqref{eq:disk}, with sum $10/9$.''')
change(r'''We give two ways to recognize this exchange. One uses samples of
at most three points. The other uses a second copy of the set to
keep a record. We then ask how much memory it takes to answer
questions unchanged by renaming the points, and what it costs to
add a single question that uses a name.''',r'''We recognize the exchange in two ways, by counting on sets of
at most three points and by keeping a record on a second copy of
the set. We then ask what it costs a memory to answer one question
that distinguishes the points by name.''')
change(r'''Twice exchanging a point restores it. If we let the point decide
whether to change a second entry, the first can come back while
the second remembers that it left.''',r'''Exchange a point twice and it comes back. Can it leave a record
of where it went? For this we use a second copy of the same set.''')
change('The three operations respect cancellation. In the ordered basis\n$e_a,e_b$ they act by','The moves respect cancellation. In the basis $e_a,e_b$ they act by')
change(r'''Here $t,x,y,z$ are real. In the real symmetric case $y=0$. Write
$r=\sqrt{x^2+y^2+z^2}$.''',r'''Here $t,x,y,z$ are real and $r=\sqrt{x^2+y^2+z^2}$ denotes the
radius. Real symmetric matrices have $y=0$.''')
change('The eigenvalues of $G$\nare $(t\\pm r)/2$, so this requires $t\\ge r$. Conversely assume this\ninequality. Write the diagonal as $A,D$','Since $G$ has eigenvalues\n$(t\\pm r)/2$, this requires $t\\ge r$. Conversely assume $t\\ge r$.\nWrite the diagonal as $A,D$')
change('The\nscalar $i$ is an additional choice. Although $(XZ)^2=-I$, the\noperator $XZ$ itself anticommutes with $X$ and so cannot serve as\na scalar. A Hermitian two-by-two matrix has the form',r'''scalar $i$ is an additional choice. To see why, set $J=XZ$. Then
$J^2=-I$, but $J$ anticommutes with $X$. It cannot act as a
scalar on these two positions. On a separate copy, the rational
matrices commuting with $J$ are exactly $uI+vJ$, as direct
multiplication shows. These give a copy of $\mathbb Q(i)$ that
can be used for coefficients. A Hermitian matrix of order two is'''.replace('scalar $i$', 'The\nscalar $i$'))
change('At the apex $r=0,h=1$ the remainder vanishes. In any fixed radial\ndirection an exterior site $r\\ge1-h$ has two projections onto the\nline $r+h=1$. Holding height fixed gives $(1-h,h)$ and holding\nradius fixed gives $(r,1-r)$. Both lie on the finite segment with\n$0\\le h\\le1$ exactly when $r\\le1$. This is the additional condition\nfor an exterior site to be a \\emph{cell}. It says precisely that\n$\\rho$ itself is positive semidefinite.',r'''At $r=0,h=1$ the remainder vanishes. This is the apex. For
$0\le h<1$ an exterior site $r\ge1-h$ projects onto $r+h=1$
at $(1-h,h)$ horizontally and $(r,1-r)$ vertically. Both points
lie on the segment between $(1,0)$ and $(0,1)$ exactly when
$r\le1$. Such sites are called \emph{cells}. The extra condition
is precisely the positivity of $\rho$ itself.''')
change(r'''For instance, at $n=2$ the two blocks have bases $00,11$ and
$01,10$ in the exchange eigenbasis. The comparison $Q_{12}$
couples the two vectors within each block. $Z_1$
flips just the first bit and connects the blocks.

''','')
change('Two different joint eigenvectors $|t\\rangle,|u\\rangle$ differ on\nsome $P_i$. In each label their images under all the corresponding\n$K_{j\\ell}$ lie in opposite eigenspaces of the same $F_j$. Thus\nthe $2^n$ inputs have pairwise orthogonal, nonzero output supports,\nwhich proves the total dimension bound.',r'''Two distinct basis vectors differ on some $P_i$. For each label
their images under all $K_{j\ell}$ lie in opposite eigenspaces of
the same $F_j$. These $2^n$ inputs thus have orthogonal nonzero
output supports, proving the total dimension bound.''')
change('The worst error over inputs for a question $E$ is','The worst probability error on $E$ is')
change('least worst error on one further effect','minimum worst-case error on one more effect')
change(r'''Take $\rho=(I+X)/2$ and $\rho'=(I+Z)/2$.''',r'''For example, let $v=(2,1+i)^T$. Then
\[
   \rho=\frac{vv^*+3I}{12}
   =\frac1{12}\mat{7}{2-2i}{2+2i}{5},\qquad
   (x,y,z)=\left(\frac13,\frac13,\frac16\right).
\]
Removing half of $\omega$ leaves $vv^*/12$ of rank one. Here
$\varepsilon(E_\rho)=\sqrt5/12$, and \eqref{eq:identity} reads
$1/4=1/9+5/36$.

Now take $\rho=(I+X)/2$ and $\rho'=(I+Z)/2$.''')
i=s.index('For a concrete instance')
s=s[:i]+r'''For a string of length two the two blocks have bases $00,11$ and
$01,10$ in the exchange eigenbasis. The test $Q_{12}$ couples the
two vectors within each block. The operator $Z_1$ flips just the
first bit, connecting the blocks. One qubit and a classical bit
suffice for the original questions. To tell whether the first letter
is $a$ with worst error below $1/2$ while retaining those guarantees,
we need a quantum block of dimension four. Total dimension can
stay the same.

Finally take a real unit column $f$ and $\rho=ff^T$. Then
\[
 h_*(\rho)=0,\qquad \tr(\rho X)=x_f,\qquad
 2\varepsilon(E_\rho)=|z_f|.
\]
For $f=\one_S/\sqrt{|S|}$, equation \eqref{eq:identity} becomes
$x(S)^2+z(S)^2=1$. The cost of a name gives the magnitude of the
contrast. Choosing which point to call $a$ gives its sign.

\par\medskip\noindent\textbf{Related work.}\enspace
{\small
For the expectation bound for anticommuting observables see
S. Wehner and A. Winter,
\href{https://arxiv.org/pdf/0710.1185}{\emph{J. Math. Phys.}
\textbf{49} (2008), 062105, Lemma 1}. For the real two-level
state disk see M. Berthier,
\href{https://doi.org/10.1186/s13408-020-00092-x}{\emph{J. Math.
Neurosci.} \textbf{10} (2020), 14}. The storage model is
measurement simulability as in M. Ioannou et al.,
\href{https://arxiv.org/pdf/2202.12980}{\emph{Phys. Rev. Lett.}
\textbf{129} (2022), 190401}. For the boundary conventions see
\href{https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250173d3c2802179d8e2067b66eeb194b351/THEORY.md}{\emph{Obelisk v6}, \S\S 2--3, rev. a1c9250}.\par}
\end{document}
'''
p.write_text(s)
