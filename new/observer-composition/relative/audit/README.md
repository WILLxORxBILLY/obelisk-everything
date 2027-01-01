# The same-reference test inside the original eight

[Two native cases](EchoE.obl) · [U case](EchoU.obl) · [Exact traces](echo.json) · [Stock and word checks](echo.py) · [Independent orientation checker](crossing.py) · [Calibration target](../../quantum/Calibration.md)

A single **nonreal** ratio suffices in Report 46. Its modulus need not be the modulus of the previously exhibited square root of minus two. An internal skew word R with square minus one can serve as a relational imaginary direction. Even the last rotation then needs only one live grade update. What is missing at the unsigned boundary is the law for acting with a *returned* signed operand.

## 1. A local criterion for signs to matter

Use the actual rank-eight chart and the [signed section of Observer 46](../../quantum/native/README.md). Write lowercase a for a signed homogeneous word as well as, inside B, its degree. Each degree has exactly two representatives differing by central negation. A skew actor has $a^2=-1$. Supply a single time-independent action $F_a$ on the signed words, a multiplicative bijection projecting to F18 that fixes every word commuting with a. These are extra hypotheses. All actors in this experiment are skew.

**Rigidity.** On each hit $F_a(x)=s_a a x$ for one sign $s_a$ independent of x. Indeed the product of two hitting words commutes with a. Multiplicativity and $(ax)(ay)=xy$ force their two signs equal. Either choice works, by the four hit/miss cases, or by the conjugation formula below. Thus $F_a^2(x)=(-1)^{B(a,x)}x$ and $F_a^{-1}=F_a^3$. Doubling an oriented contact reverses the sign of the other operand on a hit. The signed operation cannot itself be involutive. In particular a literal signed promotion preserving *both* every silent word and the full signed F18 square is impossible already on a hit pair.

The response to the negative actor is now binary. Put $b_a=1$ when $F_{-a}=F_a^{-1}$ and zero when $F_{-a}=F_a$. Either is possible so far. The bit is independent of which representative was called positive. For any hitting skew word t the following are equivalent:

1. $b_a=1$.
2. $F_{F_t^2(a)}=F_t^2 F_a F_t^{-2}$.
3. The last equation holds even on a single x hitting a.

Indeed $F_t^2(a)=-a$, and on the right conjugation by $F_t^2$ flips the multiplier on hits since $B(t,a)=1$. The right side is $F_a^{-1}$ on both hits and misses. A single hit distinguishes the two options. Thus **two applications of the crossing rule on signed actions** suffice, without specifying a handedness. Explicitly use $F_t F_a=F_{F_t(a)}F_t$ for a and its first image. The intermediate actor is skew on a hit. The same statement on unsigned grades is vacuous after squaring. See [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) and [F19](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md). A literal product action with a common handedness supplies a model for the stronger crossing on all skew actors. For each signed actor a, act by left multiplication on hits and leave misses unchanged. Every such automorphism transports the defining rule, proving the crossing. Alternatively always use right multiplication on hits. Neither choice enters the criterion.

Two smallest competing actions on a hitting pair are obtained by changing the rule at the negative representative of a single actor to equal the rule at its positive representative. They remain multiplicative, preserve silent words, have order four, and retain all graded F18 and F19 behavior. They fail exactly the tested double-crossing distinction there. The action of a negative representative is therefore a real demand even with a deterministic family of lifts.

## 2. Mount the reference and rotate a resident pair

Use E and U in [45](../../REPORT-45.md). Slots start at zero. An ordered pair ij means actor i updates recipient j. The preparation in U uses 01 then 70. In E it is empty. Take five of the eight slots at the end of preparation as follows.

| Bank | Slots R,M,N,P,Q | Their grades | X | Z | K | Y |
|---|---|---|---:|---:|---:|---:|
| E | 3,7,2,5,6 | 8,128,4,32,64 | 132 | 96 | 140 | 236 |
| U | 0,1,7,6,5 | 142,3,128,64,32 | 131 | 96 | 13 | 109 |

R is a genuine residual skew degree in each case, respectively $231+239$ and $105+231$ in the list of Report 46. $X=MN$ and $Z=PQ$ denote **products** of the two residents, each a self-adjoint involution. Their degrees are in the old five-point set. The products anticommute with each other and commute with R. A single live resident of either degree is impossible under turns alone, since every occupied value has skew square and a turn by a skew actor preserves that square.

Mount K by R acting on M, then N on that same slot. Both hit. The signed result is $K=\pm NRM=\mp RX$. In this paragraph K means the resulting signed word. It commutes with R and hits P but misses Q. Act with K on P. The new product in P,Q is exactly
$$
   Y=F_K(Z)=\pm RXZ.
$$
No independent X or Z slot is consumed. The flip of the Z axis takes a *single* turn after mounting. Restore the M slot by the inverses of N then R. R has remained an actor only. The joint word Y is still in the P,Q pair. One can therefore preserve the result for a continuation with the five slots otherwise restored. All actuator uses are specified requests. No autonomous selection has been derived.

**Meaning of the nonreal comparison.** In the rational signed span $R^*=-R$, $R^2=-1$, and R commutes with X,Z. The eight grades generated by R,X,Z are distinct. Hence this subalgebra is exactly a two-by-two matrix algebra over the internal field generated by R. Represent X by swap and Z by diagonal sign. Then $Y=\pm RXZ$ is self-adjoint, has square one and has plus ray with ratio $\pm R$. The two signs give orthogonal rays. This argument chooses neither an external complex scalar nor its orientation. R is central on this subalgebra only. Keeping every external spectator fixed is a stronger demand. In this algebra the action $F_K$ is conjugation by $1+s_K K$, since its inverse element is $(1-s_K K)/2$. On a hit this gives $s_K K x$, and on a miss x. In particular the same signed rotation fixes R.

With the additional positive state and effect service of Report 46 the two projectors are $(1\pm Y)/2$. More generally, for a normalized self-adjoint response $\omega$, their weight difference is $\omega(Y)=\pm\omega(RXZ)$, the missing quadrature. The algebra does **not** prepare these projectors or turn a known commuting product into a measurement. A receiver that can ask for the two complementary positive tests already has that extra operational comparison. The following native echo instead reads the exact relative sign for the promised two-orientation experiment.

## 3. Send the second reading through the same slot

A sweep mounts K, updates P with K and unmounts K. A reverse sweep does the same with the inverse K action at the middle visit. Between sweeps put a two-hit probe D on R using M.

* At setting $d=0$ use M then its inverse action.
* At $d=1$ use M twice. This sends R to its actual negative, without selecting either absolute phase or a second copy.

After the reverse sweep apply the inverse of D, then undo preparation. Optionally insert a fault $f=1$ by replacing the middle inverse of the second sweep with the forward action. Every run projects to the **same complete roster trajectory**. In particular the probe and fault cannot be inferred even by someone retaining every intermediate unsigned value. A party told the issued commands may know the intended settings. This does not verify which actual orientation was applied.

**Echo theorem.** Every slot returns exactly on the signed lift except that the sign of P changes by
$$
                  e=f\oplus d\,b_R b_K .
$$
Indeed, only R differs at the second mount. It flips the first M output exactly when $d b_R=1$. The N operation preserves this sign difference by multiplicativity and central negation. The middle inverse then acts as its opposite precisely when $d b_R b_K=1$. Opposite signs of the middle actions recover the original P and like signs negate it. All auxiliary operands are restored by their corresponding inverses. The formula holds regardless of the independent choice of handedness for each actor. For the honest two settings the intended return $e=d$ holds **iff** both local double crossings hold, equivalently for $a=R,t=M,x=M$ and $a=K,t=P,x=P$ in §1. Neither bit alone suffices. This is a test of two local crossing consequences on one common static service. It does not certify all signed crossings.

A relative sign reading costs a retained input sign and the same comparison at the return, or a calibrated signed initial value. With arbitrary independent rephasings of the initial eight, a terminal signed roster alone has every one of the 256 sign patterns at either value of e, so one bit of comparison memory is necessary in this two-cut menu. If no signed reading reaches the receiver, the two histories remain indistinguishable. The checker's retained expressions for verifying every identity are external laboratory data. No physical history register is implicit in the schedule.

**Unprotected alternatives.** A flip of the orientation of just the second middle contact changes e. Hence identical unsigned behavior permits both e values. For independent left/right deviations at each hit from the coherent signed rule, each recipient sign difference updates by XOR with the actor difference and the deviation. Unrolling gives exactly the parity of deviations on contacts 3 through 10 in E or 5 through 12 in U, numbered from one, as the change at P. This includes both physical occurrences of the probe. Propagating a coefficient mask in [crossing.py](crossing.py) verifies the assertion. The complementary parity on the other slots must be checked if their signed restoration is demanded as well. Multiple faults can cancel. In particular a fault in the second K action simulates reversing the probe. No terminal witness proves that the very same physical object appeared. A shadow with identical signed behavior survives even these controls. The exact requirement for this sign is constancy of the indicated parity on the admitted histories, weaker than protected routing. Arbitrary substitutions outside the common grade trace require a separate joint test.

## 4. Cost and independent checks

A clean mount requires a held residual skew R, a second held skew K with $R+K$ an old axis, and two other held values P,Q commuting with R, whose sum is a distinct old axis. The least mount costs are 2 E, 1 U. For U the cheaper preparation 07 alone suffices for this weaker question with $K=13$. To require an actual contribution from R, mark it upon availability and hold it unchanged. Transport the marker as a binary coordinate through every subsequent positive write. Require an odd marker in K and none in P,Q. This stronger minimum is **2 E, 4 U**. The table construction attains it. The marker is proof bookkeeping. It counts contributions at the fixed grade trace and cannot establish physical identity. The exhaustive lower bounds in [echo.py](echo.py) use all 56 distinct ordered pairs, discarding stationary steps. The marked search permits first marking any available residual at any cut, including immediately at launch. The search tests every state strictly below the attained bound.

| Operation | E | U |
|---|---:|---:|
| Preparation and rollback together | 0 | 4 |
| Two sweeps, each 2 mount, 1 middle, 2 unmount | 10 | 10 |
| Probe and inverse probe | 4 | 4 |
| Complete forward test, inverse instructions available | 14 | 18 |
| Same honest test replacing each inverse with three forward contacts | 28 | 36 |
| Forward test and exact reverse with inverse instructions | 28 | 36 |

Every displayed call is a hit. The table charges neither signed measurement apparatus nor an issuer as supplied by the original eight. The full echo is a construction, with no global scheduling optimality claim. If only forward hits are supplied, three repetitions realize the inverse under the static lift. The extra repetitions lengthen the physical trace and can reveal requested instructions.

With absolute interpreter path B run **bash verify.sh** here. [Pinned inputs](inputs.sha256) are in the earlier quantum directory. Each native file has four complete tests with reverse and seven individually reversed judgments. The retained opposite orientation is implemented by the opposite multiplication order on a hit. The evaluator checks profile turns and literal products side by side. This is an explicit signed word implementation at the level of supplied word operands. It is not a physical conversion of an anonymous grade into a supplied signed word. Raw algebraic operand signs are independent controls. The independent checker exhausts 1,310,720 combinations of basis gauge, static orientation and sign sensitivity on all used actors, including all adversarial settings and exact reversals. It also checks the double crossing for every target grade and multiplication against every generator. [echo.json](echo.json) stores the orientation-matched traces.
