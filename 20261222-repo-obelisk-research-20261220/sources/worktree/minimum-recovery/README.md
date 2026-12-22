# How much of Obelisk must be kept?

**Correction.** [Read the repo-based result and checked lower bound first](repo/RESULT.md). The orbit test below applies to signed actions. It fails on the four named distinctions themselves. The inlining experiment measures how proofs are stored and gives no minimum for recovering the mathematics.

[One theorem](Orbit.lean) · [362 statements](All.lean) · [Kernel replay](Verify.log) · [Proof file](ObeliskRecovery.olean) · [Source check](Sources.md)

## The signed action test

Start with a state $p$ and two operations $X,Z$ on a set. Assume each undoes itself. Write $R=XZ$, applying $Z$ first. Perform the two paths
$$
p\longmapsto XZXZp,\qquad p\longmapsto ZXZXp.
$$

**The endpoints agree with each other and differ from $p$ if and only if the operations on the reachable states realize exactly Obelisk’s eight signed words, faithfully.** [Lean proof](Orbit.lean#L32) · [axioms](Orbit.log)

That is two comparisons of endpoints. No sign, vector, order, metric, initial number of states or probability distribution occurs in the experiment. The two involution laws are inputs. The result is local to the orbit of $p$. A disjoint component can behave differently.

**Proof.** The other path is $R^{-2}p$. Equality means $R^4p=p$, and the inequality excludes periods one and two. Thus the period is exactly four. Since $XRX=R^{-1}$, every path from $p$ ends at $R^jp$ or $XR^jp$. Consequently $R^4$ fixes the entire orbit. The four powers of $R$ are different actions. If $X$ were one of them, it would commute with $R$, forcing $R=R^{-1}$, a contradiction. So adding the four reflected actions gives exactly eight. Put $N=R^2$. It is central, reverses each state without fixing one, and $ZX=NXZ$. Moving each $Z$ past each $X$ gives the existing [Word.mul](../../obelisk-v6/core/ObeliskV6/Forms/HarmonicQuadruple.lean#L162) law
$$
(s,i,j)(t,k,l)=(s+t+jk,\ i+k,\ j+l)\pmod 2,
\qquad(s,i,j)\equiv N^sX^iZ^j.
$$
Conversely this multiplication gives $R^4=1$. If $N$ fixed $p$, centrality would make it fix every reachable state, contradicting faithfulness. This proves both directions. Eight operations can act on just four states. For instance on $\mathbb Z/4$ take $Xk=-k$ and $Zk=-k-1$.

**Why two comparisons are minimal.** Count equality queries between endpoints of arbitrary finite words at the same start, with only the two involution laws known. On a successful input a single yes answer also occurs on the one-state system. A single no answer also occurs on the infinite line with alternate edges labelled $X,Z$, each operation traversing its edge. Indeed a reduced nonempty word walks strictly in one direction. Unequal endpoints imply different reduced words, which stay different there. Neither rival has period four. This rules out any one-query decision, including one chosen with arbitrarily long words.

**Why depth four is minimal.** Give cycles of length eight and ten alternating edge labels. Each operation moves across its own edge. One cycle passes, the other fails. From one vertex, all paths of length at most three have the same endpoint equality pattern in both cycles. The two length-four paths meet only on the eight-cycle. Thus both minima are attained together. These lower bounds are paper proofs. [Exact controls](controls.log) enumerate all 38,493 pointed pairs of involutions on labelled carriers of sizes one through six and compare with independently enumerated transformation groups. The cycle check covers the first depth where the two examples differ.

## What this recovers and what we supply

**From the record to the four distinctions.** Take formal rational sums of the reachable states, with operations permuting the basis. This is a construction. On the span of the differences $[q]-[Nq]$, the central operation acts as minus one. The space is nonzero and stable under both generators. Thus $XZ=-ZX$. Split any vector into $(v+Zv)/2$ and $(v-Zv)/2$. The two eigenspaces of $Z$ are isomorphic via $X$. For a nonzero positive eigenvector $e$ the span of $e,Xe$ has
$$
 Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$
Here “positive eigenvector” means eigenvalue $+1$. Such an $e$ exists because $X$ exchanges the two eigenspaces. Choosing a basis of that eigenspace decomposes the whole difference space into copies of this pair. The orbit has four or eight states, giving one or two copies. No unique copy is selected in the latter case.

The eigenlines are $0,\infty,1,-1$. Their cross-ratio is $-1$. In the reverse projective argument, fixing zero and infinity gives $u\mapsto cu$. Exchanging $1$ and a distinct fourth point forces $c^2=1$ and $c\ne1$, hence $c=-1$. Exchanging zero and infinity while fixing one forces $u\mapsto1/u$. The sign multiplier $jk$ above satisfies the cocycle equation by bilinearity. A coboundary on the abelian quotient is symmetric and this multiplier is asymmetric, so the sign class survives. The [sandwich join](../../obelisk-v6/core/ObeliskV6/Bridges/SignedWords.lean) uses further data to go beyond this class.

**From the pair to the boundary.** On one copy choose normalized positive symmetric forms as states, compare with the common invariant state, and adopt the v6 chart. Invariance under $Z$ kills the off-diagonal entry, then $X$ equalizes the diagonal entries. Thus $\omega=I/2$. Put $d=1-h$ and $2D=dI+xX+zZ$. Since the mixed terms cancel, $(xX+zZ)^2=(x^2+z^2)I$. Under $r\ge0$, $r^2=x^2+z^2$,
$$
4\det D=(d-r)(d+r),\qquad \lambda_\pm(D)=(d\pm r)/2.
$$
The chart is partial over the rationals. With complex coefficients add $yY$ where $Y=iXZ$, and include $y^2$ in $r^2$. The same calculation then gives the Hermitian result. Complex coefficients are another input.

| v6 result, on $0\le h\le1$ | Recovery |
|---|---|
| Apex | Both eigenvalues vanish. |
| Interior and closed region | The smaller eigenvalue is positive and nonnegative, respectively. |
| Lateral boundary | The smaller eigenvalue vanishes and the larger is positive. |
| Exterior sites | Below the apex plane, the smaller eigenvalue is nonpositive. Strictly outside, the signs differ. |
| Setpoints and cells | At fixed $r$ the maximal removable share is $1-r$ for a state. At fixed $h$ the boundary is $r=1-h$. Both setpoints of an exterior site lie in the closed region exactly when $r\le1$. |
| Ray | Scaling $(d,r)$ scales both eigenvalues. Conversely a single-valued graph satisfying $f(cd)=cf(d)$ on the unit interval gives $f(c)=cf(1)$. |
| Real-slice ports | For $J=XZ$, $v\wedge JDv=v^TDv$. The binary quadratic has discriminant $-4\det D$. The zero form gives all lines, a nonzero singular form one, a definite form none. An indefinite form gives two over the reals and needs $-\det D$ square over the rationals. |

**Two separation examples.** At $h=1/2$, both $r=1$ and $r=2$ give indefinite remainders. Only the first is a cell. Keeping the same signed actions but removing $h^2\omega$ instead of $h\omega$ moves $(r,h)=(3/4,1/2)$ from strictly outside to the boundary. Thus the word experiment alone cannot select the comparison rule. [ChartForced](../../obelisk-v6/core/ObeliskV6/Bridges/ChartForced.lean) supplies a conditional uniqueness result.

The locked predicates also have a direct order description. The two labels $(d,r)$ compare as $r<d$, $r=d$, or $d<r$. The setpoints replace the pair by $(d,d)$ and $(r,r)$. This uses the ordered domain and the two cuts. A single binary exchange on an unordered set cannot choose which label comes first. The projection $p\mapsto\{p,Np\}$ forgets exactly a two-way choice, and it erases the difference between $XZ$ and $ZX$. This gives a memory statement about the orbit, with no claim about a general channel capacity.

The passage from the orbit through formal sums to the chart is a mathematical derivation here. The Lean orbit theorem stops at the faithful action. The existing Lean results below are checked with their original hypotheses. I do not infer all sandwich classifications, tensor composition, physical dynamics, or the 102 corollaries from the orbit.

## Earlier proof storage experiment

I used [v6 section 3](../../obelisk-v6/THEORY.md#L119) and [the historical index](../../obelisk-v6/lemmas/README.md) at revision `a1c9250173d3c2802179d8e2067b66eeb194b351`. I counted each named output separately. A bundled conjunction would make a theorem count of one automatic for any finite library.

| Selection | Output statements | Guarded theorem names in unchanged proofs, including outputs | Extra theorem declarations after substitution |
|---|---:|---:|---:|
| [Main theorem, seven parts, explicit Lean list](Main.lean) | 32 | 83 | 0 |
| [All explicit theorem references in section 3](Targets.lean), including the first row | 41 | 104 | 0 |
| [C1–C9, C86, second swap and signed words](Extension.lean) | 53 | 143 | 0 |
| [Original Lemmas 0–11, module coverage](Original.lean) | 268 | 268 | 0 |
| [Union](All.lean) | **362** | **504** | **0** |

The third row selects the elementary two-dimensional derivation, chart and sandwich sign bridge. C10 changes matrix size. The last historical selection takes every guarded theorem in the 18 explicitly linked Lean files in the index’s module list, including later work and helper statements. It is deliberately broader than the historical twelve. The current main list and the historical selection share zero guarded theorem dependencies in this snapshot. This is a statement about existing proofs, not logical independence.

**Minimum with unchanged proofs.** Following [the existing extraction](../axiom-backend/Extract.lean) through types, bodies and definitions gives the least closed set containing each selection. Every closed superset must contain every reachable vertex by induction on path length. The reachable vertices themselves are closed. Thus 83 named theorem declarations are necessary and sufficient in this graph for the original 32 outputs, including 51 additional names. The [inventory](inventory.json) also reports the minimum starting list if selecting a name automatically loads its dependencies and starts are restricted to the target list. For the 32 that count is 26, with six already reached. It does not mean 26 proofs entail the others. This graph counts guarded declarations and omits generated helpers.

**Minimum when the proof may be rewritten.** Fix Lean 4.36.0 and its standard `Init` environment. Keep each chosen statement as its own output. Count additional theorem declarations needed at verification. [Replay.lean](Replay.lean) replaces every non-base theorem reference with its instantiated proof, also inside definitions and types, and checks the resulting declarations with the kernel. It rejects any surviving reference to a theorem in the output set. The minimum is zero because this construction attains it and the count cannot be negative. With all 362 individual output names required, 362 is the resulting minimum number of theorem declarations outside the base.

The [combined build](All.log) substituted 1,538 distinct proof bodies, including compiler-generated helpers, and retained 522 non-theorem declarations such as definitions, inductives and constructors. Of the 362 output types, 361 were syntactically unchanged. In `Hexagon.fin_add_wrap`, a proof that a finite index is in bounds appeared in the type itself. The [initial failure](first-attempt.log) exposed it. The expanded type passed Lean’s kernel definitional equality check against the original. [Verify.lean](Verify.lean) reads the resulting file as data and replays it over Init without importing any v6 module. The separate [source axiom lists](axioms.log) use at most the standard three axioms.

The zero count measures separately named helpers. The file retains the proofs, mathematical premises and definitions. For example [N_sits_at_exchange](../../obelisk-v6/core/ObeliskV6/Bridges/IsingExchange.lean) still takes the ENO grade-one hypothesis. The orbit theorem is separate from the 362 old results. It supplies a small way to recognize the algebra, and is not a premise silently inserted into those proofs.

## Replay

Run `bash check.sh` in this folder with Lean 4.36.0 and Python 3. The bundled binary uses Lean’s native module format from the supplied Apple Silicon toolchain. The standalone checker validates the theorem name list and kernel proofs. Matching their types to the pinned source is done during the build. For a fresh build run `bash build.sh` with the built sibling v6 checkout and the sibling axiom-backend data. No locked file is modified.
