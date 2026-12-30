# 07B · Counting and routing without enumerating the effects

[Implementation](src/factor.rs) · [Reference comparison](src/bin/cross.rs) · [Exact results](evidence/factor.csv) · [Interval theorem](INDEX.md)

**Theorem 2.** In the separated binary alternating geometry with every nonzero actor available, the largest extra register for a given duration, and exact push and pop within every occupied effect, are computable in bit complexity polynomial in the ambient dimension $N$ and horizon $H$. The incoming record consists of the actual effect equations, displacement and ordinal. The duration and coordinate conventions must be supplied. This is a uniform algorithm for the conditional optimum. It need not produce the densest encoding of the effect itself. Arbitrary restricted schedules and port constraints need separate analysis.

## 1. Geometry is sufficient for the block sizes

Write the span of the ordered actors as $W$, dimension $r$, and their sum as $d$. A successful starting point $x$ determines $\ell=B(x,-)|_W$. By [07A](INDEX.md), a nonempty complete effect is exactly
$$ (W,\ell,d),\qquad D=\{x:B(x,-)|_W=\ell\},\qquad x\mapsto x+d.$$
The hit equations on the letters determine the entire functional. Conversely $W$ is the perpendicular of the direction of the affine domain. The nonempty domain excludes zero, since $\ell$ hits the first letter. The ending functional $\mu=\ell+B(d,-)$ hits the last. Both are nonzero. The empty word has a separate root. Appending $a$ adds the equation with right hand side $1+B(d,a)$ and changes $d$ to $d+a$. Row reduction detects refusal.

Split $W=U\oplus R$, with nondegenerate part of even dimension $m$ and radical $R$ of dimension $r-m$. Such a space embeds precisely when $2r-m\le N$. Each radical direction needs a partner outside $W$, and adding those partners suffices. Every functional extends to an ambient comparison by nondegeneracy. Count words **inside** $W$ spanning it, whose successive hits agree with $\ell$ and whose sum is $d$. An isometry preserving these data transports every such spelling bijectively. No transitivity assumption on physical actors is needed to count them.

For each $(r,m)$ only constantly many signatures are needed. Keep

1. whether $\ell_R$ is nonzero,
2. whether $d$ is zero, nonzero radical, or outside the radical,
3. $\ell(d)$.

Exclude $\ell=0$ and $\mu=0$ and omit impossible combinations. This describes counting classes. An actual operation still needs its own $W,\ell,d$.

**Proof.** Isometries have form $(u,v)\mapsto(Su,Av+Fu)$ with $S$ symplectic, $A$ invertible and $F$ arbitrary. When $\ell_R\ne0$, normalize it to the first radical bit, absorbing $\ell_U$ by a shear. The stabilizer moves any nonzero radical vector to any other of the same evaluation, by basis extension in the kernel and choice of a complement. Outside the radical use symplectic transitivity on nonzero projections, then adjust the remaining radical component by a shear into the kernel.

When $\ell_R=0$, represent $\ell$ on $U$ by a nonzero $h$ under $B$. A nonzero projected $d$ cannot equal $h$, since then $\mu=0$. The independent ordered pair $(h,d_U)$ is classified by its pairing. Pairing one gives a hyperbolic plane. For pairing zero choose dual partners by nondegeneracy and adjust one by a first vector to make the partners mutually orthogonal, then complete in the perpendicular complement. Hence these pairs extend to paired bases of the same shape. Shears are unrestricted. For projection zero, $A$ handles nonzero radical vectors. This proves sufficiency. In paired bit order the implementation uses $h=2$ when $\ell$ is bit zero, with representative projection $1$ or $4$ according to the pairing. Zero multiplicity at a particular duration is allowed.

## 2. A predecessor is a letter and one functional

At duration $t\ge2$, enumerate **conceptually** $a\in W,\ \nu\in W^*$. Put
$$ K=\ker\nu,\qquad \delta=d+a,\qquad w=B(\delta,-)|_W.$$
Here $\ker0=W$. The exact tests are
$$
(\ell+w)(a)=1,\quad
\nu=0\ \text{or}\ \nu(a)=\nu(d)=1,\quad
\ell\ne\nu,\quad \ell+w\ne\nu .
$$
The block has weight $c_{t-1}(K,\ell|_K,\delta)$ when they pass, otherwise zero. At time one the only occupied types have $r=1$ and $d$ its unique nonzero vector, with one spelling. At time zero only the root has count one.

**Proof.** Removing a last actor leaves the same span or a hyperplane. The latter has a unique nonzero defining functional, with $\nu(a)=1$ and $\nu(d)=1$ since $\delta\in K$. The hit test is exactly $\mu(a)=1$, so $\ell+w$ is nonzero. A nonzero functional restricts to zero on a hyperplane just when it defines that hyperplane. This gives the two mismatch tests. Conversely the restrictions and final hit reconstruct the target equations on $K+\langle a\rangle=W$ and the correct shift. Every predecessor spelling contributes exactly once. Counts automatically remove unreachable predecessors.

## 3. Sum exponentially many possible blocks with a finite scan

Use the deterministic basis from reduced equations, symplectically split by first available pairs. Scan a paired slot of two coordinates or a radical slot of one. Each symbol is a chunk of $a$ followed by the same-width chunk of $\nu$. There are 16 or 4 choices. Start with thirteen false flags. Accumulate the following eight predicates by OR of local mismatches

$$\nu\ne0,\quad \nu_R\ne0,\quad \ell\ne\nu,\quad
\ell_R\ne\nu_R,\quad \ell+w\ne\nu,\quad
\delta\ne0,\quad w\ne0,\quad w\ne\nu.$$

Accumulate five evaluations by XOR of local contributions

$$(\ell+w)(a),\quad\nu(a),\quad\nu(d),\quad\ell(\delta),\quad\ell(h_\nu),$$

where $h_\nu\in U$ represents $\nu_U$. Swapping the two bits in each paired slot calculates the local dual. The flags suffice for all acceptance tests and the previous signature.

| Condition | Previous dimension and rank | Radical of $K$ | Previous functional active on radical |
|---|---|---|---|
| $\nu=0$ | $r,m$ | $R$ | $\ell_R\ne0$ |
| $\nu_R\ne0$ | $r-1,m$ | $R\cap K$ | $\ell_R\ne0$ and $\ell_R\ne\nu_R$ |
| $\nu\ne0,\nu_R=0$ | $r-1,m-2$ | $R+\langle h_\nu\rangle$ | $\ell_R\ne0$ or $\ell(h_\nu)=1$ |

In the second row the projection onto $U$ is surjective by correcting with a radical vector. In the last row the projected hyperplane has radical generated by its own normal. Since $\delta\in K$, it lies outside the new radical precisely when $w\ne0$ and $w\ne\nu$. Its evaluation is $\ell(\delta)$. This proves the table and closes the recursion.

Memoize by slot and flags. At a leaf take the previous signature's multiplicity, at each earlier slot sum its children. Prefixes sharing a flag vector have identical weighted suffix totals. The sum at the root gives the current count. Iterate over feasible signatures to obtain the maximum. The thirteen flags are sufficient. No minimality of the scan is claimed.

## 4. The actual live update

Only **counts** may be cached in representative coordinates. For routing, recompute the basis from the actual target equations.

* **Push.** Test the old ordinal and append the actual actor by row reduction. For an unchanged span use $\nu=0$. Otherwise the $i$-th bit of $\nu$ is one exactly when the new basis vector $i$ lies outside the previous span. Express $a$ in the new basis. Descend its symbol sequence, adding the weights of earlier siblings to the old ordinal.
* **Pop.** From the new effect and ordinal alone, descend in the same order, subtracting whole sibling weights until the residual falls in a child. From the resulting $a,\nu$, reconstruct a basis of $K$ by eliminating a pivot of $\nu$ when nonzero. Restrict the equations and subtract the actor. Rebuild the canonical previous basis. The residual is the old ordinal. Time one returns the root and the unique actor.

These operations invert by the disjoint interval proof. The rank-four dense engine uses a different ordering. Transcoding requires a specified bijection, for example pop to the root then replay in the other ordering, charging temporary storage. An ordinal from one convention cannot simply be wired into the other.

## 5. Resources and scope

There are $O(HN^2)$ class counts. Each needs at most $O(N2^{13})$ scan cells, each with at most 16 children. Thus $O(16\cdot2^{13}HN^3)$ count additions suffice. Each count has at most $1+NH$ bits. A bottom-up implementation retains the class counts plus one scan workspace and $O(N^2)$ effect data. The recursive Rust version can retain up to $H$ active workspaces. A route uses one extra scan with at most that same per-class cost, plus polynomial basis computations (even repeated Gaussian membership tests cost $O(N^4)$ bit operations here). Decoding a whole word charges every pop. The stage, current actor input, optional target and external storage are separate.

This gives a polynomial circuit construction in principle for explicit coordinates, using bounded loops, a full flag array, Boolean adders, conditional swaps and multiplexers over polynomial arrays. There is no unit-cost hidden address operation. The emitted native circuits in this delivery use materialized intervals instead. The Rust geometric engine uses dimensions below 63 and checked 128-bit totals on the tested ranges. The asymptotic statement uses growing integers, with $H$ measured in calls.

[Comparison](evidence/cross.txt) checks every occupied effect and each span maximum at times 1–10 against the independent expanded recurrence in ranks 2, 4 and 6. [Larger runs](evidence/factor.csv) reach rank 12. For a `layer` row the fields are rank, duration, number of candidate signatures including zero counts, maximum, bits, cumulative cached counts and scan visits. A `replay` row specifies rank, duration, singleton start and end, ordinal and recovered chronological word. These are algorithm checks. The general isometry and scan argument above is a written proof.
