# What a comparison-preserving operation can hide

Run `lean +leanprover/lean4:v4.36.0 -j1 -DwarningAsError=true CommonFlip.lean`. Only Lean core is required.

The triangle law D(x,y) XOR D(y,z) = D(x,z) gives D(x,y) = b(x) XOR b(y), taking b(x)=D(r,x). In the common-continuation case see invariant-of-replay/Cut.lean and Persistence.lean, session 01a267af line 7117. The new independent theorem allows separate updates f and g on all pairs. Preservation holds exactly when both change b by the same constant bit. Unlike an unrestricted comparison of two whole histories, this assumes all cross-inputs can be tested.

On an edge ij, the comparison changes exactly if the endpoint changes differ. Thus observed faults are the edges across a cut. Preserving all comparisons on a connected graph allows just one common reversal. One signed anchor removes it. With independently variable local inputs a single reversal applies to every configuration, provided there is a tested edge and each site has a baseline state. These hypotheses matter. A collective map acting on an entire configuration may choose a different flip for each input. Hidden bits may disappear even while all observed comparisons survive.

For the balanced reversal in session 01a26737 line 2147, common reversal changes total signed charge S to −S. Preserving the total permits a reversal only on S=0. Hence a simultaneous local rule preserving the comparisons and total on a domain including any unbalanced assignment must preserve each observed sign everywhere. The conclusion concerns recorded signs. Orthogonality of the released records, a quantum channel model and the contact and rotation assumptions for a geometric source still require separate arguments.
