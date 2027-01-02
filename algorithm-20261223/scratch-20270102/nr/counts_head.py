"""The count boundary: equal counts are classical, unequal counts are universal (my code, Jan 2 2027).
Usage: python3 -I counts_boundary.py
The native real turn of REALTURNS (step 37) is conjugation by 1 + g, with g odd: the coherent sum of leaving a word alone
once and acting on it once, with equal counts. The Pusey session's step 458 uses (1 + 2w)/sqrt5, with counts 1 and 2.
A. For integer counts a, b (not both 0), (a + b i)/sqrt(a^2 + b^2) is a root of unity exactly when ab = 0 or |a| = |b|.
B. Equal counts: (1 + g)/sqrt2 acts on the lifts as the native F18 turn T_g, a Clifford map. The real turns generate a
   finite group.
C. Unequal nonzero counts on a single odd word w give exp(theta w) with theta/pi irrational. At rank >= 6, with the
   real turns, they generate a dense subgroup of exactly SO(2^m) or USp(2^m) by the Arf invariant of q (U(2^m) on a
   sector of an odd silent charge). At rank 4 the same holds for Arf 1; for Arf 0 the odd grades form two orbits, and
   one unequal sum is needed in each. There is no control qubit.
So the boundary between classical and universal coherent sums of native acts is the equality of their counts."""
