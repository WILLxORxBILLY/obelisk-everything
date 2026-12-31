# Lean checks · Blueprint 14

Run `bash lean/verify.sh` from the study directory with Lean 4.36.0 on PATH or `LEAN` pointing to the executable. The script builds in a fresh temporary directory, treats warnings as errors and compares the 42 printed dependency lists with [axioms.txt](axioms.txt). The only library dependency is Init. The printed declarations use at most the standard `propext`, `Classical.choice` and `Quot.sound`. Finite calculations use kernel reduction.

## Capacity proof

[Geometry](Geometry.lean) represents a vector by `Fin 256`. Its low four bits are $x$, high four bits $y$. Addition is XOR, $q=x\cdot y$, and $B$ is the polar form. The proofs include availability of a hitting recipient for every positive actor, actual displacement of a turn, preservation of $q$ by positive actors, and undo.

[Counting](Counting.lean) proves the cardinality bound for **every** linear bank without supposing that its rank is minimal. For a duplicate-free pairwise orthogonal list $L$, cancellation by translation gives

$$
\sum_{u\in V}\left(\sum_{a\in L}(-1)^{B(a,u)}\right)^2=256|L|.
$$

The terms indexed by $u\in L$ already contribute $|L|^3$. Thus $|L|\le16$. In a single positive fibre $F$, two members have singular difference, so they are orthogonal. If $a\in F$, then $F$ and $a+F$ are disjoint by their $q$ values. Their union is still pairwise orthogonal, proving $|F|\le8$.

[Bank](Bank.lean) treats one site's fixed linear map as a function to natural numbers with packed XOR. `Detect` is the separation of all $q=1$ inputs from idle. `Separates` demands different sites give different codes on their respective positive inputs. Detection forces the kernel to be totally singular. Its size is at most 16 and, expressed as $2^r$, this gives $r\le4$. There are 120 positive actors. `atLeastFifteen` therefore forces at least 15 distinct positive images. `packing` counts against a supplied finite set of allowed codes for arbitrary site count. `tenBits` uses 63 sites and the entire output cube except zero. No restriction is imposed on the rank beyond the consequences proved in the file. The positive menu and availability of every site's independent change are premises of this lower bound.

## Construction and actuation

[Field](Field.lean) implements multiplication by a four-bit multiplier through the shift and reduction for $t^6+t+1$. The expansion uses exactly the four low multiplier coefficients. `finite` checks the needed range and nonzero-product property on all $64\times16$ input pairs. `encLin` proves full XOR linearity of each site's encoder, `exactCode` characterizes equality with a positive input, and `sharp` proves simultaneous detection, separation and width ten. All 15 nonzero $y$ occur. The packed low field is four bits. A Lean index `i : Fin 63` denotes site `i.val + 1` in the native bank.

[Machine](Machine.lean) proves the matching predicate for each site and the reader identities used in [the generator](../machine.py). These include dual-axis transport, product, pulse mask, actual private reply extraction, two-tap detection, attribution, exact reversal, cancellation of two identical displacements and loss on a single before/after measurement around the whole reversible excursion. `fixture` checks actor 83, the two private site values 1 and 3, first receipt 789, the second address 27 and receipt 837.

[Schedule](Schedule.lean) models a finite sequence of committed instructions with arbitrary state-dependent maps. `exactBudget` relates issued steps to the remaining program. `noInfinite` bounds every run from a finite program. `sameReturn` realizes the identical data after any common prefix, with a pending next instruction or with no next instruction. `dataAlone` shows even unbounded calculation on the exposed state cannot tell the two apart without the remaining program. `stoppedOrIssued` specializes this to the site-27 opportunity after the live private reply. The interpretation of the archived language as a finite expression program is a separate source audit. These theorems do not rule out a separately supplied reactive device.

## Multiple sites

[Moments](Moments.lean) proves uniqueness for two arbitrary $t$-sparse coefficient functions under the explicit algebraic hypotheses of `Coeff`. Multiplication by distinct labels in a characteristic-two field meets these hypotheses. The actions commute, distribute over addition and have injective differences. Combining the next sample with the current sample acted on by a chosen label eliminates that label. Induction recovers the remaining coefficients and the zeroth sample recovers the head. `sparse` restricts to the union of the two supports of size at most $2t$. This is a parameterized theorem for every $t$. The [concrete decoder](../moments/moments.rs) is separately tested. The four-bit multiplier bound in Field suffices for the single-contact bank only.

The proofs are independent components. They do not formalize the historical parser, entire emitted tape, trustworthiness of an external event monitor or a physical clock.
