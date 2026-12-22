# Which hidden messages can be read without disturbance?

**Follow-up to [The cost of changing partners](Pairing.md)**

There are two ways the list of future questions can grow. A new pairing may join previously separate components. It may also make a hidden sign accessible for the first time. Only the second mechanism can reveal a private message while preserving every old observable on every input.

This uses the question posed by the [parallel coding investigation](/Users/will/Developer/obelisk-v6-wt/invariant-reduction/theorem.md#L1). We give a direct one-use proof for nested pairing families. No asymptotic limit or shared reference is used.

## The claim

Keep the Hermitian, scalar-complete-product, noncommuting assumptions of §5 in the [main proof](Pairing.md). Each of $H\subseteq H'$ is a nonempty union of perfect matchings on the same labels. Write $B\subseteq R$ for their generated observable algebras. One can prepare any state, including in either occupied sector. Require every message to have **exactly the same old state**, meaning identical expectations on $B$. Allow a new decoder to measure any effect of $R$. This is stronger access than selecting one pair. The optional protection condition requires the nonselective measurement to preserve $B$ on every input.

Set $r=2^{c(H)-c(H')}$, the increase factor in quantum block dimension. Set $f=2$ if both triangle signs occur, $H$ is bipartite, and $H'$ has an odd cycle. Otherwise put $f=1$. Then the largest number of perfectly readable private messages is

$$
\boxed{K=rf,\qquad K_{\rm protected}=f.}
$$

In words, one private bit becomes available per component merger. At most one additional bit can be read while preserving every old test for every input. When it exists, it comes from a central sign.

## Why these are the exact counts

**The inclusion.** Fix a common matching in $H$. The products of its pairs within the old components, up to fixed signs, give the $c(H)-1$ independent central labels from the main proof. Each new component product is a product of its constituent old ones. Thus the new labels group $r$ old labels together. In one fixed full triangle sector work in a single irreducible copy of the complete algebra. Its dimension is $2^{n-1}$. The old blocks exhaust that dimension exactly, so each occurs once. The same is true for the new blocks. Consequently within a new block the old algebra is precisely the block diagonal algebra of $r$ matrix blocks, each once.

If the old graph already sees the sign, the two sectors are already separated. If neither sees it, redundant representation copies can be discarded. If only the new graph sees it, there are two new copies of each group with the same old restriction. One may choose bases to identify the corresponding old matrix algebras, since each acts irreducibly once in each copy. Hence for each group of old labels the inclusion has the form

$$
\bigoplus_{j=1}^r M_d\ \longrightarrow\ \bigoplus_{b=1}^f M_{rd},
\qquad (X_j)\longmapsto (\operatorname{diag}(X_1,\ldots,X_r))_{b=1}^f.
$$

**Unprotected upper bound.** For any codeword let $\rho$ denote its new block density matrices. Let $\sigma_j$ be the common old matrices (with their weights), summing the diagonal blocks across the $f$ copies. Within any new block, $\rho_b\le r\,\operatorname{diag}((\rho_b)_{jj})\le r\,\operatorname{diag}(\sigma_j)$. The first bound is Cauchy–Schwarz applied to the sum of the $r$ vectors $\sqrt{\rho_b}P_jv$. The right hand side across all groups and copies has trace $rf$ and is independent of the message. Pair it with each decoding effect and sum. Perfect decoding gives $K\le rf$.

**Attainment.** Within one group choose one unit vector $v_j$ in each old block. The $r$ vectors $r^{-1/2}\sum_{j=1}^r \exp(2\pi i jk/r)v_j$ for $k=0,\ldots,r-1$ are orthogonal and have identical old diagonal blocks. Use them separately in each new copy. This achieves $rf$.

**Protected upper bound.** Each old projection is fixed by the nonselective channel in the Heisenberg picture. The Kraus operators therefore intertwine that projection with itself. This follows by applying the channel to the projection and its complement on the two corresponding subspaces. Every outcome effect must commute with $B$. Within $R$ this leaves only scalars on the old blocks in each new copy. Thus the decoder can see a classical pair consisting of the old label and the copy. Pick any old label with positive common weight. All messages occur at that label, and perfect decoding requires disjoint sets of copy indices there. At most $f$ messages fit. Measuring the new copy label attains $f$ and preserves every old observable.

## Two controls on six labels

* **One pairing to the alternating cycle.** $P\to P,Q$ joins three components into one. Four private messages can be distinguished. A decoder preserving the entire old algebra on every input can distinguish only one.
* **The alternating cycle to the triangle.** $P,Q\to P,Q,R$ joins no components. If both signs occur, two private messages can be distinguished, even with protection. A measurement of the Hermitian central sign $iU_{12}U_{23}U_{13}$ leaves the old observables unchanged. The specific edge $13$ also distinguishes the two prepared states in §6, but its projective measurement need not protect the old algebra. The bipartite alternative $R'$ reveals neither kind of message.

Preparation access matters. If writers may use only products of the pair operations starting in a fixed full sign sector, they cannot populate the second sign. Reading and writing are separate capabilities. The [November steering question](/Users/will/Developer/turn-master-1/history/STEERING_SESSION/record/transcript_verbatim.md#L50742) asks for both.

This is a written proof. An [independent inclusion check](check_access.py) tested 97,890 additions of a single matching across the two six-label realizations. Its [log](check_access.log) records the branching counts. It removes redundant representation copies before calculating multiplicity. The information bounds use the proof above.
