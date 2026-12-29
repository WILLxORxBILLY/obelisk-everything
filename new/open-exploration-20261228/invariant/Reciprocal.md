# Every binary difference family occurs in a reciprocal history system

[Independent checks](Reciprocal.py) · [Histories as probes](../origin/Triple.md)

Use one binary view λ on words. Assume B(h,t)=λ(ht) is symmetric, self-silent and positive somewhere. Identify equal future rows. Let S be the products of actual words including the identity. There is **no assumption that a sum of rows must itself be a word**.

The critical number of a transition x to xy is the fewest affine bits from the suffix readings needed together to separate x from every member of xyS. At an irreversible step, in binary coordinates this asks for the fewest linear forms with no common zero on the differences x+xyS. Constants cancel. The results here show that even imposing reciprocity and self-silence places **no restriction on which nonempty finite binary difference families occur**, up to a linear identification. In particular, the first irreversible step invisible to linear rank is possible at global rank six. Losing just one reachable state can cost arbitrarily many tests with at most five letters.

## The ambient algebra

The binary span A of the future rows has a bilinear multiplication induced by concatenation. A zero combination of rows stays zero under right extension by evaluation, and under left extension by rotating words under λ. Thus A has a unit 1 and an associative product. The form B extends to A, remains alternating by symmetry and self-silence, and is nondegenerate by the definition of a row. It satisfies B(x,y)=λ(xy). Its dimension is the binary Hankel rank. Where matrix products below are used as representatives, we check which of them are separated by actual words.

At x the reachable states are xS. Their span is xA. After appending y the respective inclusions are xyS ⊆ xS and xyA ⊆ xA. Return by a word is equivalent to equality of the sets. Rank tests only equality of the spaces. When zero belongs to xyS its affine hull equals its span. All constructions below have this property.

## Universality

Take any finite nonempty set Δ of nonzero binary vectors. Use its span as the space of rows of length r. Choose w in Δ and put T=w+Δ. Thus 0 belongs to T and w does not.

Suppose first that T has a nonzero member z₀. Choose a column c with z₀ c=1, for instance by putting a 1 of z₀ in the first coordinate. Let d²=0 in the binary dual numbers. Use r by r matrices over these numbers. The view λ reads the coefficient of d in the matrix trace. Trace is cyclic, and in characteristic two the trace of a square is the square of the trace. Hence B is reciprocal and self-silent on all words.

Supply the letters

* X=d c w,
* every ordinary rank-one matrix a z for any nonzero column a and nonzero row z in T.

In row coordinates R(v)=d c v the effects are

    R(v) X = 0,       R(v) (a z) = R((v a) z),       λ(R(v) (a z₀)) = v a.

The last formula shows that **all linear forms are available on this space via actual continuations**, using zero for the zero form. In particular these are distinct future rows and the view has a positive witness. From any nonzero row every member of T can be reached. After the first letter applied to a row, no row outside T can be reached. With Y=a z₀ chosen so w a=1, we obtain

    X S = R({w} ∪ T),       XY S = R(T),       X + XY S = R(Δ).

The equalities hold also in the space of future rows, by the separation just proved. Thus the step loses exactly one reachable state, and the prescribed difference family, including all its linear dependencies, is recovered. We need no claim about spanning the whole matrix algebra. For a singleton Δ use scalar letters X=d and Y=0 and the same view. Then XS={d,0} and XY S={0}. The empty suffix distinguishes these states.

## Six dimensions, three letters

Here is a smallest global rank example for an irreversible step with no linear rank drop. Use two vertices e,f with arrows u from e to f and v from f to e. Multiply paths by concatenation left to right. Set incompatible concatenations and paths of length greater than two to zero. The basis is e,f,u,v,p=uv,q=vu. The length-zero paths sum to the unit. Let λ read the sum of the p and q coefficients. The only pairs of basis elements giving 1 are e with p, f with q and u with v, in either order. Thus B has the required properties and is nondegenerate.

Use letters X=u+p, F=f, V=v. The words give 1,F,X,V,XF=u,XV=p,VX=q and zero. These span all six dimensions. Start at X and append F.

| State | Reachable by words | Linear rank |
|---|---|---|
| X | X, u, p, 0 | 2 |
| XF=u | u, p, 0 | 2 |

Indeed p is killed by every letter on the right. X and u have exactly the same results for every **nonempty** continuation. Only the empty experiment changes its result. It joins the class of F. No formerly equal experiments separate. A formal gain does exist on sums of experiments. For instance X(v+e)=0 while u(v+e)=p.

Since X=u+p, the three descendants span X even affinely. No single affine test can certify its loss. The empty suffix and suffix V together give 11 at X and 01, 10, 00 respectively at u,p,0. One AND suffices.

### Why six is minimal

In any finite-dimensional such algebra define

    C(a,b,c) = B(ab+ba,c) = λ(abc)+λ(bac).

Cyclic rotation gives an alternating trilinear form that vanishes if any argument is 1. It descends to A modulo the line of 1. If it vanishes, nondegeneracy gives commutativity. In dimension two it must vanish. In dimension four a nonzero C would be a volume form on the three-dimensional quotient, so the center would be exactly the line of 1.

Choose a symplectic basis 1,h,i,j with B(1,h)=B(i,j)=1. The alleged volume gives hi+ih=i and hj+jh=j by pairing against this basis. Then h²i+ih²=h(hi+ih)+(hi+ih)h=i, and likewise for j. Hence h²+h is central. But λ(h²+h)=1 and λ(1)=0, impossible. Nondegenerate alternating forms have even dimension, so through dimension five A is commutative.

In a finite commutative binary algebra with xA=xyA, right multiplication by y maps xA onto itself. It permutes that finite set. Some positive power of y therefore returns x using actual repetitions of the word. This proves minimality without assuming a list of candidate algebras.

## Unbounded cost with just five letters

For Δ equal to all nonzero rows of length r ≥ 2 we can keep the alphabet bounded. Use the same dual-number matrices, now with w the first coordinate row and c its transpose. Write Eᵢⱼ for a matrix unit. Use these letters, omitting the last two at r=2.

* X=dE₁₁, Y=E₁₂ and I+E₂₁.
* The cycle of coordinates 2 through r fixing 1.
* I+E₂₃.

The invertible letters generate a group P fixing w on the right. The cycle and last transvection generate all elementary additions among coordinates 2 through r. Conjugating around the cycle gives the directed neighboring additions. For distinct i,j,k the group commutator of I+Eᵢⱼ and I+Eⱼₖ is I+Eᵢₖ, giving the rest along directed paths. Inverses are positive powers. These additions implement row reduction including swaps. Conjugating I+E₂₁ gives all additions into coordinate 1 from a remaining coordinate of a row. Consequently the orbit of the second coordinate row under P consists of every row except 0,w. The orbit of c under left multiplication by P consists of all columns with first entry 1.

Hence P Y P contains every outer product a z with first entry of a equal to 1 and z any row other than 0,w. Each of the two sets of factors spans its whole coordinate space. The words thus span every ordinary matrix. Inserting X between ordinary matrix combinations gives all d multiples by bilinearity. The global rank is exactly 2r² since the basis Eᵢⱼ pairs with dEⱼᵢ under B.

Now XS consists of all matrices d c z for binary rows z. The empty word gives w in row coordinates. Y and P give every row other than 0,w. Another X gives zero. After the first Y, w cannot recur. The group fixes w and permutes its complement, Y sends each row to zero or the second coordinate row, and X kills the state. Thus

    XY S = X S minus {X}.

The surviving set still spans the whole r-dimensional space. Fewer than r affine bits leave a nonzero common kernel direction, so some other row has the same readings as w. Conversely the suffixes a z above with z the sum of the first two coordinate rows give the tests λ((d c v)(a z)) = v a. Use the r independent columns c and c plus each of the other coordinate columns. All read 1 at w and only w passes them all.

An arbitrary Boolean circuit certifying loss must restrict to the point indicator of w on these r row bits or its complement. This has degree r. A circuit with k binary AND gates and free affine operations has degree at most k+1. To see this, treat gate outputs as new variables and start with the affine output. Substitute the latest gate first, reducing repeated variables by idempotence. Replacing one variable by a product of two affine forms raises multilinear degree by at most one. Thus r−1 gates are necessary and the conjunction of the r tests attains the bound.

These are total word systems supplied for the comparison question. They do not assert that a physical step occurs or that an arbitrary history must be a legal actuator.

## The difference between an answer and an action

Here is an operational interpretation of the **first threshold** of the [price theorem](Price.md). It applies to arbitrary binary histories with finitely many future rows, even without reciprocity. Write x and y for rows. On the linear span of rows each suffix u induces a linear operator Rᵤ by appending u, since this just reindexes the response coordinates.

For a step x → y, exactly one of the following holds.

* A single XOR of suffix readings separates x from all descendants of y.
* An odd sum of suffix operators takes y to x.

Indeed the affine hull of the descendants consists exactly of their odd sums. Outside it, linear separation supplies one parity, since suffix readings span the dual. Inside it, the odd sum supplies the asserted operator. The alternatives are disjoint because every bit constant on the descendants has that same value on their odd sums if it is affine.

Consequently, if a step is irreversible and d>1, **one additional command** can restore x from y without adding any independent linear test on the old states. Allow that odd operator as a command on the span with the same empty-suffix view. Distributing products over sums shows every new test is an XOR of old ones, and every new continuation operator is still an odd sum. Thus when d=1 no number of such odd commands can restore x. If zero is reachable from y, arbitrary sums give the same reachability test by padding with zero. In the reciprocal algebra this is just x ∈ yA. With all sums already actual, every irreversible step has price one.

In the six-dimensional example supply exactly one extra letter L=1+V. It is an involution since v²=0. Now uL=X and XL=u, giving perpetual genuine changes. All old word comparisons and the entire linear span of word effects are unchanged. The old system forbids the return. The enlarged system executes it. This argument distinguishes a formal sum from a supplied action. In general the added operator need not be invertible.
