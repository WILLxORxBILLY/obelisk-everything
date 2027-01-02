# The second encoder product cannot lower the inverse degree

[Blueprint 33 handoff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d75c6f61cfb57a47a90dbd2bfa04551af0d3324/new/blueprint-demand33/HANDOFF.md) · [Earlier one-product result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d75c6f61cfb57a47a90dbd2bfa04551af0d3324/new/blueprint-demand33/SENDER.md) · [Exhaustion](census.cpp) · [Synthesis](inverse.py) · [Second checker](replay_inverse.py)

**Theorem.** On the 231 live keys the minimum possible Boolean degree of an inverse from eight bits is exactly four, even when two sender products are available. In fact the lower bound holds for **six affine readings plus two arbitrary bits**, even with arbitrary values of the inverse at unused addresses. The receiver recovers the key. This is stronger than recovering an instantaneous reply. It also applies to truncated record choices that separate all command futures, because iterated pop distinguishes the keys.

One product attains the bound. [Independent interpolation](inverses/inverse.json) uses Blueprint's eight-bit one-product chart and 33 products, 147 XORs in a direct expansion. [Native verification](inverses/Inverse.obl) tests every recovered pin on every live key, the joint cover, and a failed deletion. No optimal count for a degree-four inverse follows. Even with unrestricted sender, degree two is impossible. Input pin 9 is one on 35 keys, so the extended decoder bit has weight between 35 and 60. A nonzero quadratic on eight bits has weight at least 64 by the [elementary polynomial bound](../discovery-uniform/PROJECTION.md).

## A fibre test for all possible label assignments

By eliminating at most two product directions from the output, six independent linear combinations are affine on the input pins. Their linear parts have rank six, since any further dependence would permit only 128 labels. Changing affine coordinates on the message preserves inverse degree. Use six prefix bits u and two remaining bits p,q. Every prefix has at most four live keys. For any requested scalar parity of the raw pins, a cubic inverse must take the form

    D(u,p,q) = A(u) + p B(u) + q C(u) + pq T(u).

Here B,C are quadratic or lower and T is affine. In a full cell T is the XOR of its four answers. At least 39 cells are full because there are only 25 holes. More than half a cube determines an affine function uniquely if it exists. This argument works simultaneously for all ten pins.

[Census](spaces.txt) enumerates all 53,743,987 four-dimensional kernels in ten dimensions by reduced echelon bases, exactly once. It reads the raw 64 KiB controller and subtracts the copied key. Exactly 357,760 spaces pass the capacity bound. Only 2,432 admit the required affine XOR vector on all full cells.

For **every** survivor [a short certificate](inverses/obstructions.json) gives an output parity and eight prefixes forming an affine three-flat. Each of the eight has at least three admitted keys and T=0. At seven of the prefixes the parity is constant on the admitted keys. Affinity in p,q forces B=C=0 there. The XOR over a three-flat of any quadratic vanishes. Consequently B=C=0 at the eighth prefix, where the records must actually distinguish opposite parity values. This contradicts covers regardless of how the four labels were permuted or what answer was written into a hole. For the first kernel 385,2,708,8 the variable prefix is 56. The seven constant neighbours are 32,36,40,44,48,52,60. The parity selects pivot 708's leading pin.

The search eliminates all quadratic coefficient variables and then finds the short contradictions. The second verifier uses no elimination. It reconstitutes the keys directly from response bytes, independently groups the cosets, enumerates all 128 scalar affine candidates, and checks the displayed eight-point patterns. The full census is a finite machine calculation. The eight-cell argument is a mathematical implication. The result also persists with independent payload bits sent **unchanged in additional positions** by fixing them. Mixing the payload into arbitrary output coordinates requires a separate argument.

## Where the extension fails

[Five affine outputs](five.cpp) leave eight completions per prefix. A cubic inverse then has a constant triple derivative. Of 109,221,651 kernels, 10,675,152 have capacity eight and 420,048 obey that derivative test. A [further necessary test](second.cpp) asks for the pairwise products of five omitted pins to have degree at most six. Their sums over all three-bit suffixes have degree at most three on five prefix bits. Therefore their total XOR and first moments vanish. For two missing labels with known XOR z the possible second moments vary by the linear terms of the products of v and v+z. Three or more holes are relaxed to arbitrary pair moments. This leaves **419,280** spaces. Passing this relaxation does not supply an inverse. Cubic recovery with three sender products remains open.
