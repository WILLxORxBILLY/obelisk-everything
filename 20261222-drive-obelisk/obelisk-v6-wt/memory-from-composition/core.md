# The smallest memory obstruction

The copy-count theorem can be reduced further. We do not need identical copies, a numerical length, a binary answer, associativity, an identity, inverses, or a complete table of longer answers.

Let \(S\) be a set of reusable records, \(A\) a set of observations, \(o:S\to A\) the current readout, and
\[
  \star:S\times S\to S
\]
a reusable binary composition. Fix a right context \(z\in S\). The context acts by
\[
  C_z(x)=x\star z.
\]

## The Congruence Boundary Theorem

The readout alone is a sufficient summary for applying any fixed right context exactly when
\[
  o(x)=o(y)\Longrightarrow o(x\star z)=o(y\star z)
\]
for every \(x,y,z\in S\).

This is the right-congruence condition. If both arguments are themselves supplied only through their observations, add the symmetric condition in the second argument. Equivalently, require
\[
o(x)=o(x'),\;o(y)=o(y')\Longrightarrow
o(x\star y)=o(x'\star y').
\]
Only under this full congruence condition is the induced operation on observable classes well-defined:
\[
  [x]\odot[z]=[x\star z].
\]
The definition is then independent of representatives, so no hidden record is needed for this operation.

If it fails, there are \(x,y,z\) with
\[
  o(x)=o(y),\qquad o(x\star z)\ne o(y\star z).
\]
Any reusable summary \(r:S\to M\) that can apply the same context to equal summaries must satisfy
\[
  r(x)\ne r(y).
\]
Otherwise the same context would have to produce the same summary and therefore the same final observation from both inputs. The hidden distinction is forced before any physical implementation is chosen.

Formally, if \(r:S\to M\), \(j:M\times M\to M\), and \(q:M\to A\) satisfy
\[
q(r(x))=o(x),\qquad q(j(r(x),r(z)))=o(x\star z),
\]
then the witness square implies \(r(x)\ne r(y)\). This is a lower bound on every implementation of the reusable summary, independent of its representation.

This theorem is exact. Memory is inevitable precisely at the first failure of observational equivalence to be a composition congruence.

## The Two-by-Two Witness Theorem

The entire obstruction is the square
\[
\begin{array}{ccc}
x&\overset{o}{\sim}&y\\
\downarrow C_z&&\downarrow C_z\\
x\star z&\overset{o}{\not\sim}&y\star z .
\end{array}
\]

It contains two equal-current records, one shared context, and one changed answer. Nothing else is logically required. There is no time coordinate. The vertical arrows are composition, not evolution.

## The Three-Record Minimum Theorem

For a closed reusable carrier in which composed results are themselves records, three records are the smallest possible carrier for this obstruction.

Two records cannot suffice. If \(o\) is nonconstant on a two-record carrier, equal-readout records leave at most one record in their readout class, so no hidden pair exists. If \(o\) is constant, the bottom of the square cannot have different observations.

Three records attain the bound. Let \(S=\{a,b,c\}\), \(o(a)=o(b)=0\), \(o(c)=1\), and define
\[
\begin{array}{c|ccc}
\star&a&b&c\\\hline
a&a&a&a\\
b&a&a&c\\
c&a&a&a
\end{array}
\]
Then \(o(a)=o(b)\), while \(o(a\star c)=0\) and \(o(b\star c)=1\). The records \(a\) and \(b\) are the minimum hidden distinction.

If the composition output is sent to a separate channel that cannot be reused, two internal records can be enough. That channel is additional structure. For a closed reusable carrier, three is exact.

## The Contextual Quotient Theorem

For one-step right composition, define
\[
x\equiv_1 y\quad\Longleftrightarrow\quad
o(x)=o(y)\ \text{and}\ 
\forall z\in S,\;o(x\star z)=o(y\star z).
\]
The coarsest summary that preserves every one-step right context is the quotient by \(\equiv_1\). If arbitrary finite right-context words are reusable, replace \(\equiv_1\) by
\[
x\equiv_{\mathrm{ctx}} y
\quad\Longleftrightarrow\quad
\text{the empty context and every finite right-context word give the same observation from \(x\) and \(y\)}.
\]
This is the exact minimal memory state. It is the same logical object that appears as a contextual or syntactic congruence in automata theory.

The previous copy-count result is a special case. Its repeated-copy records are a path of right contexts. The one-step square is the irreducible core.

## Scope

The theorem does not derive the initial distinction or the availability of composition. It says exactly what follows once both exist. Bare otherness permits a constant summary. Composition without a failed congruence permits a summary by observations. Memory begins at the square above.
