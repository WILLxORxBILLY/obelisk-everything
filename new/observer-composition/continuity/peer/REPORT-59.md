# 59 · A local comparison that keeps its own next alternative open

[Exact decision problem](REPORT-58.md) · [Affine synthesis](next/guards.py) · [All reference results](evidence/nx-guards.txt) · [Live native word](next/Actual8.obl) · [Lean](next/Act.lean)

The distinction needed is between the proposed new value and the value displaced one contact ago. It can be tested **before making the proposed move**, using a reference that already exists. Preserving the previous actor's applicability under this test gives a particular law of continuation. Its math makes every successful move leave another possible move. Whether a move is issued is still an independent question.

## A general construction

The actual standing task and two-version handoff are as in 58. Suppose $x,y$ are the two held values with $B(x,y)=1$. The difference $a=x+y$ is an actual, still authorized resident, by the installation and the authentic preceding encounter. An actor value recovered without that physical premise is insufficient. Fix a nonempty family of held references $R$. Require a candidate $v$ to meet the following conditions.

1. It is an authorized resident and hits $y$, so the proposed update is $z=y+v$.
2. The preceding resident must still be able to act on $z$. This is $B(a,z)=1$, equivalent to $B(v,x)=1$ given the first condition. Equivalently $B(v,a)=0$.
3. Each $t\in R$ must actually distinguish $z$ from $x$. This is $B(t,z+x)=B(t,a+v)=1$.

These are additional operational demands, stated to exhibit a realization. The exhaustive result in 58 did **not** assume conditions 2 or 3. It independently forced the same reversible trajectory in its larger class. The single-reference version makes just one retained comparison witness of departure necessary for this test. If the task instead accepts an immediate inverse, dispense with that witness.

**Return theorem.** If $v$ qualifies on $(x,y)$, then $a$ qualifies on $(y,z)$ under stable eligibility. Indeed $a$ hits $y$ and $z$, and every reference distinguishes the next displacement by the very same bit $B(t,v+a)=1$. Thus $v\ne a$. The two turns commute, since $B(v,a)=0$. Reusing the previous actor gives the four distinct target values

$$x,\quad y=x+a,\quad z=x+a+v,\quad w=x+v,\quad x.$$

At each of the four oriented edges the next indicated resident qualifies. The current pair advances as $(x,y)\mapsto(y,z)$. The gate never asks which edge it is on. A lawful outside intervention can of course revoke a permission. The theorem assumes that does not occur. With a single reference, the observed comparison along a run satisfies $b_{i+2}=1+b_i$, where $b_i=B(t,x_i)$. This period belongs to a derived comparison. No phase register drives it.

**Exact determinacy.** The rule forces unique, indefinitely reusable proposals from this cut iff there is such a square with exactly one qualifier at each of its four edges. Sufficiency follows by induction. Necessity follows because after each step the previous resident is already a qualifier and hence must be the next one if the proposal is unique. Once around, the complete state is restored. If uniqueness fails, the existence of some continuation gives no right to pick the previous actor on demand. Even when proposals are unique the progress premise in 60 is needed. On a uniquely qualifying square the inverse update is simply swap, apply the same rule, swap. Eligibility is symmetric in the two held target values.

### A linear price for every reference

Fix a candidate square in each possible world. At an edge with last actor $a_e$ and intended actor $v_e$, collect all other permitted $u$ hitting both endpoints. A **single shared witness** $t$ works precisely when

$$ B(t,a_e+v_e)=1,\qquad B(t,a_e+u)=0\quad\text{for all such competitors}. $$

Pool the zero rows and all differences of one rows into a subspace $D$. Take any one row $c$. If $c\in D$ there is no solution. Otherwise there are exactly $2^{r-\dim D-1}$ in the unrestricted carrier. If obtainable anchors are restricted to a common linear space $P$, use the rank of the rows restricted as functionals on $P$ and test whether the restriction of $c$ is in their span. For a finite actual menu intersect the affine solution set with that menu. This is a test on a given supply. Computing a compatible ambient number in an external chart does not issue a reference.

Both E and U at eight with $7\to39$ have two commuting alternatives besides 32. Across their four possible assignments of the next resident the exact prices are

| Next in E | Next in U | Homogeneous rank | Shared single-reference solutions |
|---:|---:|---:|---:|
| 4 | 13 | 6 | 2 |
| 4 | 64 | 7 | 0 |
| 64 | 13 | 4 | 0 |
| 64 | 64 | 3 | 16 |

Of the 18 solutions, 105 and 150 give different physical actors across worlds. The other sixteen include **35**, a genuine endpoint from $3\to35$. The other endpoint 3 alone fails. There is no need to give a direction to the secondary encounter. Require the witness test for **both** its ends. On the square both test bits are one for the desired actor, and 35 already excludes every competitor. The same statement holds with the two ends swapped. This symmetric circuit attains the uniqueness in 58 without using an oriented extra reference. Use of 35 alone is a smaller operand experiment when this particular end is actually designated. The two costs differ.

At six, no one $t$ works jointly for this rule on $7\to39$, even if arbitrary anchors are supplied. At eight on $1\to17$, U has no distinct resident hitting both endpoints. These are failures in this construction. Section 60 treats stronger services.

## Why the local bit has this particular form

With a single reference and an effective candidate, let $p=B(v,x)$, $h=B(v,t)$ and $d=B(t,x+y)$. In the three-bit interface there are $2^8$ Boolean rules. Exactly one yields a single effective noninverse move at every reached cut on both rank-eight twins with $t=35$. Its truth function is

$$ f(p,h,d)=p(h+d). $$

The one rows have indices 3 and 5 under index $p+2h+4d$. This is mask 40. Of the others, 224 fail before a first common service, 28 after one, 2 after two and 1 after three. With both $B(x,t)$ and $B(y,t)$ read separately, only masks 33320 and 49704 of 65,536 work, and both give exactly the same trajectory. Indices in the larger table use $p+2h+4B(x,t)+8B(y,t)$. Neither interface succeeds with 3. [guards.py](next/guards.py) tests each table to its first failure or exact repeated cut. It independently compares every single-witness square with the linear certificate. These are finite classifications of the declared menus.

## Actual uniform local word

Write $\delta_v q=T_v q+q$. On a genuine cut compute only

$$u_t=t+\delta_x(\delta_{x+y}t),\qquad
s_v=\delta_{\delta_v x}y,\qquad
r_v=\delta_{s_v}u_t.$$

Here $\delta_x(\delta_a t)=B(a,t)x$ since $B(x,a)=1$. Thus $s_v$ is $v$ exactly when it hits both operands and zero otherwise. For a surviving resident $B(v,u_t)=B(v,t)+B(a,t)$. For several references feed the same site signal through the last operation for each $u_t$. The effect is a product of tests, independent of the order used to evaluate them. The signal stays at its originating resident. No new profile is made into a physical port.

The word uses $2k$ shared turns for $k$ references and $2+k$ local turns per installed position, with XOR, local storage and distribution separate. At eight that is 26 syntactic turns for the designated single reference or 36 for the unordered pair. The selected local change is already a contribution to the actual new value $y+\sum_v r_v$. Alternatively let its enable open the single physical actuator at $v$. Equality of the two computations requires actual nonduplicated incidence and one enabled port. A parity pool alone never certifies that fact. The actuator version needs its own physical handoff. The two live target components must survive until the local computation and the coupled update are complete. No growing history, count of calls or hidden next port is required.

The fixture prepares both initial hits with the same installed resident 32 of each bank and the blind control with its resident 16. Those roles are used to establish the stipulated input and never supplied as selector bits. [Native replay](evidence/nx-live.txt) checks the contributions individually, the four new targets $103,71,7,39$ and all four inverse updates with both orientations of the auxiliary pair and with 35 alone, in both worlds. The comparison panels in the test harness are used **after** all decisions. A negative fixture [Denied.obl](next/Denied.obl) actually fails on a generated profile as a line endpoint. The output carrier is an operand. The legal update needs a resident already connected to the boundary.

## The symmetry that remains

Exchanging the two secondary ends leaves the physical qualifiers unchanged. Swapping the two versions at the active edge preserves the qualified actor but exchanges which target would be acted on. A demand has to bind a live target. In an unpointed positive plane the swap that exchanges the two possible live ends fixes their difference, so no equivariant determination of a target is possible there. The construction uses the standing request's incidence. It derives no absolute orientation of time. A handoff, where it occurs, supplies a causal dependency, with no assertion that disjoint handoffs admit a distinguished total order.
