# One public actor realizes affine decision trees

[Report 18](../REPORT.md) · [Degree proof](Degree.lean) · [Native compiler](unit.py) · [Tree receipts](unit.json) · [Independent finite audit](audit.py)

A single fixed public actor can make the affine fragment universal on a fully visible switch cube. Counting how often that actor returns a scalar to the computation gives an exact decision-tree law. In particular, even one extra turn can invalidate the affine rank formula. Releasing a transcript to an unrestricted external decoder would change the problem.

## 1. Exact feedback theorem

Take a positive-dimensional ambient space with the certified orthogonal family of [Report 17 F2](../../reuse/FOUR.md) and [Report 18](../REPORT.md). Work on its **effective parameter cube** $P$ of dimension $d$, quotienting out the simultaneous kernel of all switch labels. A nonempty affine restriction can first be reparameterized, with constant switches frozen and coinciding labels combined. Empty records give no execution claim. Write $g$ for the orthonormal metric, $B$ for the alternating turn pairing and $\Omega$ for the common multiplicative unit. Use public constants, XOR, repeated products in that same frame and a tuple of linear terminal readings on independently constructed vectors. For sufficiency allow the reader $g(\Omega,-)$. With a nondegenerate $B$ this is a comparison at its unique public dual vector, obtained by solving a linear system. A restricted physical reader panel might lack that vector. Extra operations counted here are feedback turns

$$
 T_\Omega x = x + \beta(x)\Omega, \qquad \beta=B(\Omega,-).
$$

The installed product itself has a separate cost. The counts below allow fanout and reuse. No arbitrary intermediate comparisons, decoding or direct header access are included in this semantic cost model. Terminal output means the actual scalar or tuple of scalar readings. Prescribing one ambient output vector without separate readers is stronger and can fail the synthesis step.

Let $V\subseteq P^*$ be the span of those switch labels whose varying summand has nonzero restriction of $\beta$. Let $K=V^\perp$ denote their simultaneous kernel. For any requested tuple $f$ of Boolean functions on the cube the following statements hold.

1. The minimum number of extra unit turns is exactly the minimum worst-case depth of a binary decision tree with queries in $V$ and **affine leaves**. At a leaf every output bit may be a different affine function of the whole parameter. Adding constants to tests just exchanges branches. Failure of either representation counts as infinite cost.
2. Finite cost is equivalent to $f$ being affine on every coset of $K$. For a scalar with full visibility this cost is the usual parity decision-tree depth minus one, floored at zero. Indeed, the final binary query can be absorbed into an affine leaf and a nonconstant affine leaf can be evaluated with one query.
3. With a fixed, nonadaptive list of tests the exact cost is
   $$
   d-\max\{\dim W: K\subseteq W\subseteq P,\ f\text{ is affine on every coset of }W\}.
   $$
   An empty set of admissible subspaces means impossibility.

**Necessity.** Freeze all earlier feedback bits. Every remaining local computation before the next turn is an ordinary orthogonal section, with each summand controlled by just its own switch. Its $\beta$ reading is affine with slope in $V$. Its terminal readings are affine. Branch on the next feedback bit, replacing the turn by addition of zero or $\Omega$. This unrolls any $t$-turn straight-line circuit into the asserted tree. Each $K$-coset takes a single path. Fixed tests give cosets of their common kernel. This proof also works for branches selected solely by the earlier answers.

**Realization.** In any varying block the two disjoint frame lists permit arbitrary pairs of local output vectors. To see this, take a public basis of constants. The incidence signatures against that basis distinguish all active atoms by nondegeneracy. Conjoin the literals of a signature by local products, complementing a bit by addition of $\Omega$. This selects exactly that atom when present. XOR selectors in each of the two lists to realize the desired pair. Thus each visible label $\ell$ has a representative $x$ with $\beta(x)=\ell$, by requesting zero and a vector in that summand on which $\beta$ is one. Add representatives for a linear test. For a terminal affine scalar use $g(\Omega,-)$ in the same construction. It sees every atom because $g(\Omega,v)=1$ on each frame atom $v$. Add any required constant using a fixed vector with reading one. This gives all affine terminal **scalar** readings in positive ambient dimension. Zero-dimensional geometry has only the zero linear reading and is excluded from this terminal basis claim.

A single turn on the test representative gives the mask
$$
 M_b=T_\Omega x+x=b\Omega.
$$
An earlier mask selects either of two subsequently computed vectors by $u+M_b*(u+v)$. At each level select the prescribed test representative by the previous masks, then spend **one** new turn, irrespective of the number of nodes at that level. Select each terminal representative in the same way. All choices are ordinary eager gates in a fixed circuit. A shorter path can hold its leaf and issue zero tests thereafter. This proves the converse without a controller that knows the parameter. A level selector can also be built from the path masks for the nodes on that level. Each child mask uses its parent and the new mask or its complement. Completed leaf contributions can be retained immediately. This costs linearly many local gates in the printed tree size per output, besides the construction of representatives. An optimal tree may be expensive to find or large to print.

Testing a basis of $V$ reaches exactly the $K$-cosets. Each affine leaf on one coset extends to the cube by extending a basis. The same reasoning with $W^\perp\subseteq V$ proves the fixed-list formula.

## 2. Quadratic outputs, a degree bound and an exponential saving

**Quadratic outputs.** For each bit define its polar form
$$
 Q_i(u,v)=f_i(0)+f_i(u)+f_i(v)+f_i(u+v).
$$
For degree at most two these are alternating bilinear forms. The second difference at *any* base point is the displayed form. An affine leaf on even one attained path therefore has a direction space $W$ totally isotropic for all $Q_i$, containing $K$ and of codimension at most the path length. Conversely this same $W$ works on **every** translate. The optimal adaptive cost equals the fixed-list formula with $W$ ranging over the common totally isotropic spaces containing $K$.

For one quadratic of polar rank $2s$, the cost is $s$ if $K$ is isotropic and infinite otherwise. Quotient by the radical. In the resulting symplectic space an isotropic subspace has dimension at most $s$ by containment in its orthogonal complement. Below $s$ choose a new vector from that complement outside the subspace. Extending the image of $K$ in this manner and lifting back gives dimension $d-s$. For example $xy+uv$ requires two feedback turns at full visibility, even though its degree is only two.

**Degree bound.** Even allowing different fixed public actors $a$ in turns $x\mapsto x+B(a,x)a$, freezing the previous scalar bits still gives affine tests and affine leaves. Depth $t$ gives degree at most $t+1$ by the recursion $g+b(g+h)$ for affine test $b$ and child outputs $g,h$. The same upper bound applies if the host branches on at most $t$ affine comparisons along any path, with an affine final reading. It does not cover a decoder receiving uncharged raw bits. [Degree.lean](Degree.lean) proves the derivative version for arbitrary shifts, including adaptive tests and shorter paths. On a binary cube a coordinate derivative deletes a variable from the monomials containing it and kills the rest. Thus degree at most $n$ is equivalent to all length-$n$ iterated coordinate derivatives being constant. The file also proves the sharp depth $d-1$ for AND of $d\ge1$ coordinates, as a function on sequences using just the first $d$ entries. A finite cube circuit extends to these sequences by ignoring the unused coordinates. The native chain below attains the bound.

**Separating adaptive from fixed tests.** Take $k$ address bits $a$, $N=2^k$ independent data pairs $(y_i,z_i)$ and full visibility. Request $f=y_a z_a$. Testing the address then $y_a$ leaves an affine answer, so $k+1$ turns suffice. The indicator expansion $\sum_i [a=i] y_i z_i$ has degree $k+2$, since each top-degree monomial contains a distinct data pair, proving equality. Here a fixed list means that each scalar test is prescribed independently of earlier values. The printed circuit itself can be fixed in both models. A fixed list requires exactly $k+N$ turns. To prove the lower bound, let $W$ work on all translates. If every vector of $W$ has zero address, projecting $W$ onto each data pair gives an isotropic subspace for that pair's nondegenerate polar form, hence dimension at most one. Thus $\dim W\le N$. Otherwise let $w\in W$ have nonzero address increment $h$, and $v\in W$ have zero address increment. The mixed difference in $v,w$ must vanish identically. At address $a$ it compares the first differences of the two products on disjoint pairs $a$ and $a+h$, with the second evaluated at translated data. Varying the first pair freely forces both increments of $v$ there to be zero. This holds at every $a$, so $v=0$ and projection to addresses is injective on $W$. Again $\dim W\le k\le N$. Querying the address and every $y_i$ attains $k+N$. The adaptive test count is logarithmic in the number of pairs. The body still has to encode and process the data choices.

[Finite audit](audit.py) · [Results](audit.log). A minimax solver checks attained affine leaves directly against all affine truth tables. It compares every linear query space with enumeration of all fixed subspaces. This covers all 256 scalar functions in dimension three, the 64 homogeneous square-free quadratic forms in dimension four and the full-visibility addressed example in dimension five. There are 8,385 cases, including 3,607 impossible ones. The rank formula is checked separately in dimension four. These are finite controls.

## 3. Literal .obl construction

[Emitter and controls](run.py) · [Crossing](Turn.obl) · [Chain](Chain.obl) · [Logs](run.log) · [Receipts](receipts.json) · [Worlds and records](atlas.json)

Use four-dimensional blocks with $g=I$. A switch chooses $I$ or $H$, where $Hv=v+\operatorname{parity}(v)1111$. The latter frame has columns 14, 13, 11, 7 in low-bit-first integer notation. It is orthogonal since $H=H^T=H^{-1}$. The map $L$ interchanges adjacent public axes within each block, $B(v,w)=g(Lv,w)$, so $L=L^{-1}$ and $B(\Omega,-)=g(\Omega,-)$ sees all labels. Only the comparison table changes between worlds of an experiment. The body is identical byte for byte.

We adapt [the Report 17 turn construction](../../reuse/native/README.md) and its [emitter](../../reuse/native/emit.py) to **two computed operands** $x,y$. Launch $a=Lx,z=Ly$, each obtained by summing the turn differences $T_{e_i}v+v=B(e_i,v)e_i$ over public axes. For each resident $v$ apply $T_v T_a T_v$ to $z$, save its difference from $z$, repeat the three turns to undo, and retain the restoration difference for diagnostics. By conjugation each forward operator equals $T_{a+B(v,a)v}$. Expanding and XORing over an orthonormal frame gives

$$
 x*y + B(a,z)x + B(x,z)a.
$$

Indeed the constant $B(a,z)a$ occurs an even number of times, $\sum_v B(v,a)v=x$, and $B(v,a)B(v,z)$ is the desired local product coefficient. Remove the last two terms by adding the three turn differences for $a,x,a+x$ at $z$. No host arithmetic feeds the computed product to another call. The expressions use the original `turn`, `other` and `compare`. A designated final comparison precedes a diagnostic suffix which checks all emitted stage profiles and restorations against a public basis. The separate Python oracle multiplies in $I/H$ coordinates. Evaluator values and all requested profiles must agree. These comparisons concern profiles. In particular zero restoration differences do not authenticate a particular physical visit or erase the evaluator's stored trace.

**One crossing.** Install three blocks with switches $p,q,r=p+q$. Probe the sums of the three corresponding axes at offsets 0 and 1 to obtain $J$. Multiply by the sum at offset 2 to obtain $D$ (key `K` in JSON). The local products give $J_i=12s_i$ and $D_i=7s_i$ for switches $s=(p,q,r)$. One extra turn by $e_1+e_5$ adds $(p+q)(e_1+e_5)$ to $D$. Multiply the result by $D$. In the switched block $7*_H 2=7$, since $H7=8$ and $H2=13$. The resulting blocks are $(7pq,7pq,7r)$. A single public reader on the first block gives $pq$. Replacing that turn by $T_{e_1}$ yields zero there. Omitting the turn yields $p$. Exact outcomes in order $00,01,10,11$ are 0001, 0000 and 0011.

**Sharp chain.** For independent switches build $D_j=7s_j$ supported in block $j$ alone. Begin with $D_0$. Given a running value $7b$ confined to block $j-1$, turn by the sum of the offset-1 axes in blocks $j-1,j$. This writes $2b$ on block $j$. Multiplication by $D_j$ kills the old block and leaves $7bs_j$ on the new one. Thus $d-1$ public crossings attain degree $d$. All words at $d=2,3,4$ run natively.

**Fixed unit turn.** [unit.py](unit.py) issues the level compiler from §1 for any complete printed tree on the independent complement blocks, subject to evaluator limits. It computes the simultaneous $D$ above once. A slope representative is $D$ multiplied by the public sum of units on the chosen blocks. Adding $e_0$ shifts the offset. Every feedback is the same public turn difference at $\Omega$. The designated output comparison uses $\Omega$ too. The script verifies every chosen query profile, every complete mask, the terminal profile, the final bit and all restoration differences. All 16 rank-four quadratic worlds and all 32 one-address worlds run natively. [Budget log](unit.log) · [Individual replies and hashes](unit.json).

**Force.** [Normal.obl](Normal.obl) is a four-case replay. Its supplied columns are independently matched to the low bits of the three computed $D$ blocks and the designated crossing result. The host performs this transfer. Ordinary `other` and `change` form the affine inference, a second evaluation of $pq$ and an eager branch with arms $q,r$ controlled by $p$. The latter still equals $r$, since $q+p(q+r)=q+p^2$. In contrast retaining $(p,pq)$ yields three words. The zero fibre of $pq$ has three points and is not affine. On $r=1$ the crossing bit is forced zero. On $r=0$ it equals the free bit $p$. The guard $p=q=0,r=1$ is infeasible. Two label readings suffice for all three labels and every single label leaves a binary choice. The atlas checks all 27 partial records, including four impossible triples. Field `extra` gives the additional fixed width to recover the entire switch tuple on that fibre. The force field concerns only the crossing bit. [Judgments](Normal.json) · [Untouched Lean export](Normal.raw.lean) · [Isolated export](Normal.cert.lean) · [Dependencies](Normal.lean.log).

## 4. Accounting and verification

| Body | Worlds | Products | Extra turns | All turns | other | compare expressions | Scalar comparisons |
|---|---:|---:|---:|---:|---:|---:|---:|
| Crossing | 4 | 3 | 1 | 298 | 271 | 25 | 481 |
| Omission | 4 | 3 | 0 | 297 | 270 | 25 | 481 |
| Local replacement | 4 | 3 | 1 | 298 | 270 | 25 | 481 |
| Chain 2 | 4 | 5 | 1 | 336 | 301 | 17 | 377 |
| Chain 3 | 8 | 8 | 2 | 794 | 706 | 25 | 1285 |
| Chain 4 | 16 | 11 | 3 | 1444 | 1279 | 33 | 3057 |
| Quadratic | 16 | 10 | 2 | 1312 | 1212 | 33 | 2673 |
| Address | 32 | 11 | 2 | 1795 | 1641 | 41 | 4541 |

Counts per invocation include the diagnostic suffix. In ambient dimension $n$ the header uses $2n$ ports and $4n^2$ comparison cells. Each product costs $8n+3$ literal turns including both inverse maps, the forward and undo traversals and the correction. Each extra turn costs one additional literal turn. The feedback lower bounds apply to the stated composition with the product interface sealed. They give no lower bound on arbitrary rearrangements of the untyped native turn program, the cost of an external decoder or actual plant construction. The header and evaluator can see every resident. The restrictions on the body are explicit data-flow conditions. There is no independent attestation of physical identity, continued installation or protected measurement. None of the fixtures uses random sampling.

With the [Report 17 environment](../../reuse/README.md), Lean 4.36.0, pinned CLI, KERNEL and StandardReplay on the search path, run here

~~~sh
set -eo pipefail
lean -j2 -DwarningAsError=true Degree.lean | diff -u Degree.log -
python3 -IB audit.py | diff -u audit.log -
python3 -IB run.py "$BIN" | diff -u run.log -
python3 -IB unit.py "$BIN" | diff -u unit.log -
python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -
~~~

To print either long unit-turn source use `python3 -IB unit.py "$BIN" --emit address` or replace `address` by `rank4`. Both commands use the all-ones installation. Replays regenerate each other installation in temporary storage.

[Degree.log](Degree.log) lists six Lean dependency checks. [verify.py](verify.py) adapts the [Report 17 harness](../../reuse/native/verify.py) and [dictionary replay](../../../native/replay.py) at the original dictionary pin `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`. Every one of the 21 Force and coverage judgments passes, every individual reversal fails only at the changed index, and both the isolated and unmodified Lean replays pass. The isolated pass omits only the unused StandardComplexity import. [Verification log](verify.log). The generated theorems certify the finite evaluated judgments. The compilation, tree correspondence, symplectic argument, turn identities, native evaluator and source bindings are outside that generated proof. The long programs have execution and independent arithmetic controls.
