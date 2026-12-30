# A beat with one chance: nothing is left out, and the mix evens out

Agent-written, Dec 30, 2026 (Maldacena session). For step 168. The last part is checked in Lean (`any_beat`, `checks/EveryRound.lean`). **The argument with chance, parts 1 to 5, is on paper.** The framework session attacked it the same day, line by line. It holds. Three places to say more are worked in.

## The claim

Start with finitely many things that hang together, some two of them other. Things stay. In each beat every ready comparison goes with the same chance c, more than 0 and at most 1, whatever the others do. (A comparison is an ordered pair of others, not done yet.) Let K be all the kinds that can be made. Then, with probability 1:

1. everything that can be made is made;
2. if silence breaks somewhere in K (a silent to b, b to c, a other to c), the share of each kind goes to 1/|K|. That is every frame except one pair and its copies.

*Supplied:* the beat, the chance c, and that the comparisons of one beat do not sway each other. That c is the same for all follows from "only those two" (step 146, `one_amount`).

## Words

x(m) is how many things of kind m there are now, y(m) how many after the next beat, s(m) how many there were at the start. Q(m) is the number of ordered pairs of others that make m: the sum of x(n) x(m + n) over the d kinds n that are other to m; d is 2 or more. Each done pair has made one thing, so r(m) = Q(m) − x(m) + s(m) pairs are ready to make m. a is the least x(m) over K.

## Part 1. Nothing is left out

A ready comparison still waits after j beats with chance (1 − c)^j, which goes to 0. So with probability 1 it is done. What can be made is countable. By depth, all of it is made. There is no end of things of each kind that can be made: from w of kind m and u other to it, `[[w, u], u]` is of kind m again. So a grows beyond every bound.

## Part 2. A good beat

From here on every kind of K is there, so a is 1 or more. By part 1 that comes with probability 1.

Call a kind m *full* if x(m) > Q(m)/2, else *open*. An open kind has r(m) ≥ Q(m)/2 ≥ a². Call a beat *good* if for each open kind the number of new things differs from c r(m) by at most c r(m)^¾. By Chernoff's bound a beat fails to be good with chance at most 2|K| exp(−c a/3).

In a good beat with a ≥ 4 an open kind gets at least c r(m)/2 ≥ c Q(m)/4 new things.

*Of three kinds m, n, m + n that are other to each other, at most one is full.* If m is, x(m) > x(n) x(m + n), for Q(m) ≥ 2 x(n) x(m + n). If n were too, x(n) > x(m) x(m + n) > x(n) x(m + n)², which can not be, as x(m + n) is 1 or more.

## Part 3. After a good beat no kind is near full

Let m be any kind, n other to it, p = m + n. Then y(n) y(p) ≥ (c²/4) a² times the greater of x(n) x(p) and x(m):

- *n and p open.* y(n) ≥ c Q(n)/4 ≥ (c/2) x(m) x(p) and y(p) ≥ (c/2) x(m) x(n). So the product is at least (c²/4) x(m)² x(n) x(p).
- *n full.* Then p is open. y(n) ≥ x(n) and y(p) ≥ (c/2) x(m) x(n), so the product is at least (c/2) x(n)² x(m). And x(n) > x(m) x(p), so it is also at least (c/2) x(m)² x(n) x(p).
- *p full.* The same with n and p changed.

Add this up over the d kinds n. The new Q(m) is at least (c²/8) a² (Q(m) + x(m)) ≥ (c²/8) a² y(m). So **after a good beat y(m) is at most 8/(c² a²) of the new Q(m)**. For a ≥ 4/c no kind is full then.

If no kind is full, a good beat makes a at least (c/2) a², which is 2a or more. So from the second good beat on, a doubles at least each time.

## Part 4. From some beat on all are good

Take a level A, at least 4/c, so that parts 2 and 3 apply. With probability 1 there is a first beat with a ≥ A (part 1). Numbers never fall. So as long as beats are good, a is at least A, A, 2A, 4A, ... from there. Each bound of part 2 holds whatever happened before, for the comparisons of one beat are independent once the past is given. On the event that the beats so far were good, the least number is known to be at least so large. So the chances may be added up beat by beat. The chance that any of them fails is at most 2|K| times the sum of exp(−cA/3) (twice), exp(−2cA/3), exp(−4cA/3), and so on. That goes to 0 as A grows. So with probability 1 all beats are good from some beat on.

## Part 5. The mix

From there on, y(m) = x(m) + new things, and it differs from c Q(m) by at most 2 x(m) + s(m) + c Q(m)^¾. As a part of c Q(m) that is at most

  16/(c³ a'²) + s(m)/(2c a²) + 1/a^½, with a' the least number one beat before.

As a doubles each time, these parts add up to a finite sum. That is what `any_beat` asks (`Beats`: g = c, and δ the parts above). It gives: the ratio of any two kinds goes to 1. ∎

## What it does not say

- That nothing is left out in *every* run. For c below 1 it is so with probability 1. For c = 1 it is so in every run.
- One pair and its copies: there the mix goes on swinging in drawn runs, and the size of the swing depends on c. [scan: `checks/BeatScan.py`] Not proved for c below 1.
- Comparisons that sway each other in a beat. If all go or none, it is rounds with pauses, and step 162 covers it. In between: not examined.
- A start with no end.
