# Scalar certificates and a forced worst branch

[Kernel proof](Star.lean) · [Replay](verify.sh) · [Original certificate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/README.md)

For $n=2t$ disclosed binary coordinates write $N=\binom n2$ and $m=N-t=2t(t-1)$. Three verified statements are especially useful.

* [Star.certificate](Star.lean#L723) applies to **any** list of sound scalar comparisons, with repetitions and either polarity. If its labelled equations uniquely determine the alternating law among those with trivial radical, its length is at least $m$.
* [Star.worst](Star.lean#L807) applies to **every** finite deterministic interrogation tree for which the actual positive comparisons alone must certify the law on every run. Some admissible law forces at least $m$ silent answers **and** at least $m$ positive answers in that same run. Thus the worst case needs at least $2m$ attempts. At ranks four and six this gives 8 and 24.
* [Star.available](Star.lean#L839) and [Star.signed](Star.lean#L883) justify a different acquisition regime. When both polarities are retained, the entire restriction to a coordinate hyperplane suffices to choose one coefficient of the final row that can safely be omitted. Every other coefficient together determines the law.

The proof uses Lean 4.36 and Std. From this directory run `bash verify.sh`. It checks all declarations, treats warnings as errors and prints 13 dependency reports. Neither a computer algebra oracle nor a Pfaffian identity is assumed. The law indicator inside the proof is a classical mathematical predicate. It gives the hardware no decision primitive.

## Independent proof of the certificate lower bound

The source uses the degree of the Pfaffian to show that a short receipt list leaves even parity. Its argument works because over the binary field the determinant and the square of the Pfaffian agree, each Boolean value equals its square, and affine substitution cannot increase degree. A direct proof of even parity avoids both determinant identities.

[The coordinate space](Star.lean#L8) has pointwise XOR. Alternation is expressed by self-silence, symmetry and additivity in the second argument. Symmetry follows from expanding self-silence on a sum in the usual definition. [Star.equivalent](Star.lean#L706) proves that trivial radical is equivalent on a finite coordinate space to representation of every linear functional by pairing with a vector. Its proof uses expansion in the disclosed basis and the finite injective-to-surjective counting argument.

**One vertex.** Fix a nondegenerate $B$, let $f(x)=x_i$ and let $a$ represent $f$ under $B$. Thus $B(a,x)=f(x)$ and $f(a)=0$. For any linear $g$ change the law to

$$B'(x,y)=B(x,y)+f(x)g(y)+g(x)f(y).$$

If $g(a)=1$, then $B'(a,y)=0$ for all $y$, and $a$ is nonzero. If $g(a)=0$, the shear $Sx=x+g(x)a$ is an involution and $B'(x,y)=B(Sx,Sy)$. This proves [Star.star](Star.lean#L74). The shear is a change of variables in the proof. The interrogator never has to discover or implement it.

**Two incident edges.** Write $W_{ij}$ for the update with $f=x_i,g=x_j$. Consider the four laws $B+\epsilon W_{ij}+\delta W_{ik}$. If one is nondegenerate, take it as origin. The preceding result gives the nondegeneracy indicator $1+\epsilon a_j+\delta a_k$ in these coordinates. Its XOR over the four laws vanishes. If all four are degenerate their XOR also vanishes. This is [Star.face](Star.lean#L132).

**Arbitrary edge sets.** Let $D_E P(B)$ be the XOR of $P$ over all choices of toggles from a list $E$ of distinct coefficient edges. Any set of more than $t$ edges on $2t$ vertices contains a pair with a common endpoint. By partitioning the resulting cube into the four-point faces just proved, its XOR for the nondegeneracy predicate vanishes. See [Star.constant](Star.lean#L213).

**Adding receipts.** A scalar test $q$ of agreement with a labelled bit is affine in these coefficients. For each edge $e$ it has a fixed difference $d_e=q(B+W_e)+q(B)$, independent of $B$. For any Boolean $P$, [Star.expand](Star.lean#L295) gives the exact recurrence

$$D_E(qP)(B)=q(B)D_E P(B)+
  \sum_{e\in E}d_e D_{E\setminus\{e\}}P(B+W_e).$$

Indeed each selected edge's contribution to $q$ is counted over precisely the subsets that contain it. Consequently the XOR of nondegeneracy times $r$ agreement tests vanishes whenever $|E|>t+r$. This is [Star.even](Star.lean#L330). It works even for affine filters more general than scalar comparisons.

If a target is isolated by its equations, take its coefficient array as the origin of the complete edge cube. Only the empty subset of toggles can still pass. Every nonempty subset changes the first selected coefficient, which no other selected edge can restore. [Star.one](Star.lean#L394) verifies this step. Thus the XOR equals one, and $N\le t+r$. This yields the claimed lower bound without any assumption on the choice of labels.

## Acquisition adversary

The binary tree contains every permitted next query explicitly. At a node maintain the admissible laws satisfying the zero answers so far. Take the zero branch whenever it leaves at least one such law. Otherwise every survivor already implies the one answer, so take that branch without shrinking the set. [Star.adversary](Star.lean#L543) performs this induction for an arbitrary nonempty prior. At termination some law is still present. Every law compatible with the zero answers satisfies all the one answers.

Correctness requires that the one answers alone determine this law. Hence the zero answers alone must also determine it. Apply the scalar lower bound to both disjoint sublists. The proof constructs a standard law to witness nonemptiness of the prior, including the zero-dimensional edge case. The adversary shows existence of an actual worst input. It supplies no search or completion oracle to the acquiring party.

This bound also covers a policy returning a selected subfamily of positive observations, since the whole positive list includes that subfamily. A policy that signals information through scheduling or a non-scalar sensor outside the tree needs a different test. With a count of scalar attempts, every silent operation is charged. For a known law and an unknown state the prior and unknown are different.

## Omission in the signed regime

Choose a coordinate $i$. The known hyperplane restriction permits a search over nonzero vectors $a$ with $a_i=0$ in its radical. Such an $a$ exists by representation of $x_i$ under the full law. For any such $a$, global nondegeneracy forces $B(e_i,a)=1$ because all other coordinate tests on $a$ vanish. Choose any $j$ with $a_j=1$. Reading the remaining last-row entries suffices because

$$B(e_i,e_j)=1+B(e_i,a+e_j).$$

Every coefficient on the right belongs to the observed row or the known zero diagonal. The proof of [Star.signed](Star.lean#L883) shows that agreement of two admissible laws on those observations implies equality as functions. [Star.restrict_form](Star.lean#L819) ensures that the chosen radical witness is shared by laws with the same restriction. The count is $N-1$ for positive even dimension. This argument is about the data required for inference. It does not implement the radical search, install basis ports or guarantee that all prescribed comparisons actually happened.
