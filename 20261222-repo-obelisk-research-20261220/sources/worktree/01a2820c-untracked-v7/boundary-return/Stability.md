# What survives finite error?

The exact theorem demands a yes or no answer on arbitrary signed lists. This can be impossible to test near cancellation if the input values fluctuate. Here is a different, quantitative experiment on real fields. It yields a calibration guarantee without needing to invert noisy small numbers.

Keep N unsigned readings with real matrix M. Suppose every requested signed count Q_e can be estimated from them, with **arbitrary** decoder, with error bounded by ε times the squared length of the input f. The length is used in the error guarantee and is not given to the decoder. Take 0≤ε<1. The raw exact zero-test result corresponds to ε=0 once the diagonal congruence has been inferred.

First, M has full rank. Otherwise take a unit vector v in its kernel. On f=v+J_e v and g=−v+J_e v the magnitudes agree. Their true counts have difference four and their squared lengths sum to four. Thus ε would be at least one.

Normalize any row of M to length one and denote it by w. Write v for the normalized corresponding dual column of M⁻¹. For any unit y perpendicular to w, v+y and v−y have identical magnitudes. The result is

    |⟨y,J_e v⟩| ≤ ε.

It follows that J_e v lies within sine distance ε of the line of w. The statement for J_e w and v is the same, since their inner product is symmetric. Choose the signs of J_e w to make their components along v positive. Any two such vectors make an angle at most 2 arcsin ε. The distance between them is at most 2ε by the chord formula. Therefore

    ‖J_e J_f w − σ_ef w‖ ≤ 2ε

for a suitable sign σ_ef. The fraction of squared character coefficients of w disagreeing with that sign is at most ε², since each disagreement contributes four times its weight.

In a connected nonbipartite graph take a basis of m masks from the pair sums u_e+u_f. Those m signs specify a unique character. Even without assuming any independence, the union bound gives

    squared overlap of w with that normalized character ≥ 1−m ε².

There is also a size-independent local estimate. If a requested gap mask is the sum of two requested masks, as on a triangle, its reversal changes any incident comparison sign D. Using the estimate above twice in the inner product gives

    |⟨w,Dw⟩| ≤ 2ε.

The same bound holds for the normalized dual column. More generally a product of l pair sums gives 2lε by telescoping. These individual row estimates do not by themselves control the angle of an entire subspace formed by poorly conditioned rows. The [single-sample result](Activation.md) instead controls actual local detector operators under its product restriction.

At ε≥1 a zero estimate is universally valid since each J_e is orthogonal. The guarantee therefore excludes precisely the regime where the entire reader can be silent. The proof uses a uniform bound on every allowed input. A small average error on an untested population gives no such statement.
