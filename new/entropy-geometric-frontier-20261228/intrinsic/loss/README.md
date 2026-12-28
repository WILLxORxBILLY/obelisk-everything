# When does a record preserve the packet prediction problem?

[Loss.lean](Loss.lean) checks the following equivalence against the original [fair walk](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Walk.lean) and the coordinate norm of the [packet score](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md).

Let $I$ index the named glides. Fix one attained class of a record on signs. Write $\mu$ for its conditional law on sign vectors $\epsilon$, held fixed as the allocation varies. The formalization allows any normalized nonnegative weights on a finite sample space. At an address receiving $S\subseteq I$, let $t=\sum_{i\in S}\epsilon_i$. Its squared prediction error at $(x,y,z)$ is
$$
(x-t^2)^2+(y-2t)^2+(z-t)^2
=x^2+y^2+z^2-(4y+2z)t+(5-2x)t^2+t^4.
$$
Sum this expression over the row. For the reference score take the three exact expectations in `GravityWalk.loss` independently at each address, with walk length $|S|$. This specifies a sum of expectations. It needs no assumption of independence between sites under $\mu$.

**Theorem** (`PacketLoss.Law.row_iff`). Suppose the allowed rows can isolate each $S$ at a distinguished site, with each remaining glide at a separate site. Use zero predictions on these remaining sites and empty sites. At the distinguished site it suffices to admit $(0,0,0),(1,0,0),(0,0,1)$ for each $S$. Then every admitted row has the same expected total squared error as in the reference experiment iff
$$
 E_\mu\prod_{i\in A}\epsilon_i=0 \qquad (|A|\in\{1,2,4\}).
$$

The menu predicate in Lean takes ordered lists of site subsets and guesses. In this application restrict to partitions with empty sites allowed. The test menu fits $4q$ packets and $6q$ sites for $q>0$ if all allocations are available. The archived minimax theorem only requires certain concentrated placements. Inferring the moment conditions from a smaller menu would need a separate argument. Their sufficiency holds for any menu.

**Proof.** At zero prediction, an empty site costs zero and a singleton costs six on every sign word. Cancel the other sites. Differencing the three distinguished predictions and using the constant term recovers $E_\mu t=0$, $E_\mu t^2=|S|$ and $E_\mu t^4=3|S|^2-2|S|$ for each $S$. Sets of size one and two give the first two types of character. For a four-element set, expansion gives
$$
 t^4=40+32\sum_{i<j\in S}\epsilon_i\epsilon_j+24\prod_{i\in S}\epsilon_i .
$$
The fourfold expectation must vanish. Conversely, adding a new sign $\epsilon_a$ outside $S$ gives $E_\mu\epsilon_a t=E_\mu\epsilon_a t^3=0$ since duplicates square to one. This yields the three reference moments by induction. The score identity gives the conclusion. There is no vanishing third-moment condition. A changed norm with a cross term between the quadratic and linear coefficients could see that moment.

Apply the criterion separately to each class. Preserving the full expected-loss experiment implies preserving its optimization with the same admissible sets. Equality of the minimizer alone is a weaker demand.

## Replay

Set `MATHLIB` to a prepared checkout of Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Run `bash check.sh`. The [check](check.sh) copies the original walk and new proof into a fresh temporary directory. [Lean 4.36.0 log](lean.log) records both successful exits with warnings treated as errors. The 10 archived and four new dependency reports use only `propext`, `Classical.choice` and `Quot.sound`. The proof does not select a law on histories, authorize a record or identify a physical response.
