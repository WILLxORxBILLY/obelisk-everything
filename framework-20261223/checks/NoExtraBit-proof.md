# No extra bit: the proof for every frame

Agent-written, Dec 28, 2026. It belongs to `CHAIN.md`, step 108. This is a proof on paper. It is not in Lean. The framework session read it line by line on Dec 29; its four remarks are worked in. `NoExtraBit.py` also tests each numbered fact on every type of frame up to eight independent items, and `WhatElseIsRead.py` counts the result itself on the same frames.

## What is claimed

A frame: items that add, a comparison B, a charge q (steps 23, 61). A **plane** is {p, r, p + r}, all three charged and each other to the other two. A function f gives each plane a bit. Suppose that the turn carries firing to firing. For p, r, a charged and each other to the other two this says (`both_makers_turned`):

> f(p, r) + f(p, a) + f(r, a) + f(p + a, r + a) = 0. Call these four planes a **loop**.

**Claim.** There is a function c on the charged members with f(p, r) = c(p) + c(r) + c(p + r) on every plane. So f is only a choice of names.

Two remarks. Every such "names" function is zero on every loop, since a loop has six members and each is on two of its planes. And it is enough to prove the claim for finitely many independent items: the claim is a set of equations over two values, and if every finite part can be solved, the whole can.

A third remark. f is a function on all charge planes of the frame. Firing does not always make every charged member (a row of six makes 21 of 28). For the made ones only, see section 5 of `EqualOrOpposite-proof.md`.

## The proof adds items step by step

Take a frame in which something fires, and suppose that the claim holds for all smaller ones. There are three cases.

### Case 1. There is an uncharged pair to split off

Let e and g be uncharged with B(e, g) = 1, let W be what is silent to both, and let the charged members of W make all of W. Let V₀ be everything silent to e. It is smaller, so on V₀ the function f is names. Subtract them. Now f = 0 on the planes in V₀.

Each member is αe + βg + w with w in W, since v + B(v, g)e + B(v, e)g is silent to e and to g. Its comparison with e is β. And e is silent to W and to itself.

- *Fact 1.* The charged members outside V₀ are n(w) = g + αe + w with α = 1 + q(w): one for each w in W. For q(g + αe + w) = q(g + αe) + q(w), and q(g) = 0, q(g + e) = 0 + 0 + 1 = 1. So the charge is α + q(w).
- *Fact 2.* Each plane is inside V₀, or has exactly two members outside. For the comparisons of its three members with e add up to 0.
- *Fact 3.* n(w) and n(v) are other exactly when w + v is charged. With α for w and α′ for v, B(n(w), n(v)) = α + α′ + B(w, v) = q(w) + q(v) + B(w, v) = q(w + v). So the planes that are not in V₀ are steps from w to w + a, with a charged in W. Write f(w, w + a) for the bit of such a step.
- *Fact 4.* Let a and b be charged and other, so a + b is charged. By fact 3, n(w), n(w + a) and n(w + a + b) are each other to the other two. Take the loop of these three. Its planes are the three steps w, w + a, w + a + b, w, and the plane of the three sums of two of them. Those sums are in V₀, where f is 0. So the three bits add up to 0.
- *Fact 5.* Let a and b be charged, silent to each other, and not the same. Write x, y, z, t for n(w), n(w + a), n(w + a + b), n(w + b). The number of e in x + y + z + t is q(w) + q(w + a) + q(w + a + b) + q(w + b) = B(a, b) = 0, by twos, so x + y + z + t = 0. Let s = y + z = x + t. By fact 3, x, y and s are each other to the other two. Take the loop of these three. Since x + s = t and y + s = z, its planes are the four steps w, w + a, w + a + b, w + b, w. So the four bits add up to 0.

Let U be the group with one element [a] for each charged a in W, where [a] + [a] = 0, all elements commute, and [a] + [b] = [a + b] when a and b are other. A walk in U is a run of steps [a], and it stands over a walk in W. Two walks with the same ends in U go over into each other by the rules that define U. For each rule the bits agree, at every w:

- [a] + [a] = 0: the same step there and back. One plane counted twice, so 0.
- [a] + [b] = [a + b], for a and b other: fact 4.
- [a] + [b] = [b] + [a], for a and b other: both are [a + b], so fact 4 twice. For a and b silent: fact 5.

So the bits of a walk in U add up to 0 whenever the walk closes in U. So there is d on U with d(u + [a]) + d(u) = the bit of the step by a.

U maps onto W, by [a] to a. Let κ be in U and go to 0. Then d(u + κ) + d(u) does not depend on u: a step changes both terms alike. Call it ω(κ). It adds up. So it extends to a function ω on all of U that adds up. Now d + ω is the same at u and at u + κ. So it is a function on W, that is, on the charged members outside V₀. Its steps are off by ω([a]). Put that on V₀: for a charged v in V₀, v = a or v = a + e with a charged in W, let c(v) = ω([a]), the same for both. Two members a and b of V₀, with or without e added, are other exactly when a and b are, since e is silent to all of V₀. So a plane in V₀ has the parts a, b and a + b in W, and c gives ω([a]) + ω([b]) + ω([a + b]) = 0 on it. So f is names on the whole frame.

### Case 2. Two bare pairs that do not meet, and silent uncharged members

The charged members fall into two pieces with none in common, and each plane is in one of them. Each piece is case 3.

### Case 3. One bare pair x, y, and silent uncharged members

The planes are {x + u, y + v, x + y + u + v}, with u and v silent, or neither. Write h(u, v) for the bit. *Fact 6.* The loops say that h(u, v) + h(u + d, v) + h(u, v + d) + h(u + d, v + d) = 0, for all u, v, d. For d = 0 there is nothing to show. Otherwise take the loop of p = x + u, r = y + v and a = x + y + u + v + d, which are each other to the other two. Then p + a = y + v + d and r + a = x + u + d, and its four planes are the four above.

Choose the names of x + u and of y + v so that h(u, 0) = 0 and h(0, v) = 0. This keeps the loops at 0. Then:

- d = u gives h(u, v) = h(u, u + v), and d = v gives h(u, v) = h(u + v, v). So h(u, v) = h(u + v, v) = h(u + v, u) = h(v, u). So h(u, v) depends only on the set {u, v, u + v}, and h(u, u) = h(u, 0) = 0.
- The loop for u, v, d with d = u + w says h(u, v) + h(w, v) + h(u, u + v + w) + h(w, u + v + w) = 0. By the first point the last two are h(v + w, u) and h(u + v, w). So h(u, v) + h(u + v, w) = h(v, w) + h(u, v + w).

So pairs (u, bit), added by (u, s) + (v, t) = (u + v, s + t + h(u, v)), are a group. It commutes, and each element added to itself is neither. Such a group is a vector space over two values, so it has an additive function that is 1 on (0, 1). Its value on (u, 0) is a function k with h(u, v) = k(u) + k(v) + k(u + v). Give x + u, y + u and x + y + u the name k(u). Then f is names.

### These are all the cases

If nothing fires there is nothing to show. Otherwise the frame is k pairs, k at least 1, and silent members.

- k = 1, some silent member r charged: if the pair x, y is bare, x + r and y + r are uncharged and other. If it is not bare, it has an uncharged pair already. The charged silent members make all silent members, so this is case 1.
- k = 1, all silent members uncharged: the pair is bare, or nothing fires. Case 3.
- k at least 2: an uncharged pair splits off, and what is left has at least one pair. Two pairs that are not bare are, with other items, two bare pairs (step 98's count). So what is left has a bare pair x, y, or it is one pair that is not bare, with silent members. With a bare pair, x and y are charged, and for each uncharged member v silent to them x + v is charged: so the charged members make all of it, and this is case 1. With one pair e', g' that is not bare and a silent charged r, the members r, e' + r and g' + r are charged, and so is r + v for each silent uncharged v: case 1 again. With one pair that is not bare and all silent members uncharged, the frame is two bare pairs that do not meet: case 2.

The program finds the same: each type falls in one of these cases.

## What follows

Let a one-bit reading last, lose nothing, single out nothing, and let the turn carry firing to firing. On each linked piece it tells the order of the makers everywhere or nowhere (`everywhere_or_nowhere`). If it does, add the sign, which also carries (`the_sign_carries`, `sum_carries`). What is left is the same for `[u, v]` and `[v, u]`, has one bit for each plane (`one_bit_for_each_plane`), and is zero on every loop. So it is names. **On each linked piece the reading is the sign or it is empty, up to which answer is called "+". This holds in every frame.**

The method is standard (a two-valued cocycle is shown to be a coboundary). I have not searched whether this exact statement is in the literature.
