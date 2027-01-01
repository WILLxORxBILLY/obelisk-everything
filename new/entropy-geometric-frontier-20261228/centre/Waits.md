# The exit obstruction

## No bounded timing repair

Take the supplied 512-phase order at one active name and its unchanged sign. Permit an arbitrary positive integer number of ticks on each visit before the next advance. Begin with **no** probability. A public display retains phase modulo $p$ for $p>1$ dividing 512. More generally any nonconstant reusable reading of the undelayed order already determines parity. Suppose the retained joint record updates deterministically each tick and decodes this display. It can then tell whether the display will change next, hence whether this is the **last tick** of the visit. This holds regardless of how the duration was chosen. The [Lean proof](lean/Boundary.lean) gives this consequence and the charge obstruction for every finite deterministic system.

Count ticks through $L$ completed laps. The two exit cells by phase parity have signed totals $-20L,20L$, independent of every wait. A balanced joint record would balance both unions of its cells, a contradiction. The same proof works on an invariant occupation assigning positive flow to advances with no skips, by equal flow through each phase boundary. In finite time, if $M$ ticks include those laps, with no partial visits in the panel, concavity or summing squares on the two exit cells gives
$$
 1-U_{\rm joint}\ge \frac{512L}{M}\frac{25}{4096},\qquad
 1-C_{\rm joint}\ge\frac{512L}{M}\big(1-g(5/64)\big).
$$
This also obstructs a limiting conditional maximum at positive asymptotic advance density. No assertion of convergence for unrestricted waiting follows. An unrecorded external advance command defeats the decoding premise. Treating it as public side information restores the obstruction if the next display is determined jointly.

**Even without a density bound**, a fixed finite deterministic autonomous record on an infinite stream of holds and advances becomes periodic. Infinite advance forces positive limiting advance density on that orbit. For a growing or externally driven state the finite argument alone cannot supply this density. Counting once per visit trivially discards the dwell law.

## Exact prices for a balanced display

Consider one complete lap with fixed dwell vector $w_i\ge1$. Put $c_j(p)=\sum_{i\equiv j\bmod p}\sigma_i$. To cancel every displayed discrepancy requires at least $\sum_j|c_j(p)|$ extra credits. At any mixed cell add the missing sign only. This attains the bound when both signs occur everywhere. At $p=2,4,8,16,32$ the price is always 40. For $p\ge64$ a pure cell makes it impossible. This gives a 552-tick **display**. To use the original named shell one must separately keep the original active share, for example also adjust all other name budgets to 552. If the active bill alone changes, recompute $d$.

Limit feedback to a fixed positive dwell rule on the current six taps $x_i$. Let $A_{jx}$ be the signed total of phases with residue $j$ and profile $x$. With $e_x$ extra ticks per visit, balance requires $Ae=-c$ and costs $\sum_x n_x e_x$ for profile frequencies $n_x$. The [exact verification](waits.py) checks these witnesses and inequalities on all 64 columns.

* For mod 2 add 10 at profile 1 and 5 at 3. For mod 4 add 10 at 1 and 20 at 17. Each costs 40.
* For mod 8 use $(17,22,24,29)$ with extras $(16,10,10,4)$. The row multiplier $u=(0,0,1,0,1,0,1,-2)$ satisfies $uA\le n$ entrywise and $-uc=60$. Thus this construction costs the minimum 60 even against real nonnegative extra durations.
* At mod 16 take $v=(0,1,0,0,0,0,-2,2,0,-1,0,0,0,0,2,-2)$. Then $vA\le0$ and $-vc=16$. No such rule exists, even with arbitrary positive real durations, since they can be scaled to minimum one. Finer residues inherit impossibility.
* At mod 32 an additional next-phase coordinate alone can restore feasibility. Put $z=x_i+64(x_{i+1}\mathbin{\&}8)$ and give keys $(4,5,18,26,55,57,61,517,530,534,538,556)$ extras $(20,8,8,8,8,4,8,8,8,16,8,28)$. This is a feasibility witness, with no claim about its minimum bill.
* To attain 40 on mod 32, three next coordinates are necessary and sufficient among coordinate subsets added to all six current taps. With next mask 7 give keys $(38,92,227,277,291,298)$ extras $(4,8,4,8,8,8)$. For the lower bound any paid key must occur only where its sign strictly opposes the original cell discrepancy. Otherwise equality in the absolute-sum lower bound fails. For all masks of at most two bits there is a deficit cell with no such key. Even any single linear parity of the next six bits fails this test. [The native receipt](native/Exits.obl) evaluates the six key predicates, their union and every run exit. The customer must still supply the corresponding actuator and timer.

## Best possible retention at the 40-credit minimum

Let $q$ be the least divisor of 512 divisible by $p$ for which $w$ repeats every $q$ visits. In the expanded cyclic stream the least period of the display in ticks is $P=\sum_{j<q}w_j$. Indeed a period maps run boundaries to boundaries since $p>1$, and a shift of the runs preserving their labels is divisible by $p$. It must preserve their lengths as well. The converse follows by concatenation. The least reusable state therefore records the residue modulo $q$ and the position in its run. It is a reversible $P$-cycle. In the full $M$-tick cycle its cells have size $a=512/q$ and means $c_j(q)/a$ repeated $w_j$ times. Hence
$$
 U_F=1-\frac{\sum_{j<q}w_j c_j(q)^2}{Ma},\qquad
 C_F=\frac{a}{M}\sum_{j<q} w_j g(c_j(q)/a).
$$
For full custody of the actual tick, a further $a$-symbol index over this state is necessary and sufficient, and the conditional sign then vanishes in entropy.

At minimum cost every extra tick is on the lacking sign. All runs in a paid $q$-class must therefore have that sign. For a given $q$ this works iff each nonzero $c_j(p)$ is divisible by $a$ and some subresidue has total $-a\,\operatorname{sgn}(c_j(p))$. Necessity follows by counting whole copies. Sufficiency puts $|c_j(p)|/a$ extra ticks per run on one such subresidue. All added cells are pure, so the reusable residual and conditional entropy are the raw mod-$q$ values multiplied by $512/552$. They are nonincreasing with $q$ by refinement. The [divisor check](waits.log) finds the first feasible $q$ and therefore a sharp bound for both at once.

* At $p=2,4,8$ the first $q$ is 128. The least future has 138 states and the largest possible $U_F=C_F$ is $50/69$.
* At $p=16,32$ the first $q$ is 256. There are 276 states and the largest possible $U_F=C_F$ is $32/69$.

For the listed 40-tick feedback witnesses using present or adjacent taps, $q=512$ and the hidden sign disappears completely. The same displayed fairness and the same extra bill thus admit different losses on closure. At the first feasible $q$ the displayed and refined measures refer to the **same ticks**. This separation uses no redraw. The projection onto display is genuinely fair under tick counts. Reading ability for the joint record is a separate operational assumption.
