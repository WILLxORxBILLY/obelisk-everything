# Five sign readings identify all 30 signed gaps

[Futures.obl](Futures.obl) tests the compact case 11 from [Four](../../makers/native/FOUR.md). Its only observation is the sign in the dictionary's X-before-Z convention, initially and after each turn. Both candidate states undergo the **same known prefix**. The test then uses a fixed sequence of four actors.

## The continuation

Write a real two-wire word as $(x,z,s)=(-1)^s X^x Z^z$, with two bits each in $x,z$. Use both signs over each nonzero mask $(x,z)$. For a right actor $(u,v,t)$ the two orders disagree exactly when $h=x\cdot v+z\cdot u=1$, with all arithmetic modulo two. On such a row multiply on the right. On all other rows leave the state unchanged. The resulting word is

$$ (x+hu,\ z+hv,\ s+h(t+z\cdot u)). $$

| Step | Actor | Sign change in initial coordinates |
|---|---|---|
| 1 | $+XI$ | $z_1$ |
| 2 | $+IX$ | $z_2$ |
| 3 | $-ZI$ | $x_1+z_1$ |
| 4 | $-IZ$ | $x_2+z_2$ |

For sign observations $s_0,\ldots,s_4$ let $d_i=s_{i-1}+s_i$. Then $z_1=d_1$, $z_2=d_2$, $x_1=d_1+d_3$ and $x_2=d_2+d_4$. The initial sign is $s_0$. All 30 nonconstant five-bit strings occur. For example $+IZ$ gives 00110 and $+IJ$ gives 00111. Dropping the last reading leaves them indistinguishable. Four binary readings separate at most 16 states, so five are optimal even if the actors can be chosen adaptively.

The program lists the 15 nonzero masks in binary order $x_1 x_2 z_1 z_2$, first positive then negative. A probe pair records the sign in the profile columns. These five input coordinates let the program compute activity by the displayed formula. Only the five signs enter the successful separation test and the source of the recovery test. No transition table or output strings are supplied.

## What remains different

Each turn is a permutation. Its inverse is the turn by the inverse word. A known prefix therefore permutes the 30 possibilities before the same five-read test. Recover the state there, then undo the prefix in reverse order.

Take the same state $+ZI$ and compare two right actors. The program checks their order quotients on that state to confirm activity. The internal actor $+JX$ sends it to $-ZI$ after two turns, whereas the mixed actor $+XI$ returns $+ZI$. Across all 30 states an internal actor's square changes 16 signs. A mixed actor's square fixes every state. Conjugating permutations preserves these counts, so no renaming of states can interchange those two turns.

## Scope of the checks

* The [native receipt](Futures.json) records 14 successful judgments. The [exported certificate](Futures.cert.lean) checks the profile columns and concrete word tests. Its [Lean log](Futures.lean.log) contains 41 axiom reports.
* The [bridge](FuturesRows.lean) uses the actual dictionary products in both orders to decide activity. It verifies all five exported sign columns, the double turns, inverse and closure, and separation after an arbitrary common prefix by induction. Its [seven reports](FuturesRows.lean.log) use only propositional extensionality.
* The [replay](replay_futures.py) reruns [Volume](../../makers/native/Volume.obl) and [Four](../../makers/native/Four.obl), checks that the projected edges equal the full bank of 30 words and verifies activity by shared endpoint on all 900 ordered pairs. The additional enumeration below is a Python check.

## Which fixed schedules are optimal?

On the 15 labels, consecutive sign changes are independent of the starting sign. Each turn permutes labels, so each of the four change columns has the same number of ones as its actor on a fresh bank. Fifteen distinct four-bit strings omit exactly one possible string, so each column needs seven or eight ones. An actor with both masks nonzero has four ones, since $h$ and $t+z\cdot u$ are independent affine bits before their conjunction. A pure actor gives zero or eight. Only positive pure X and negative pure Z actors reach eight.

Among the resulting $6^4$ candidate schedules, the replay finds exactly 216. They use two distinct pure X masks and two distinct pure Z masks, in any order. Each observed change is a linear comparison with the current mask. The current mask differs from the initial one by earlier actors weighted by their observed changes. Subtracting their known contributions gives four comparisons against the initial mask. These separate exactly when the four actor masks span the four coordinates. The count is $\binom42(3\cdot2)^2=216$.

## Replay

Use Lean 4.36 on PATH and the same compiled kernel and binary as [the earlier native study](../../six/native/WORDS.md).

~~~sh
python3 -IB replay_futures.py "$KERNEL" "$BINARY"
~~~

The [run log](replay_futures.log) records source and evidence hashes. Every single judgment reversal fails at the changed index. The raw exporter exits 2 because StandardComplexity is unavailable. The runner omits only its unused import, verifies the remaining declarations and builds the bridge in a temporary directory.
