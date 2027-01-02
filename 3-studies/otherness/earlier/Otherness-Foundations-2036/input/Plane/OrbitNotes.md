# Comparing whole triples

The plane replay loads [OrbitTests](OrbitTests.lean) and [OrbitCount](OrbitCount.lean) after OrbitBound.lean. Both files use the existing namespace Otherness.Return.Quarter. All counts below concern vectors or indexed entries of the comparison table.

Let B be an alternating bilinear form over the binary field, and let J be linear with J²=I+J. All orbits are inactive exactly when J is B-self-adjoint. Polarizing the identically zero function B(x,Jx) gives this adjoint identity. Conversely, substituting x,Jx in the identity gives B(Jx,Jx)=B(x,x)+B(x,Jx). Both self-pairings vanish.

Write p=B(x,y) and q=B(x,Jy). In the orders x,Jx,J²x and y,Jy,J²y, the entire cross-table is

    p     q     p+q
    q     p+q   p
    p+q   p     q

Its upper 2×2 determinant is p²+pq+q². It vanishes just at (0,0). Thus any two orbits are either entirely orthogonal or have exactly six positive cross-pairings.

If B is nondegenerate and x is nonzero, the linear map y ↦ (p,q) reaches all four bit pairs. One positive pairing exists. Acting by J cycles the three nonzero pairs. Every fiber has size |V|/4 because subtraction by a chosen preimage maps each fiber bijectively to the kernel. The theorem quarter in OrbitCount.lean proves the exact kernel count. For 256 vectors, the 64 include zero. The remaining 63 constitute 21 whole orbits, including the orbit of x. With a complete spread there are therefore 20 other orthogonal orbits and 64 other nonorthogonal orbits. This last conversion is arithmetic using the earlier orbit partition theorem.

No finiteness or nondegeneracy is used by zero_iff_adjoint, orbit_table, two_tests, six_or_none or determinant. The quarter-size result requires a finite nondegenerate pairing and a nonzero axis.
