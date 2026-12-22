# Numerical frontiers in Lean

Run `../lean.sh -o Exponent.olean Exponent.lean` followed by `../lean.sh ExponentAxioms.lean` from this folder. The namespace is `Phantom.Exponent`. The real-valued sequences are indexed by the natural numbers. All logarithms are base two.

For \(r>0\) put
\[
 C_r(k,D)=\max\{r\log D,\log D+k^2/2\}.
\]
The predicate `Lower` requires eventual \(k>0,D\ge1,n>1\), an error \(e/k^2\to0\), and eventually \(C_r\le\log n+e\). The predicate `Sandwich` also requires \(\log n-e\le C_r\). These are explicit hypotheses. In particular, the additive overhead model with \(r=1\) is a construction estimate and does not assert a universal converse for arbitrary CSS codes.

* `converse` proves that if \(k/\sqrt{\log n}\to c\), then eventually \(\log D/\log n\) is below every strict upper bound on \(\min(1/r,1-c^2/2)\). This needs only `Lower`, and does not assume convergence of the distance exponent.
* `fixed_c` proves convergence to that value for a sandwich. `attainment` inverts the relation. For \(c>0\), choosing \(\log D/k^2\to b=\min(1/(rc^2),1/c^2-1/2)\) forces \(\log n/k^2\to1/c^2\), the requested \(c\), and the stated exponent.
* `hgp` specializes to \(r=2\) and `overhead` to \(r=1\). The latter gives \(1-c^2/2\). `target_attainment` proves the integer choice \(D=2^{\lceil bk^2+k\rceil}\) works under the sandwich as \(k\to\infty\), including the endpoint \(c=\sqrt2\). For \(c=0\), `zero_endpoint` uses \(k^2/\log D\to0\).
* `copy_bound` proves the replicated chamber count gives \(n\le 2aD^2+8DkF\) for \(p=\max(3,\lceil aD/((k-1)F)\rceil)\), and `copy_upper` takes \(a=2\). `leading_four` proves \(n/D^2\to4\) from this upper estimate, the two-block lower estimate, \(k\to\infty\), \(F\ge1\), and \(kF/D\to0\). `distance_ratio` yields \(D/\sqrt n\to1/2\). For fixed \(k\), use `leading_fixed` with \(a=2-2/2^k\) to obtain the limit \(2a\).

These results establish numerical implications of the coding estimates. They leave existence, the HGP converse's structural argument and the interpretation of the two block sizes to the separate proofs.
