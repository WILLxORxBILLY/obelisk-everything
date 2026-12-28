# The Last Character Theorem

For the previous repaired 49-edge record, every one of its 1,023 retained cut projections is surjective. Among the 252 balanced cuts crossing the missing edge 7–10, sort by increasing nullspace dimension using the ordering in partial.cpp. The first 237 leave exactly one Walsh character, mask 175133441. Adding the next cut, six-site mask 438, eliminates it. This establishes that no Boolean function, linear or nonlinear, can fill that edge while retaining this particular record and satisfying those 238 balanced cuts. The nullspace is over real-valued functions as well, since all Walsh basis coefficients vanish.

The result uses the supplied affine 49-edge witness and therefore does not eliminate the affine-coordinate assumption for arbitrary records. The 238 figure depends on the particular ordering and is not a minimal unsatisfiable set. Full independent kernel checks appeared in ../../verify.log. progression.txt records exact counts and frequency.txt gives the final surviving character. The compiled C++ checker uses integer bit operations. Probe.lean reproduces the previous kernel proof of the frequency argument and prints its axioms, not a Lean proof of the 238-cut computation. core.out is the replay of the earlier checked native request, and recovery.out is the matching local collision control.

## What the record forced

The specified 49-edge record has no extension on edge 7–10 meeting the listed balanced cuts. The first 237 cuts have a one-dimensional real nullspace; the 238th makes it zero.

## What it did not force

The record is a supplied choice. Arbitrary nonlinear 49-edge records need not admit the same Walsh diagonalization. The existence of a five-step walk and the equality N(11)=2^30 remain open.

## Exact minimum repair

For this nested family of constraints, removing the final selected cut restores a one-dimensional nullspace and its single character is itself a Boolean sign. Thus one cut deletion is necessary and sufficient for this precise 238-cut family. This is not a minimum for all 252 cuts or the full completion.

## Next foundational reduction

For arbitrary retained functions, establish a lower bound on the rank of the sum of the 252 fibre conditional-expectation projectors, or find a Boolean sign in their joint kernel. This criterion is exact for one missing sign, with the other missing edges requiring additional joint fibre constraints.
