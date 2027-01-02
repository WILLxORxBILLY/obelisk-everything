# One charged schedule for a signed frame and a dirty answer

[Native paths](data/joint/Charge.obl) · [Deterministic synthesis](joint.cpp) · [Compiler and control](joint.py) · [Verification](logs/program.log) · [Lean](Recovery.lean)

## The operational theorem

Install twelve charged keys in the order

    185 140 184 4 58 7 39 250 238 157 148 104.

They have three uses.

* Read each against the eight resident axes and, when requested, a calibrated sign. These rows determine the entire signed comparison frame after any two known losses or one arbitrary bad row. Twelve is optimal.
* On a live input x, let each key control one permutation of a dirty four-state marker. On **every** initial marker the output is (t,e+q(x)). No reset between calls is necessary. The same twelve keys thus attain the joint minimum. Charge alone costs eleven in this grammar.
* In this writer let one comparison answer be corrupted **before** it controls the permutation and the log. The decoder must report the error location (or none) and restore the intended marker. With a binary linear streaming log, the minimum final log sizes for this schedule are **12, 5, 4 bits** for budgets of zero, one and two trusted additional charged comparisons respectively. No counterfactual clean marker or external copy of x is available. The recovered output itself may depend arbitrarily on the log, the observed marker and the rereads.

The services share a key list. Nine-bit frame rows and single-bit write controls are different observations. The fault models are separate. The theorem does not claim that an error in the frame standard can corrupt all later probes and still be corrected. A trusted reread requires continuing access to the same input. Supplying the syndrome without pricing a log would change the problem.

## Synthesis from collisions

Let zᵢ=B(kᵢ,x) in chronological order, least significant bit first. For each hit update e by vᵢt+wᵢ and then t by uᵢ. Use masks u=1465, v=2933, w=28. The zero-answer operation is identity. The product on any observation string y is

    T = t + u·y
    M = e + (v·y)t + Q(y)
    Q(y) = w·y + Σᵢ<ⱼ uᵢ vⱼ yᵢ yⱼ.

Thus two necessary closure checks on the input code are u and v. To distinguish any single error the check columns must be distinct and nonzero. Start with four checks, assigning twelve such columns. Solve for the eight-dimensional kernel. On it form the polar matrix of the ordered area term of Q. Discard degeneracy, solve for the dual key of each coordinate, and solve the **linear** conditions on w making each key charged. Retain the 120-odd sign. Search for few singular nonzero single-error derivatives. The fixed enumeration [produces](logs/joint.log) the following basis in the twelve-bit ambient words

    15 35 85 148 274 535 1046 2054.

The trial index is a search receipt, with no exclusion inference from sampling. The independent verifier reconstructs an isometry by matching charges and overlaps to successive native grades. It obtains 1,2,6,36,9,18,87,185 and recovers the keys by comparisons. On the 256 inputs the code is exactly the image of z and Q(z)=q(x). A parity basis is 486,617,1119,2298. The syndrome columns in order are

    6 13 5 14 12 11 15 9 1 2 4 8.

This proves distance at least three. A weight-three word exists. Consequently the surviving keys span after any two deletions. The [signed-frame criterion](intake/README.md) gives sufficiency, including the extra character, and necessity of distance three for the signed service. The elementary packing bound 256(1+n) ≤ 2ⁿ forces n≥12. These are ordinary coding facts. The compatibility with the nonlinear reversible writer, its charged duals and its repair record is the additional constraint. The [eleven-step lower bound](source/README.md) for the unprotected service uses a different argument.

## An all-rank memory obstruction

For a general binary injective comparison code z of rank r and a quadratic marker program as above inducing nondegenerate q, put

    Rⱼ(x) = Q(z(x)+eⱼ) + Q(z(x)) + Q(eⱼ).

Here eⱼ denotes an ambient unit. These linear forms **span the whole dual**. If all vanish at x, the polar form of Q pairs z(x) trivially with every ambient vector and hence with every z(a). Nondegeneracy on the code forces x=0.

Suppose there is no reread. Let L be the final log. It suffices that the log after a fault j is a function of the clean log and j, as it is for any linear log. If two clean inputs have equal logs, then under the same fault they still have equal logs. Choose initial t equal and choose the two initial e independently to present identical observed markers. Their intended outputs differ exactly by the difference of Rⱼ. Correctness forces equality of every Rⱼ, hence equality of the inputs. The clean log alone therefore needs r bits. If L is linear and the decoder must locate any of n errors or none, the n+1 translated log images must be disjoint. Every final marker can occur over every log. Thus **r+⌈log₂(n+1)⌉ bits** are necessary. For r=8,n=12 this is the entire twelve-bit stream, which suffices by decoding. [Lean](Recovery.lean) proves the collision and separating-record implication and the Boolean inverse. The polar span argument and packing are written proofs.

For this schedule, syndrome s locates δ in {0,e₁,…,e₁₂}. Correct T by u·δ, then correct M by (v·δ)t + w·δ + Rⱼ(x), taking R₀=0. The B-duals of R₁ through R₁₂ are

    185 0 185 1 134 187 128 27 143 148 104 0.

Only 143 is singular and nonzero. The syndrome itself has four bits. With two rereads write 143 as a sum of two produced charged keys (1 and 142). With one reread, also maintain parity mask 42 of y. Remove the located error from that parity. It equals B(143,x), leaving only charged or trivial requests.

Four bits cannot suffice for one reread. A linear four-bit log permitting location must vanish on the code, by disjointness of thirteen cosets. Even if the decoder chooses its one query using the observed marker, hold that marker fixed using the arbitrary initial conditions. For fault nine it must now decide the nonzero singular functional of key 143. No charged functional determines it on the full input cube. This proves the three minima. In general the additional linear log forms span some U in the input dual. After recovering the syndrome, at most one trusted reread suffices exactly when every Rⱼ belongs to U or U plus an allowed functional. Necessity follows on each fixed log fibre by the kernel criterion. Sufficiency follows by direct addition. With a separate syndrome this is a finite subspace minimization.

## Causal and computational price

The verified clean implementation uses x=a+b with two charged residents. Each key then uses two comparisons to form the ideal bit. The implementation instead factors each controlled involution into two switches, once per resident, with the original third resident as marker. The [switch compiler](../recorder/SWITCH.md) derives **36 switches, 2,084 F18 attempts** on the clean pass. The full 14,400 input pairs on all four incoming markers pass on the native successor table. Two native traces are replayed directly with opposite controls. The [13,312 fault cases](logs/program.log) check the correction formula at comparison level. They do not certify an arbitrary failed internal F18 pulse. A consistent copied answer on the update and log, a trusted correction action, stable specimen, address selection and a fault outside the trusted hardware are supplied. Logging and rereading are additional work. A live signed experiment would also need to uncompute private records or explicitly charge their environment.

The forward program is invertible for fixed comparison stream. Returning the log to blank after an actual fault requires retaining the event or access to the same faulty stream. A permanent external copy can dephase an input superposition even when both logical outputs agree. The storage theorem prices the final accessible linear record and permits ordinary decoding workspace. It does not prove a coherent reset. For variable n, given the code and keys, polar elimination and linear synthesis cost polynomial time, for example O(n³) field operations at rank at most n. Choosing the order, code and smallest additional subspace can require exponential search by the methods used here. No general complexity-class separation follows.
