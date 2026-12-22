# Proof: the horizontal plane is the compass of a system's exchange loop, and A is its centre

Agent-written 2026-11-08 on Billy's order, "Okay prove it then". The proposal comes from `survey-20261108/pass4-horizontal/SYNTHESIS.md`. It rests on Billy's rulings of the same day:
- the vertical axis is "how much else rests on this" ("Yes precisely");
- the local model comes first;
- "A is the apex. So if the y axis is measuring firmness then the other two axes should not co move with firmness".

Numerical checks: `py/test_plane.py`, 7 tests, passing.

Each step is tagged:
- **[P]** premise, stated so it can be accepted or rejected;
- **[M]** proved from the premises;
- **[E]** worked example.

What is proved is only as good as the premises. They are listed first, in plain words, so Billy can see exactly what he would be accepting.

## Premises

**P1 (a bounded system).** The local system has a boundary that splits everything relevant to it into four classes:
- **outer (E):** the environment it is coupled to;
- **input (S):** the outside acting on the inside;
- **inner (I):** its own internal states;
- **output (O):** the inside acting on the outside.

The inside and the outside affect each other only through the boundary. Formally, I and E are independent given S and O. This is the Markov-blanket partition (Friston 2013, J. R. Soc. Interface; Pearl 1988). Influence runs in a loop: E → S → I → O → E.

**P2 (where a fact sits).** Each fact has shares p = (p_E, p_O, p_I, p_S), which are non-negative and sum to 1. They say how much of what the fact is about lies in each class. A fact wholly about the system's own gas has p_I = 1. A fact about a wind blowing out has p_O = 1. A law about the whole loop spreads its share across all four.

**P3 (what A is).** A is the system existing as a bounded loop: the balance it keeps. It is defined by the structure in P1 alone and not by any particular state. So any relabelling that preserves the structure leaves A unchanged.

**P4 (gradual descent, the same in every direction), needed only for Theorem 5.** Going down one step of presupposition (from a fact to one that rests directly on it) moves a fact's lean by at most c, whichever way it moves. This is already ruled, not a new choice:
- Billy, 2026-09-30, on the cone: "a perfect right cone, where the two acute angles are each 45 degrees";
- Billy, 2026-11-08, on reach: "consistent with relativity in timespace", where no direction of space is privileged.

A perfect right cone is round, and roundness means the same limit in every direction.

## The compass

**Definition 1.** Put the four classes at the four points of a compass, which are Obelisk's poles:
- E (global) at 0°;
- O (output) at 90°;
- I (local) at 180°;
- S (input) at 270°.

A fact's **lean** is the share-weighted point L(p) = Σ p_k u_k = (p_E − p_I, p_O − p_S), where u_k is the unit arrow toward class k. Its direction is the mix of classes the fact is about. Its length is how far it leans away from balance.

Going round the compass clockwise follows the loop in order: E → S → I → O → E. The four in-between directions, at 45°, 135°, 225° and 315°, are the loop's four links.

## Results

**Proposition 1 [M] (no fixed quality can put A in the middle).** Let q be any quality that never increases from a fact to something that presupposes it. Every fact presupposes A, so q is largest at A. A therefore sits at an end of q, not its middle, unless q is the same everywhere.

*Proof.* For any fact g there is a chain of presupposition from g up to A, along which q never decreases, so q(g) ≤ q(A). ∎

This is why firmness, scope ("global" read as "about everything") and generality all fail as horizontal axes. Each one ranks A as the most extreme fact, which is exactly the co-movement with the vertical axis that Billy ruled out. (Checked on 200 random systems.)

**Proposition 2 [M] (the loop's symmetries).**
- The four quarter-turns of the compass (E→S, S→I, I→O, O→E, and their repeats) preserve the loop.
- The half-turn (swap inside with outside and input with output together) also preserves P1's separation of inside from outside. So does each of the two separate swaps (inside with outside only; input with output only). The quarter-turn does not: it would make the inside a boundary.
- On the compass, the half-turn sends every lean L to −L, and the two separate swaps are reflections across the two axes.

*Proof.* Check each relabelling against the loop's four edges and against the pair {I, E}. ∎ (Checked.)

*Refinement, 2026-11-08 (research pass 5, D1).* The two separate swaps keep inside apart from outside but reverse the loop's direction (E→S→I→O becomes E→O→I→S). They are symmetries of the boundary, not of a directed law of motion; only the half-turn is both. Theorem 3 uses only the half-turn, so it is unaffected. See `PROOF-DYNAMICS.md` §2.

**Theorem 3 [M] (A is at the centre for a reason).** Under P1 and P3, A's lean is zero.

*Proof.* By P3, A is unchanged by the half-turn, so its shares are too: p_E = p_I and p_O = p_S. Then L(A) = (p_E − p_I, p_O − p_S) = (0, 0). Equivalently, the half-turn sends L(A) to −L(A), and the only point equal to its own negative is the centre. ∎ (Checked on 300 cases.)

In plain words, A is the balance: inside matches outside and coming in matches going out. No relabelling of the loop can move it, and only the centre stays put under them all. That is the principled reason Billy asked for, and it is what Proposition 1 rules out for any fixed quality.

**Lemma 4 [M].** A change of shares moves the lean by at most the total share moved: |L(p) − L(q)| ≤ Σ|p_k − q_k|.

*Proof.* Each unit arrow has length 1, and the triangle inequality gives the bound. ∎ (Checked on 2,000 cases.)

**Theorem 5 [M] (the cone follows, and it is round).** Under P4, a fact k steps of presupposition below A leans at most ck from the centre, and every direction allows the same reach. So the reach of A is a round cone that opens with depth. Its vertical half was already a theorem (pass 3); this is the horizontal half.

*Proof.* By Theorem 3, A's lean is 0. Each step adds a lean change of length at most c, so after k steps the triangle inequality gives |L| ≤ ck. The bound does not depend on direction, so the set it allows at each depth is a disc. ∎

**Remark 6 (other shapes, ruled out by "perfect right cone").** Other limits on leaning give other shapes. They are recorded here because they contradict the ruled round cone, not as open choices:
- **Content moves between classes** (P4): a square with its corners at the poles. A fact leans furthest when it is purely about one class.
- **Each axis drifts under its own limit:** a square with its corners at the 45° links. A fact leans furthest along the links of the loop. This is exactly Obelisk's prediction that "four corners" are where expressions depart furthest (checked).

Under the ruled round cone, the four 45° links are still real places: the loop's links, such as "output reaching the outside". They are simply not where reach is longest.

Proposition 2 and Theorem 3 hold in all three cases; only the shape of the reach changes.

## Independence from height, worked through

**Example 7 [E] (a galaxy as a gas regulator; Lilly et al. 2013, ApJ 772).** Ten facts, each with shares and with what it rests on:
- **At the top:**
  - A: "the galaxy persists as a regulated reservoir: inflow balances outflow plus star formation";
  - mass conservation.

  Both are balanced, with lean 0.
- **Middle:**
  - inflow set by halo accretion: outer and input, at 315°;
  - star-formation efficiency: inner, at 180°;
  - winds proportional to star formation: output and inner;
  - enriched gas returning to the halo: output and outer, at 45°.
- **Bottom, where nothing rests on them:**
  - a measured halo temperature: outer, at 0°;
  - an observed infalling cloud: input, at 270°;
  - a measured gas mass: inner, at 180°;
  - an observed wind: output, at 90°.

**What the computation shows.**
- A is the most presupposed fact and sits at the centre.
- All four compass directions occur at the bottom, and several directions occur in the middle.
- How far facts lean grows as you go down, which is the cone. Which way they lean does not follow height, which is what Billy's rule requires.

Each fact's vertical place is the share of the ten facts that rest on it. With those places, every fact sits inside or on the round cone, as Reach requires. Facts at the bottom are mostly, not purely, about one part (85%), and the efficiency fact is mostly inner (70%).

That is a construction showing that independence is possible, not a measurement of a real galaxy. (Checked, including Reach.)

Pass 4's report H1 fills all eight corners of the cube the same way, for the galaxy and for a polity in Easton's model (Easton 1957, World Politics).

## What this does not prove

- **That real systems have a clean boundary.** P1 is a premise. Some argue boundaries belong to the model, not the world (Bruineberg et al., Behavioral and Brain Sciences, 2021/22). Others show the boundary conditions often fail (Biehl et al.; Aguilera et al.).
- **That the shares can be measured** for real facts. P2 is a definition. No real system has been scored yet.
- **That A is the balance and not a stored setpoint** (P3). If A is a setpoint held inside the system, it is an inner fact, and Theorem 3 fails.
- **Which reach shape is right** (Remark 6). That is a premise to choose.
- **Anything about many systems.** Inputs that A itself rests on, such as the Sun for Earth's climate, belong to a larger cone. That was deferred by Billy's ruling.
