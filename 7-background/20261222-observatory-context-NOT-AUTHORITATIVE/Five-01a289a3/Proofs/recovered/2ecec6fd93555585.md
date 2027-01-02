# What the calibration keeps

This audit covers the interval 20:06–20:36:09 Chicago on 12 December 2026. It complements the [delayed memory proof](WhatChargeRemembers.md). The three uses of charge below have different units. A binary sign on a route, a conserved continuous phase charge and a price per bit cannot be exchanged without an extra rule.

## A tensor can ignore a readable phase

The [neutral packet argument](../inputs/contact/README.md#the-half-turn-theorem) uses reproducible responses, symmetric contact increments, fusion with flux balance, and control of comoving spectators. The unlike reactions $(p_+,q_-)$ and $(p_-,q_+)$ can still belong to different reaction components. Each admits its own gain. At equal lab energies $p^0=q^0=E$, equality of the positive packets' two $00$ increments joins the gains, since each increment is $E$ times its gain. A proper half-turn exchanging $p,q$ supplies equality in an isotropic background **if** the preparations and apparatus are rotational images. Equal energy by itself allows gains 1 and 2.

Let $P(v)=vv^\top/v^0$. Suppose each bank of equal-velocity packets can be removed, leaving a preparation fixed by the other bank’s marginal. Write $J,L,R,B$ for joint, left-only, right-only and empty responses. Then $J-L-R+B$ is proportional to both $P(p)$ and $P(q)$, hence zero for distinct velocities. Tracing out either bank in the code $|s,\bar s\rangle$ kills all route coherences. The two exchange phases therefore have identical tensor response even though the joint measurement distinguishes them.

Adding $\lambda\langle X_{\rm ex}\rangle P(p)$ to $L+R-B$ agrees on both definite routes and passes the $p$ removal test. It fails the $q$ test for distinct velocities and a nonzero correction. Even with both removals, reaching a constant mean across all mixtures requires a mixture rule. Constancy of this tensor alone gives no bound on the rest of the visible state. If an isometric encoder instead fixes the *entire* visible density matrix of rank $s$ for all inputs of $n$ route qubits, the complement must have dimension at least $s2^n$. Constancy on basis states alone permits orthogonal Bell phases with identical marginals. See [two banks and neutral memory](../inputs/contact/README.md#the-two-bank-theorem).

## The price of knowing the writer's choice

In the [fixed-reader study](../inputs/clock/Reader.md#the-experiment) two separate writers encode fresh iid classical pairs. Only the product of local binary answers to a common late mask reaches the controller. Each mask has a calibrated positive strength. The decision is zero matches versus probability at least $2/D$, at 95% worst-case confidence. For $D=256$, the clean count is 175,927 rows. At dimension 128 per station the one-pair construction uses six ordinary bits and one qubit each.

The earlier minimum source entanglement assumed the writing choice remained available for free. At the lower-bound equality, each common setting can distribute its off-origin error over only three nonzero points. All 255 points must receive the same weight. Each setting therefore has probability at most $3/255$. Multiplication by a generator of $\mathbb F_4^\times$ partitions the points into 85 triples and attains the bound. This is $\log_2 85$ bits of entropy or seven whole fixed-length bits at each reader. Fresh independent randomness at reading cannot restore that old choice.

With every persistent record billed, the revised construction gives 63 nonzero masks perfect strength and 192 strength $b=1-4(1-F_*)/3$. At the published minimum common signal $\beta_0$ the reciprocal sum is $63+192/b=255/\beta_0$. The cost rises by approximately $6.0293672\times10^{-12}$ bits of entanglement of formation per row. The fee is small because the old solution already needed a nearly perfect pair. This comparison concerns the optimum at a prescribed width. The [operator estimates and tariff theorem](../inputs/clock/Lock.md) are written arguments with selected scalar and finite-sum steps in Lean.

A [public schedule](../inputs/clock/Ladder.md#the-question-probability-theorem) changes the bill. With the clock and writing source free, uniform masks require total widths of 16 classical bits, 16 qubits with separable source or 8 qubits with unrestricted source. The cap $1/3+1/1378$ permits 9, 5 and 5 respectively. Very weak positive strengths outside a menu are allowed. These are separate statistical tasks from preserving every Pauli expectation exactly.

## Why the number π/4 does not calibrate gravity

The [pressure countermodel](/Users/will/.codex/visualizations/2026/12/11/01a26759-4efe-76b1-b0b8-2292d8568d7c/stress/Proof.md#the-invisible-pressure-theorem) adds a function of a three-direction strain determinant. It vanishes on all configurations using at most two independent gradients. At the reference field the normalized energy as a function of relative radius obeys $\mathscr H(1)=4+\alpha$ and $\mathscr H'(1)=-3\beta$. At $\alpha=4$, the choices $\beta=0,4$ have equal energy but different pressures. With $Q=\hbar$ and the static Einstein equations imposed, $\ell_P^2/a^2$ is respectively $\pi/16,\pi/24$. The fitted cosmological term changes.

One may instead fix $\Lambda=0$. Taking $\alpha=2+d,\ \beta=-(6+d)/3$ for $d\ge0$ gives $\kappa u_*a^2=3/(6+d)$ approaching zero. The full energy now varies. Fixing both $\Lambda$ and nonzero energy density fixes the coupling within this family. The common product $\ell_P^2\mathcal E/\hbar=\pi/4$ follows from the assumed field law and normalized geometric focusing. It cannot select either coefficient independently.

The reviewed v6 final answers and updated study files yielded no new empirical biological measurement. The earlier rotating-sensor experiment remains a proposed test. No gravitational or biological measurement enters these checks.

## Verification boundary

[blocks.py](blocks.py) checks the 85-setting partition and the source entropy difference using exact rational series bounds conditional on the [published signal interval](../inputs/clock/Window.log). [calibration.py](calibration.py) independently checks the pressure derivative with rational first-order arithmetic, both normalization examples, the contact-line test and six reciprocal-sum examples. See [the log](calibration.log). These checks do not certify the operator optimization or the entire field-theory derivation.
