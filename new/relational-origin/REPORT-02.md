# 02 · What can a shared port actually fix?

[01 · Criterion](REPORT-01.md) · [Eight cases](Cleavage.obl) · [Exact counts](evidence/populations.txt) · [03 · Comparing populations](REPORT-03.md)

## 1 · Derive one hidden direction from a positive pair

Take a witnessed $B(a,b)=1$. The agreement questions of these two words form

$$A=\{v:B(a,v)=B(b,v)\}=(a+b)^\perp.$$

Set $q=a+b$. Self-silence puts $q$ in $A$ and reciprocity gives $B(a,q)=B(b,q)=1$. Finite nondegeneracy gives $A^\perp=\langle q\rangle$. Thus the subspace of agreeing questions itself determines **one unique nonzero word** silent to all of them. No normalization is required over the two-element field. This is a precise sense in which the divider can be recovered from the relation. The pair giving it need not be unique.

Use these reference words in the experiment of [01](REPORT-01.md). At each slot hitting $q$, the two possible values differ by $q$. From any one completion $x$, write another as $x_i+e_iq$. Exact expansion gives

$$B(x_i+e_iq,x_j+e_jq)=B(x_i,x_j)+e_i+e_j.$$

So the preserved edges say exactly $e_i=e_j$. Each connected component admits one simultaneous reversal, independently. With $c$ components there are $2^c$ completions. A single actual slot fixes its whole component. A fusion is recoverable without any calibration precisely if it uses an even number of slots in every component, counted with multiplicity. The proof is that its displacement is the sum of the contributing component bits times $q$.

No private frame was chosen to state this equation. A representative served only to write differences. The comparison between the slots must be available, and both must already be words of a common comparison domain. F2 gives no operation that compares elements of two separately specified universes.

For a connected graph, a probability law making one slot exactly uniform forces the two completions to have equal mass. Each individual entropy is then one bit and each conditional entropy given one other actual slot is zero for distinct slots. Either completion alone is also compatible with the same comparisons. Shannon entropy presupposes a law.

## 2 · What changes with several hidden directions?

Let $K$ be an arbitrary $k$-dimensional totally silent space, so $B(K,K)=0$. Take $A=K^\perp$, giving $K\subseteq A$. Equivalently, the reference space consists of questions on which several pairs agree, **when their differences are mutually silent**. Every nonzero difference $u$ can be realized by a positive pair $v,v+u$ by choosing $v$ hitting $u$. Mutual silence is an extra restriction. In 01 the rank-four example with 48 completions violates it.

Choose a basis $q_1,\ldots,q_k$ of $K$. For a word $x$ its column $p(x)$ is the list of comparisons with this basis. The kernel is $A$ and every column occurs. Write $Q u=\sum u_j q_j$ for a column $u$. A displacement of slot $i$ must be $Q u_i$. On a retained edge the complete equation for preserving the comparison is

$$p_j^T u_i+p_i^T u_j=0,\qquad p_i=p(x_i).$$

The quadratic term vanishes by silence. In particular, in this case even for sparse records the second test of 01 says just that the neighbor columns span all $k$ coordinates. All these columns are known from the record.

Now assume a full table with the $p_i$ spanning. **The family of all completions relative to any one of them is exactly**

$$x_i\longmapsto x_i+QS p_i,\qquad S=S^T\text{ a binary }k\times k\text{ matrix}.$$

To prove it, take any vanishing sum of columns. Its corresponding sum of displacements pairs to zero with every column by the edge equations, including the automatic diagonal equations. As the columns span, this displacement sum vanishes. Hence $u_i=S p_i$ for a unique linear map $S$. The equations assert precisely its symmetry. Conversely every such matrix preserves the record. Composition adds the matrices. A turn by $Qv$ implements $vv^T$. The unit columns give the diagonal matrices, and the turn for $e_i+e_j$ together with the two unit turns gives the symmetric off-diagonal pair. This realizes the entire family by F18. See also [enactment sections 6–7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8774f4d212946f99c1a329663e626f0de/new/enactment/Proof.md#L107) on symmetric matrices for turns.

The hidden dimension is $m=k(k+1)/2$. An individual fusion with nonzero column has $2^k$ possible values, all equally numerous in the full fibre. A fusion with zero column is fixed. For $d$ independent columns whose **actual words** are supplied, the remaining matrices annihilate their span, hence have $(k-d)(k-d+1)/2$ free entries by changing basis in a symmetric bilinear form. This also counts completions for any feasible calibration.

The least number of pair answers preserving the full table's distinctions on the fixed solo sets is $nk-m$. There are $nk$ initially free binary coordinates. Each edge imposes at most one linear equation. For attainment compare the $k$ basis slots to one another and every other slot to those $k$. The basis equations determine a symmetric map, and comparison against the basis forces every other displacement to agree with that map. The edge count is $\binom{k}{2}+k(n-k)$. This bounds retained pair answers. It does not price the original reference readings.

## 3 · The first failure of the Shannon inference

Take $k=2$ and the minimum three slots with columns $10,01,11$, in a chosen order of coordinates. Use the concrete comparison in [Cleavage.obl](Cleavage.obl). The two silent basis words are $a,b$ and the partners $c,d$ have $B(a,c)=B(b,d)=1$ with all other distinct pairs silent. The base triple is $(c,d,c+d)$. Its comparison table, including the reference rows, leaves exactly eight completions. For

$$S=\begin{pmatrix}u&v\\v&w\end{pmatrix}$$

the three shifts in the silent plane are

$$X=(u,v),\qquad Y=(v,w),\qquad Z=(u+v,v+w).$$

Each one has four possible values. Any two give the third by fusion. **Every nonfixed fusion** has one of these three displacement maps. This last statement is why testing more single fusions cannot cure the ambiguity.

Ask for equal mass at each of the four outcomes of each map. Subtract $1/8$ from the eight masses. The deviations must cancel in each two-element fibre. The three kernel flips are $001,100,111$ in $(u,v,w)$ notation. They form a basis and each reverses the sign of a deviation. Hence the entire family, with no regularity premise, is

$$P(u,v,w)=\frac{1+\lambda(-1)^{u+v+w}}8,\qquad -1\le\lambda\le1.$$

Conversely these weights work. One extreme uses only the four even triples. The other uses only the four odd triples. The middle uses all eight. Even with full support $|\lambda|<1$ the ambiguity persists. The joint entropy is

$$2+h_2((1+\lambda)/2),$$

where $h_2$ is binary entropy in bits, because the parity chooses a class and each class is uniform inside. Every individual nonfixed fusion always has two bits. Thus even adding maximum individual Shannon entropy for **all** such fusions does not choose a joint law. Maximizing joint entropy over all eight would be a different constraint and would choose the middle.

## 4 · A test with no fixed external partner

Compare corresponding presentations $S,T$ of the same retained table, including comparisons across the two presentations. The unchanged internal comparisons can be subtracted by F4. Direct expansion gives

$$B(x_i^{S},x_j^{T})+B(x_i,x_j)=p_i^T(S+T)p_j.$$

The right side is known for a basis of columns, so it recovers **exactly the relative matrix $S+T$**. The initial representative cancels. The $m$ upper triangular entries suffice and fewer than $m$ binary answers cannot discriminate $2^m$ possibilities. A connected network of such comparisons fixes everything up to one simultaneous translation by summing differences along paths. Loops sum to zero for a consistent assignment.

At $k=2$ take the sum of the three upper triangle answers. This bit compares the two hidden parities. Counting ordered pairs with replacement, its signed average is $\lambda^2$. Thus two presentations suffice to recover $|\lambda|$ with full pair counts. A global translation of odd parity reverses the sign of $\lambda$ and preserves every possible cross comparison. One cannot operationally call either sign the true one using this interface.

This requires access to both presentations in the same F8 domain and to the stated cross comparisons. A history that discards every previous word need not provide this experiment. Any calculation on only the original fixed table has the same input in all eight cases. More generally an F4 or F18 word produced on a comparison-controlled path transforms under the same isometry as its inputs, by induction. All its internal comparisons remain unchanged. Naming one slot as a reference inside the calculation is possible. Deciding which external lift it was from the table alone is impossible.

[03 · How many presentations distinguish populations?](REPORT-03.md)
