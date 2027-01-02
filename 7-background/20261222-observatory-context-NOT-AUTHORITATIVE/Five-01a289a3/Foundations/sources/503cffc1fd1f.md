# The Fibre Projector Theorem

Let Ω be a finite uniformly weighted row set and let F_C be the subspace of real functions constant on each fibre of the retained variables of balanced cut C. Let P_C be orthogonal projection onto F_C. For any function f, the inner product of f with (∑P_C)f equals ∑||P_C f||². Consequently the kernel of this positive semidefinite sum is exactly the intersection of the kernels of all P_C. If a missing sign is independent of every retained cut record crossing its edge, it belongs to this kernel. Empty kernel excludes any completion. This statement uses arbitrary nonlinear records and no affine coordinates.

# The Six-Edge Nullity Theorem

For the previously supplied repaired 49-edge K11 record, spectrum.cpp replays all 2^30 characters and finds nullities 2,2,0,0,2,1 on edges 78,79,7–10,89,8–10,9–10, respectively. Thus the respective ranks of the fibre-projector sum are 2^30 minus those values. The two empty kernels rule out arbitrary nonlinear signs for those edges. In each two-dimensional kernel the only Boolean signs are the positive and negative of its two characters. To see this write f=aχ+bψ. The identity f²=1 gives 2ab=0 and a²+b²=1. In the one-dimensional kernel the two signs are ±χ. The counts are saved in verify.txt and spectrum.txt. The zero-kernel conclusion was already known in the parent study. The exact rank and Boolean classification for all six edges are deductions from the replayed data.

This calculation uses the supplied affine record to diagonalize its projectors. It is not a universal rank bound for arbitrary 49-edge records. N(11)=2^30 remains unresolved. The guard theorem in Probe.lean formalizes the prior Walsh convolution claim and recovery collision. The projector theorem and large rank computation are written deductions and exact computation, not Lean theorems. The code and output may be replayed with clang++ -std=c++17 -O3 spectrum.cpp -o spectrum followed by ./spectrum < kernels.

## What the record forced

For any record, an empty kernel of its sum of fibre projectors forbids the missing sign. For the displayed record the 7–10 and 8–9 kernels are empty.

## What it did not force

No bound here says every admissible nonlinear record has an empty kernel. The choice of retained record is supplied, and the existence of a five-step walk remains open.

## Exact minimum repair

For the specified 238-cut nested instance in the previous study, removing its last cut changes a zero-dimensional kernel to a one-dimensional kernel containing a Boolean character. One deletion is necessary and sufficient for that specific instance. This is not a full menu repair.

## Next foundational reduction

Prove a rank bound for the projector sum using only overlap constraints between balanced cuts, or find an admissible record for which every missing edge has a Boolean vector in the corresponding kernel and all joint fibre constraints hold.
