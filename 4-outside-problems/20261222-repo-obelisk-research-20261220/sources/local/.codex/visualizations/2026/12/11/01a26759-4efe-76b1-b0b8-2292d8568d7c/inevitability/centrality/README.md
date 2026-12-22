# When can the charge move through every operation?

**Obelisk · 11 December 2026**

The [original exchange law](../ChargeBase.lean#L25) assumes the charge commutes with every generator. **That assumption follows in finite systems with four or more labels.** Both qualifications are sharp.

## 1. One condition on reversible operations

For each label $i$ let $g_i$ be a reversible operation. Assume that for every ordered pair of distinct labels the comparison of the two orders gives the same operation $z$.

$$
g_i g_j (g_j g_i)^{-1}=z\qquad(i\ne j).
$$

In particular, the comparison cannot depend on which label came first. No commutation, scalarity or nontriviality of $z$ is built in. This condition is stronger than symmetry up to renaming the apparatus. In that weaker situation a relabeling can transport the defect itself to a different operator.

**Theorem.** With at least four labels, $g_i z=z g_i$ for all $i$ in any finite group, or among the units of any finite-dimensional algebra over a field. In particular this holds for invertible matrices of any fixed finite size. Also $z^2=1$ by comparing both orders. In complex unitary representations the two possible eigenspaces of $z$ are invariant, with either allowed to be absent.

[Lean source](Centrality.lean) · [Axiom log](proof.log) · [Replay](run.sh)

## 2. Why it follows

Write $C_i(x)=g_i xg_i^{-1}$, $C_z(x)=zxz^{-1}$ and $z_i=C_i(z)$. Reverse a product of three distinct generators by the two possible sequences of adjacent swaps. Keeping each multiplier on the left gives

$$
z z_j z=z_i z z_k.
$$

For any two proposed middle labels, choose two others as the outer labels. Cancellation shows all $z_j$ coincide. Call this value $w$. The comparison now says $zwz=wzw$.

Start with $w_0=z$ and $w_1=w$. Every generator moves the sequence forward by the same step. Indeed if $C_i(w_{m-1})=w_m$ for all $i$, then whenever $i\ne j$,

$$
C_i(w_m)= C_i C_j(w_{m-1})=C_z C_j C_i(w_{m-1})=C_z C_j(w_m).
$$

Using the same third label $j$ for two choices of $i$ proves independence. It also shows $C_z(w_{m+1})=w_{m+1}$ for every $m\ge1$. Thus $z$ commutes with the entire sequence from $w_2$ onward.

In a finite group conjugation permutes the finite forward orbit, since its restriction is injective. In a finite-dimensional algebra use the linear span of this orbit. Conjugation is injective on that invariant span, hence surjective there. Either way the image under two steps still contains $w_1$. Thus $z$ commutes with $w$. Cancel the common factor in $zwz=wzw$ to get $z=w$. This is the desired centrality.

## 3. Exact counterexamples

**Three labels.** Use the four binary vectors in $\mathbb F_2^2$. Let $T$ cyclically permute the three nonzero vectors and take $u\ne0$. The three permutations $x\mapsto Tx$, $x\mapsto Tx+u$, $x\mapsto x+u$ have the common defect $x\mapsto x+u+Tu$. This translation is conjugated to a different translation by $T$. The [Lean example](Centrality.lean#L161) checks all six ordered exchanges. Replacing each permutation by its permutation matrix gives a finite-dimensional unitary counterexample.

**Infinite dimension.** Take a shared ray $0,1,2,\ldots$ and give every label a private arm $\ldots,(i,-2),(i,-1)$. Each $g_i$ shifts its own arm into the shared ray by one step, also advancing the shared ray and fixing all other arms. It is a permutation. In opposite orders the two products disagree only on $(i,-1)$ and $(j,-1)$, where their outputs 0 and 1 are swapped. Every distinct pair therefore has the same defect $z=(0\ 1)$. But $g_i z g_i^{-1}=(1\ 2)$ for every $i$. This works for any label count. The corresponding permutations of an orthonormal basis give unitary operators in infinite dimension. Lean verifies the ray identities for arbitrary labels, not just the [bounded sample](examples.log).

## 4. Which word equations are inevitable?

For $n\ge4$ take the group $W$ presented by the comparison law alone. Let $N$ be the smallest normal subgroup containing every $g_i z g_i^{-1}z^{-1}$. Then

$$
N=\bigcap_{\rho\,\text{finite image}}\ker\rho
 =\bigcap_{\rho\,\text{finite-dimensional complex unitary}}\ker\rho.
$$

Indeed every such representation kills $N$ by the theorem. Conversely $W/N$ is exactly the central presentation in the [classification](../Classification.md). Its integer coordinates and charge bit separate every nonidentity word in a finite quotient, by taking an adequately large even modulus. Its left regular action gives a finite-dimensional unitary representation separating the same word. This proves the reverse inclusions.

Thus the word test in the classification applies even if centrality is dropped, as long as the question concerns finite groups or finite-dimensional complex unitary realizations. It ceases to classify arbitrary realizations. The infinite ray exhibits a word invisible to all those finite realizations and nontrivial in $W$.

## 5. What makes a nontrivial charge unavoidable?

In a finite-dimensional unitary realization with at least four labels, let interventions be pair products and allow every input state. Permit the spectral tests of those same pair operations. Enlarge the tests, if desired, to any effects in their generated algebra. Then these three conditions are equivalent.

1. Some two pair interventions can be told apart by an allowed test on the same preparation.
2. $z\ne I$.
3. For every two pair interventions sharing exactly one label, some preparation distinguishes them perfectly using the spectral test of the first intervention.

If $z=I$, all generators commute. Every pair intervention fixes every allowed effect by conjugation, proving 1 implies 2. If $z\ne I$, take its nonzero $-1$ sector. Overlapping pairs $P,Q$ anticommute there by the [exchange calculation](../ChargeBase.lean#L57). Take a unit eigenvector of $P$ in this sector with eigenvalue $\lambda$. Applying $P$ leaves this eigenvalue unchanged. Applying $Q$ changes it to $-\lambda$. The outcomes are distinct since $P$ is unitary. This proves 2 implies 3, and 3 implies 1.

**External readout changes the answer.** On a register of initially zero bits let each $g_i$ flip bit $i$. Each generator changes total parity. They all commute, yet reading the external bit pattern distinguishes every generator perfectly, and distinguishes every unordered pair of flips from every other. This extra readout lies outside the algebra generated by the flips. Perfect external distinguishability therefore cannot force the minus sector.

Sections 4 and 5 are written proofs. Lean checks the group and linear centrality theorems and both sharp counterexamples. [Python](examples.py) independently evaluates the small examples. Run `bash run.sh` with the original built Mathlib path or pass an Obelisk v6 checkout as the first argument. Run `python3 -B examples.py` for the arithmetic controls.
