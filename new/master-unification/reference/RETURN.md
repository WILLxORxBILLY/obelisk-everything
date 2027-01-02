# The same exchange solves coherent recovery for every phase grouping

[Core XI recovery and previous cases](odd/PHASE.md) · [Reader and prices](READER.md) · [Crossed test](CROSSED.md)

**Theorem.** On one Ω₂ₘ₊₁ designate a receiver and partition the 2m helpers into arbitrary phase groups of sizes d₁,…,dₛ. Use one unknown J phase per group, unrestricted neutral shared control among helpers, at most M classical messages to the receiver (M≥1), no prior entanglement or feedback across that cut, and arbitrary final correction. The exact best entanglement fidelity, testing recovery on half of a maximally entangled input, is

    c = Π_g binom(d_g,d_g/2)/2^{d_g},     taking an odd factor as zero,
    F = [min(M,128) + 2c min(64,max(0,M−128))]/256.

The same protected read and controlled exchange alphabet attains this value. No terminal phase direction is needed for the measurement. The final signed correction is separately supplied. The [permutation decoder](odd/README.md) and unrestricted Bell read require a different contract.

## Proof from continuations

The helper ensemble conditioned on the missing correction s is uniform on the joint character space Πₛ of Jₐ^⊗2m with character (−1)^B(a,s). Each s is equally likely. Pair helpers arbitrarily to see this by Bell labels, or use

    Πₛ = 2^−8 Σₐ (−1)^B(a,s) Jₐ^⊗2m .

These tensor powers are an honest representation because all central signs cancel. Each projector has trace 16^(2m)/256. The outputs conditioned on the character are related by Jₛ and the ensemble decomposition works with external references. As in [the message bound](odd/PHASE.md), the entanglement fidelities of any one correction channel on the 256 word errors sum to one. Guessing the likeliest word is optimal, so at most M guesses suffice and no better nonunitary correction exists.

All W=h⊥ terms survive the phase average. Every other word reverses every cell's J sign in the complexified calculation. Such an entry preserves group weights exactly on the projector Z onto arrays balanced in **each** group. Thus averaging maps every hot word power to that same power times Z. The projector is real, commutes with the full character family and has normalized trace c.

The seven paired probes aggregated over any m disjoint pairs therefore recover the entire coset {s,s+h}. Inside Z the full distinction survives. Outside Z exactly the coset survives. For clarity the averaged projector equals

    Z Πₛ + (I−Z)(Πₛ+Πₛ₊ₕ)/2.

Every balanced string has J^⊗2m eigenvalue +1, so only B(h,s)=0 is possible there. To see uniformity within this half, tr(Z Jₐ^⊗2m) vanishes unless a=0 or h. Expand Z in simultaneous J eigensign projectors and use local trace orthogonality. The two exceptional traces both equal tr Z. Thus the conditional mass in Z is 2c for each cool s and zero for every hot s. One first guess in each coset buys 1/256, a second guess buys 2c/256 in each of the 64 cool cosets and zero elsewhere. Since c≤1/2 this proves the formula, including achievability by coarsening outcomes.

## Physical realization

Read the seven W characters on each helper pair, with no SWAP. They commute with every local J. Then measure relative −JᵢJⱼ signs on a spanning tree. **Do not** resolve an absolute eigensign. This projects onto unordered arrays {t,−t}. Each hot word reverses all signs and commutes with these projectors. Balance is decidable on the unordered array. On acceptance, match opposite signs inside each group. On such a matched pair the active-plane exchange coincides with J₉₆⊗J₉₆ on that sector. The product of the m exchanges gives exactly the missing hot character J₉₆^⊗2m. One shared address controls the product and is mixed by H at both ends. These operations return Q identically by the [pair construction](READER.md). In particular the attaining effect has a real implementation without an arbitrary invariant projection primitive.

For serial issue the first read uses 28m K, 48m rotations and 14m H. The relative tree adds 2m−1 relative comparisons. On balance add m controlled active exchanges and two address H, plus the classical coset logic and final correction. Measuring intermediate records is allowed on helpers and leaves physical records. A single shared protected Q is enough. A nonzero improvement over the coset ceiling requires touching every helper with a coupling breaking its individual phase symmetry, since every differing term reverses all signs. Thus m pair exchange slots on some branch are sharp in the fixed-pair menu for M>128 and c>0.

One singleton phase group suffices to eliminate the entire gain. With m independent helper pairs c=2^−m. With one common phase c=binom(2m,m)/4^m. This is also the balance factor in the [quartet formula](distance/POOL.md) after counting four copies per terminal. The subtraction in that formula is essential because the read there must distinguish two fourth harmonics, whereas here just one remaining sign is needed.

An initial source independently rephased at **each preparation** cannot use the same cancellation to see the hidden quartic. Exact recovery with the helper cut and visibility of a statistic under pooled acquisition remain distinct targets.

## Core XII extension to quantum messages

[Core XII §§1–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/76dbd9d73b7e1512726ed192987ba284b0ac640c/new/joint-acquisition-frontier/core-concordance-v1/PARITY-DESCENT-AND-COHERENT-RECOVERY.md) independently establishes the fixed partition law, the reference-cut obstruction and the unrestricted program price. We count the partition statement as overlap. Its unrestricted program argument alone would miss the phase ceiling.

Allow M classical values and a neutral Q-dimensional quantum program with no other communication. Require the sender channel to be invariant, including its program output. Then the theorem holds with **M replaced by MQ**. This is stronger than a message-count argument because nonorthogonal programs are allowed.

Indeed the receiver fidelities define a POVM Eₛ on the direct sum of M program spaces by the same channel-sum identity, tested on every program state. For one coset {i,j} put t=tr(Eᵢ+Eⱼ), and let p be the fraction on Z (2c on a cool coset and zero otherwise). In the unresolved part the two averaged inputs coincide, giving at most (1−p)‖Eᵢ+Eⱼ‖. In the resolved part allow optimal separate programs, giving at most p(‖Eᵢ‖+‖Eⱼ‖). These are contributions before division by 256. Both bounds apply to general joint sender instruments by linearity on the two orthogonal sectors. Their sum is at most

    (1−p)min(t,1)+p min(t,2).

Summing t gives MQ. The first unit in each of 128 cosets has slope one, the next unit in 64 of them has slope 2c, the rest have slope zero. Integer MQ fills these segments exactly with the previous code using orthogonal labels. This proves sharpness. A quantum message carrying an oriented reference would violate the neutral-output assumption.

## Direct three and four register controls

[physical.py](physical.py) constructs both signed matrix tables from the seven native rows. With f the indicator on 0,1,2,4,8,15 and P=ffᵀ/6 it checks 135 absolute nonidentity coefficients of 1/3. In the real pair Bell basis the 256 blocks of Ω₃ are W_b/(6·16³), with

    W_b = Σₐ (−1)^B(a,b) tr(Jₐᵀ ffᵀ) Jₐ = 16 J_b ffᵀ J_bᵀ.

All 256 matrices are checked entrywise. Each has trace 96, is symmetric, and squares to 96 times itself. The pair marginal is uniform, hence so is every proper marginal by permutation symmetry. This explicit common-basis mixture is separable across the cut and partial transpose on the single register fixes it. All pairings agree by permutation symmetry. Conjugating each block back gives the original pure state. The [independent full stabilizer census](distance/flat.py) supplies the nearest mixture control.

For the reference-encoded Ω₃ channel the Choi density on four registers is Σₐ Jₐ^⊗4 /16⁴. In the Bell × Bell basis it is diagonal with entries (H Hᵀ)_{ij}/16⁴ for Hᵢₐ=(−1)^B(i,a). The exact 256² diagonal entries are checked. Each even cut is a mixture of equally labelled Bell projectors. With four separated parties an even cut can put receiver and reference on opposite sides. No branch of local operations and classical communication can produce an entangled pair across that cut. This reproduces the obstruction in [Core XII §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/76dbd9d73b7e1512726ed192987ba284b0ac640c/new/joint-acquisition-frontier/core-concordance-v1/PARITY-DESCENT-AND-COHERENT-RECOVERY.md) on the same signed fixture.
