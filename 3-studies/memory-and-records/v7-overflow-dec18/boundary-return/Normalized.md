# If the total intensity is already known

The two lists in the triangle collision have different sums of squares. The raw experiment uses unnormalized signed lists and no access to that sum. What if an experiment supplies it, as it would for normalized real state vectors?

Here is the exact answer. Use all real vectors, a known total squared norm and the same unsigned linear readings. The only tasks are the cancellation bits for a nonempty graph on n≥3 marks. Let c be the number of components including isolated marks. Put N=2^(n−1) and d=2^(c−1).

**The minimum number of additional readings is N−d.** At that minimum the kernel is one entire common sign space of the requested returns, of dimension d. Each other sign space is read in an orthogonal basis up to independent row scales. In particular **a connected path alone forces the character basis with one direction omitted**. Its missing intensity is supplied by subtraction. No odd cycle is needed in this experiment. The endpoint-only activity schedule is still free.

## Why this holds

Use the Euclidean norm only in this known-total experiment. Denote the matrix of readings before taking magnitudes by M and its kernel by K. By scaling, the result for known total is equivalent to the result on the unit sphere.

1. Every reflection normal to any unit k in K leaves both the norm and the readings unchanged. By the null argument of [Return §3](Return.md) it preserves every entire score. Being orthogonal, it commutes with J_e. Thus k is an eigenvector of every J_e. Every vector in K has this property, so by taking sums the signs must be constant throughout K. In the character basis, the joint sign profiles are the restrictions of binary characters to the span of installed masks. That span has dimension n−c. Each profile has multiplicity d, giving the lower bound.
2. Measuring all character directions except one complete profile attains it. Use the total to get the sum of squared amplitudes on the omitted profile. Its individual coordinates are irrelevant to every score.
3. At equality K is a whole common eigenspace. Write λ_e for the action of J_e there. On V=K perpendicular, M is bijective. Let T on V reverse one measured coordinate and keep the others. For u in V, the unique candidate for a **total** at which a completion by a vector in K has zero e score is

       L_e(u) = ‖u‖² − λ_e Q_e(u).

   It is attainable when L_e(u)≥‖u‖². Whenever L_e(u)>max(‖u‖²,‖Tu‖²), complete u and Tu separately in K to that common total. Their records match, so L_e(Tu)=L_e(u). There is a nonempty open set satisfying the strict inequalities. Indeed the −λ_e space lies in V, has dimension N/2≥2 and meets the fixed hyperplane of T in a nonzero vector. There L_e(u)=2‖u‖². The polynomial identity therefore holds throughout V.
4. All L_e are consequently diagonal in the measured coordinates on V. Their sum L is positive definite there. In the character basis each L_e has entries zero or two, with at least one two per direction. The simultaneous eigenvalues of L⁻¹ L_e give the vector of these entries divided by its sum. Its support identifies the entire sign profile, since each sign either matches or opposes λ_e. Each reader row is therefore confined to a single profile. Within each profile the form L is scalar positive. Its diagonal congruence forces the rows there to be orthogonal. Conversely every reader described this way works.

This proof concerns the information in exact real magnitudes, including their calibration. A sample drawn from a distribution is a different resource. In the connected case there is a physical projective implementation using the N sign states as outcomes of one measurement. Its N probabilities have N−1 independent entries, with square roots equal to the normalized magnitudes on pure real inputs. It gives the same scores on mixed states by linearity.

## Is the dimension cutoff real?

At n=2, one return on two coordinates, the fixed-hyperplane argument need not work. Knowing the total and one coordinate magnitude detects if their product is zero. It does not fix the character basis. At n=3 with just the path, N=4 and d=1. Any three unsigned readings that work with the total must read three orthogonal character lines. Four readings without the total allow the path bias in [the experiment](index.html). The extra scalar available before the reading changes which optimization is being solved.
