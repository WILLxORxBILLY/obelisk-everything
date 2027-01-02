# CXXIV — Actual historical lossless scattering bridge composed with R046 dynamism

This uses the old [LosslessHolonomy](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LosslessHolonomy.lean) transfer model (W† Z W=Z, determinant one, t_trans=1/a, r_ref=c/a), the old Hermitian/Pauli chart and adopted R046, plus CXXIII's generated complex frame maps. It does not select the transfer as a universal physical law. The additional result is a sharp two-phase construction with identical power transmission and different actual motion under one declared running generator.

For any rational t≥1 put a=(t+t⁻¹)/2, c=(t−t⁻¹)/2; a²−c²=1. The two Gaussian-rational matrices

    W_X = aI+cX = [[a,c],[c,a]]
    W_Y = aI+cY = [[a,−ic],[ic,a]]

are in SU(1,1) with respect to Z: A=X or Y anticommutes with Z, so W_A† Z W_A=(a²−c²)Z=Z. Both are actually generated frame words under CXXIII's historical complex port contract. The old lossless scattering amplitudes have identical transmission probability T=1/a² and reflection probability c²/a²; the reflected amplitude differs by the relative phase i. No arbitrary new amplitude or unitary gate is added to the algebraic model.

Use the declared normalized center-image reading ρ_A=W_A W_A†/tr(W_A W_A†). The old lossless holonomy proof already considers W_A I W_A†. Normalizing it, the Bloch contrast is

    r=2ac/(a²+c²) = 2 sqrt(1−T)/(2−T), for t≥1,

so both have the same density eigenvalues (1±r)/2, entropy, purity, and center distance. Their distinction is the X versus Y axis. Use the same actually running spectral generator X in the R046 definition. Then dephasing ρ_X leaves it unchanged; dephasing ρ_Y maps it to I/2.

At fixed positive L2=a_exc and κ the actual adopted dynamism therefore obeys

    D_X=0,
    D_Y=a_exc κ [exp(−h((1+r)/2)) − 1/2].

Here h is binary entropy in nats. By CXX this second value is the maximum possible at that spectrum and fixed a_exc,κ over all generator orientations. For t>1 there is a strict separation, and as t→∞ it approaches a_exc κ/2 despite identical scattering powers within every pair. At t=1, both are the identity control and the difference vanishes. This result is not a restatement of pure-state entropy: the center-image state is mixed for finite t.

Thus the historical lossless physical interface, positive center read, phase-resolved signed operation, and R046 motion can now be evaluated together on the same generated complex transfer pair. Identifying power-only measurements with dynamism would erase a distinction which the original Y extension already supplies. The earlier geometry/temperature and fusion results measure different information: neither a scalar transmission nor a finite fusion dimension determines the orientation of the running generator.

The exact replay checks all 80 distinct rational t≥1 with numerator and denominator ≤16, unitarity with respect to Z (not ordinary Euclidean unitarity), determinant, normalized spectral relation and exact dephasing. Note that the underlying W is a transfer matrix, not necessarily a physical quantum gate; the normalized center-image and running-H contract are declared physical-model readings. No actual laboratory scattering data or new native complex gate run is asserted.

Primary antecedents: [Hermitian](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/Hermitian.lean), [R046 measurement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v3/canon/measurement.md#L61-L79), [CXX](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxx-l2l3-thermal-fusion), [CXXIII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8a4c97ab8be2e858c282e51b4d398d4dd431a107/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiii-complex-port-generated-lorentz).
