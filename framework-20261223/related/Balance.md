# If none is favoured, all kinds end up equally common: the proof for every frame

Agent-written, Dec 30, 2026 (Maldacena session). For step 140. The algebra is checked in Lean (`checks/NoneLeftOut.lean`, `checks/DifferencesDie.lean`). **The argument with chance is on paper.** The framework session attacked it the same day, line by line. It found no error, one gap in part 4, and five places to say more. All are worked in.

## The claim

Start with finitely many things, of which some two are other and all hang together: from any one to any other there is a chain of others. At each act, every ready comparison is as likely as any other. A comparison is an ordered pair (u, v) of things that are other, with `[u, v]` not yet made. Let K be all the kinds that can be made. Then, with probability 1, the share of each kind in K goes to 1/|K|.

*Supplied:* that chance picks at all, and one at a time. (An added order. Since Billy's "Yes, all of it", Dec 30, the bare frame no longer has it, at least from one x and one y: step 168. For a beat see `related/Beat.md`.) That all ready comparisons are equally likely follows from Billy's answer of Dec 30 (steps 132 and 146). The start must be finite: with endlessly many ready comparisons no chance is the same for all of them (step 146 and what follows it).

## Words

- X(m) is how many things there are of kind m, after n acts. N = n + the size of the start. v = X/N, the shares.
- Q(m) is the number of ordered pairs of others that make m. Y is the sum of all Q(m): the number of ordered pairs of things that are other.
- seen(m) is how many things are other to m.
- C is a constant that depends only on K and the start. It may change from line to line.

## 1. The linked pairs grow like N²

Let an act make M from u and v.
- M is other to u and to v, and to everything that means what they mean. So seen(M) ≥ X(u) + X(v) ≥ 2. [`new_sees`] The act adds 2 seen(M) to Y. So Y ≥ 2 + 4n.
- n of the Y pairs are done. So R, the number of ready ones, is Y − n ≥ ¾Y.
- What is other to M is other to exactly one of u and v. So seen(M) ≤ Y/2 + 1. Since Y ≥ 2, then Y + 2 seen(M) ≤ 2Y + 2 ≤ 3Y, and the act raises √Y by 2 seen(M)/(√(Y + 2 seen(M)) + √Y) ≥ ⅔ seen(M)/√Y.
- There are at most |K|²/2 pairs of kinds that are other. So one of them, say (u, v), has at least 2R/|K|² ready comparisons. It has 2X(u)X(v) in all, so the larger of X(u) and X(v) is at least 0.86 √Y/|K|. With chance at least 2/|K|² the act is of this pair, and then √Y rises by at least 1/(2|K|).

An event whose chance is at least p at every act, whatever came before, happens at least pn/2 times in n acts, for all large n, with probability 1 (the strong law for martingales with bounded steps, used on the count of the event less the sum of its chances). So √Y ≥ n/(2|K|³) for all large n. So there is a fixed c > 0 with Y ≥ cN² for all large n.

## 2. One number never falls on the mean

Let T be the sum of X(a)X(b)X(a + b) over all lines {a, b, a + b} of kinds that are other, and F = 2T/|X|³, with |X|² the sum of the X(m)². F depends on the shares only. It is smooth and bounded, since |X| ≥ N/√|K|. The slope of 2T in X(m) is Q(m), and the sum of X(m)Q(m) is 6T.

The chance that the next thing is of kind m is Q(m)/Y, but for an error of at most C N/Y ≤ C/N. So the mean change of F in one act is at least Γ(v)/N − C/N², where

Γ(v) = (|Q|²|v|² − (v·Q)²)/(|v|⁵ Y), taken at the shares.

By Cauchy–Schwarz this is never negative. [`rises`] Split the change of F into its mean and the rest. The rest is a martingale with steps of at most C/N. Their squares have a finite sum, so it converges. F is bounded and the sum of C/N² is finite. So the sum of Γ(v)/N over all acts is finite.

This used Y ≥ cN² at every act. So fix a number n₀, and look at the runs in which Y ≥ cN² at every act from n₀ on. For the process that starts at act n₀ and is stopped at the first act where the bound fails, all of the above holds. In those runs it is never stopped. By part 1 such runs, over all n₀, have probability 1 together.

## 3. So the shares settle, and evenly, on some part of the kinds

- *Γ(v) goes to 0.* Y/N² is itself a function of the shares, and at least c. So Γ is a function of the shares with a bounded slope, on the region that part 1 gives. One act moves v by at most 2/N. If Γ(v) were above ε again and again, each time it would stay above ε/2 for a fixed fraction of N acts, and the sum of step 2 would be infinite.
- *Where is Γ = 0?* Only where Q keeps the proportions of v: Q(m) = l v(m) for all m. [`rises_eq`] Here l is the sum of the Q(m), so l ≥ c.
- *Such v are even.* Let U be the kinds with v(m) > 0. If two others are in U, so is what they make. [`holds_shut`] So any two others in U have equal shares. [`only_balance`, `checks/DifferencesDie.lean`] So U falls into parts that are silent to each other, each part hangs together, and all kinds of a part have one share. If the share is s and each kind of the part is other to d kinds of it, then l = s d. Since l > 0, no part is a single kind.
- *There are finitely many such v,* since U settles v. The shares move by less and less, and come near to finitely many points only. So they go to one of them.

## 4. No kind is left out

Suppose the shares go to such a v with U not all of K.

- *There is always a thing outside U that is linked to U.* The start hangs together and makes all of K, so it is not inside U. If some start thing is in U, a chain from it to one outside U passes from U to a linked thing outside. If none is in U, some start thing is still other to a kind of U: else all that is made from the start would be silent to U, and U too is made from it.
- Let V be all the kinds outside U that are other to some kind of U, and Z the number of things in V. So Z ≥ 1. If w is in V, n in U, and the two are other, then w + n is in V: if it were in U, so would be w = (w + n) + n.
- *An outsider sees more than half.* Let n₀ be in U and w other to n₀. Of n and n₀ + n, exactly one is other to w. So w is other to half of the d kinds that n₀ is other to, and to n₀ itself: to t ≥ d/2 + 1 kinds of the part. [`outsiders_see_more`]
- *So outsiders grow faster.* Count the pairs with one maker in U and one in V. The sum of Q(w) over V is at least 2t s N Z, but for a factor that goes to 1, and 2ts ≥ s(d + 2) = l + 2s. [`outsiders_grow`] And Y/N² goes to l. A done pair that made a kind of V left one thing in V, so at most Z of the pairs that make V are done. So at least (l + 2s) N Z (1 + o(1)) − Z pairs that make V are ready, out of at most Y. So the chance that the next thing falls in V is, from some act on, at least (1 + η) Z/N, with η = s/l > 0. (The error of part 2, C/N, would be too coarse here while Z is small.)
- *Outsiders are made only with an outsider.* Let a and b make w in V, and let n in U be other to w. Then n is other to exactly one of a and b. If that one is not in U, it is in V. If it is in U, then the other maker is w + that one, and so in V. So every pair that makes a kind of V has a maker in V, and there are at most 2ZN of them. So the chance is also at most CZ/N.
- *That cannot be.* The chance is at least 1/N, and the sum of 1/N is infinite, so Z goes to infinity. Then the mean change of log(Z/N) in one act is at least η/(2N) from some act on. Its mean square is at most C/N: with a chance of at most C Z/N the change is about 1/Z, and else about 1/N. So the squares add up to at most C log N, and what chance adds or takes away is small beside log N. (The strong law for martingales: where the sum of the mean squares is finite, the martingale converges; where it is not, the martingale is small beside that sum.) So log(Z/N) grows at least like (η/3) log N. But Z ≤ N.

So U is all of K. K hangs together, so it is one part, and all its shares are equal. ∎

## How long it takes

A left-out part catches up like a power of the number of acts: its share grows like N to the power (2t − d)/d. On two pairs that is 1, ½ or ⅓. [scan: 0.995, 0.498, 0.332] So it can take very long. From 200 things each of x, y and x + y and one each of two more, the middle one of 40 runs came within 3% of even after about 10¹⁷ acts, and the last after 10²⁵.

## Seen, not proved

The product of all the shares seems to rise on the mean, at any shares whatever. That is the inequality (sum of all x) × (sum over lines of bc/a + ca/b + ab/c) ≥ |K| × (sum over lines of ab + bc + ca). A search on 11 kinds of frame, up to 63 kinds of thing, found no exception. It would give a shorter proof. A proof by averaging inequalities alone does not exist for 10 kinds (found by a linear program, not kept here). I did not find another.

## Checks

`checks/NoneLeftOut.lean` (Mathlib): the marked facts. `checks/EveryFrameScan.py`: 9,390 cases of an outsider, and 200 runs from even and very uneven starts.
