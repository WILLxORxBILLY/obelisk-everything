# V · Forgetting even the boundary presentation

**Theorem.** Among the eight wall models of II, each of the following has exactly the same three fibres.

* The bulk twist up to group automorphisms.
* The wall up to monoidal equivalence, even up to categorical Morita equivalence.
* Its unmarked braided Drinfeld centre, with the canonical positive spherical structure.
* A single closed three-manifold invariant on $M=S^3/Q_8$.

If w is the number of negative graph signs, the exact values are
$$Z_{\rm wall}(M)=7-3w,\qquad Z_{\rm bulk}(S^1\times M)=40-6w=26+2Z_{\rm wall}(M).$$

| Class | Number marked | w | Wall | Bulk |
|---|---:|---:|---:|---:|
| Zero | 1 | 0 | 7 | 40 |
| Nonzero mixed coefficient (u,v) | 6 | 2 | 1 | 28 |
| C76 | 1 | 4 | −5 | 16 |

The wall number is a signed three-manifold amplitude. In particular −5 is not a negative dimension. The four-dimensional number has a circle time factor. The three bulk values have precedent in v6 QuaternionPartitionFunction. The wall separation, classification by the reduced centre and exact affine relation are the deductions here.

## Proof

For the unitary pointed category the spherical state sum on a connected closed oriented three-manifold is
$$\frac1{16}\sum_{\rho:\pi_1 M\to G}\langle\rho^*\gamma,[M]\rangle.$$
Indeed an admissible triangle enforces the flat product of two oriented edge labels, every nonempty triangle space is a line, dimensions are one, and an oriented tetrahedron contributes its associator sign or its inverse. Gauge fixing a spanning tree leaves $16^{V-1}$ choices of tree labels for each based homomorphism, cancelled against the vertex factor $16^{-V}$. This is the usual Dijkgraaf–Witten normalization. By [Turaev–Virelizier, Theorem 11.1 and Corollary 11.5](https://arxiv.org/abs/1006.3501) over the complex numbers for spherical fusion categories of nonzero dimension, this is the surgery invariant of the braided centre. Here all dimensions are positive and the spherical structure is the positive one. A braided equivalence preserves it by uniqueness of positive dimensions and pivotal structure (the ratio is a scalar per simple, forced to be one by the dimensions). We need only the established direction from categorical Morita equivalence to equivalence of centres of ordinary fusion categories. No converse about centres of fusion **2**-categories is invoked.

A map $Q_8\to G$ is an endomorphism of Q8 and one of four characters into the nappe. A nonsurjective endomorphism has cyclic image, so factors through the exponent-two abelianization. There are four such maps, with image in $\{1,-1\}$. These give sixteen positive terms. There are 24 automorphisms by choosing the image of i among six possibilities and the image of j among four outside its axis. For each automorphism, varying the character gives the four graph embeddings once each, up to reparametrizing Q8. The classifying map sends the fundamental class to a generator of $H_3(Q_8)$ by the covering calculation in II. So does Z, since it detects the character of order two. Any odd multiple gives the same sign. Hence
$$16 Z_{\rm wall}=16+24(4-2w).$$
By II the group automorphisms already act transitively at each weight. Conversely unequal weights have different closed invariants, ruling out braided equivalence and Morita equivalence. This proves the assertion including the loss of the vacancy, graph names and choice of generating object, **provided that the braided centre itself remains available and the family is known**.

For the four-manifold sum, also choose the commuting circle label. For the sixteen central-image maps all sixteen labels work. A slant along such a label, restricted to a central image, can only contribute a multiple of $L^3$ for a character L of Q8, since both quaternion characters vanish on that image. Evaluation on Z gives zero mod two by direct substitution. These choices contribute 256. For the 96 graph maps the centralizer consists of the four central elements. The two with nappe zero give +1 and the other two give the graph sign. Therefore
$$16 Z_{\rm bulk}=256+192+48(4-2w).$$
This verifies the second identity independently of any circle-sum interpretation. See [the 112 maps and 640 commuting extensions](centre.py).

## Application to the boundary question

If a separately certified net yields a braided category equivalent to this wall centre, for example via the hypotheses of [Evans–Jones, Theorem A](https://arxiv.org/abs/2507.05185v3), its invariant on M determines the orbit. A physical protocol to measure this invariant is additional input. It is not obtained from a scalar entropy. For a fixed comparison, all eight wall categories have 16 invertible simples and global dimension 16. Their centres have global dimension 256. Any statistic depending only on these numbers is constant although the centre invariant varies. This rules out that specific compression without identifying a spin chain, a continuum cone and a 3+1-dimensional spacetime by terminology.

The marked fibre over value one still contains six possibilities. Under binary graph tests two answers cannot suffice there by counting. Three suffice by II. Thus a complete unmarked answer can save **no** worst-case binary graph readings when the requested output is the marked bulk.
