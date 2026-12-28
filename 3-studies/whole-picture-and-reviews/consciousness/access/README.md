# Who can tell if the two memories agree?

[Inspect the three experiments](index.html) · [Local access and timing proof](Access.lean) · [Private comparison proof](Private.lean) · [Verification](check.log)

**In the original loop each memory affects its own cell. Neither cell can tell whether the two memories agree.** An observer with the two private action logs could answer immediately. The observer who sees just the public answers cannot. These are three different ways of drawing the boundary around the same experiment.

With one change in update order, a single internal action answers the joint question, even though the whole public record can still fail to answer it. A separate construction establishes that two circuits can have identical public records forever and disagree about whether such an action occurs.

## The test

Keep the [closed pair](../closure/README.md), including its [fixed selector](../closure/WitnessData.lean). The charge of each cell has six binary coordinates on A, B, C, D, d, e. The public answer $p$ is its D coordinate. The old bit $H$ is its D coordinate XOR its d coordinate. Each available turn A, B, C, K or e preserves $H$, with $K=D+d$. Sums in the tables are written by juxtaposition. A turn about $q$ sends $x$ to $x+B(x,q)q$. Every turn in the displayed runs is positive, so it adds its axis.

Set the initial charges independently to $x=A+i d$ and $y=B+j d$. Their old bits are $i,j$. The question is $E(i,j)=[i=j]$. A test for access should distinguish three claims.

1. **Retention.** The full state determines the answer.
2. **Local recovery.** A component's available record determines the answer. By the Obelisk recovery criterion, cases agreeing on that record must agree on the answer.
3. **Use.** A particular existing choice or state change distinguishes the answers. We specify which action and when. Inferring a Boolean function from a whole trajectory does not establish that a device computes it as a separate signal.

## 1. The original loop

Both cells choose from the same snapshot. The left selector receives $(x,p(y))$ and the right receives $(y,p(x))$. At the very first turn we get

| Old bits | Left action | Right action | Public answers before turn |
|---|---|---|---|
| 00 | B | C | 00 |
| 01 | B | A | 00 |
| 10 | C | C | 00 |
| 11 | C | A | 00 |

Changing only the left trace changes its action between B and C. Changing only the right trace changes its action between C and A. These are interventions on the initial d coordinates with identical present charges. All four ordered action pairs are different. An observer given both actions recovers both old bits. Neither cell receives both actions.

Give the left cell even its complete infinite sequence of charges, incoming answers, selected turns and successors. At any fixed $i$ this sequence is identical for $j=0$ and $j=1$. Yet the value of $E$ changes. The right cell faces the same obstruction with the roles reversed. [Lean proof](Access.lean#L23)

The argument generalizes. Two runs of a deterministic subsystem with the same initial local state and identical incoming messages have identical local histories, by induction. More local processing or archiving the same messages cannot help. A distinction first confined to one side must change something crossing the boundary to affect the other side. If an observer sees that entire channel, perfect public concealment of *every* input distinction prevents this transfer under the stated starting conditions. [General induction](Access.lean#L86)

The whole charge pair still determines $E$. Its two local computations in the original loop never need $E$. Treating the pair as one mathematical object makes a joint decoder easy to write. It supplies no extra physical connection.

## 2. A change in the timing of one message

Number rounds from zero. Run the original rule through round 6. In round 7 only, let the right cell finish first and let the left cell read its updated answer. Then resume simultaneous updates. The starting states, available axes, selector tables and two one-bit connections are unchanged. The change to the schedule is an intervention. The original loop does not choose it spontaneously.

* At round 7 the right turn is K in all four histories. Its answer changes from 1 to 0. The left cell with old bit 0 receives 0 in time to choose K instead of e. With old bit 1 its choice stays B.
* At round 8 the left public bit equals $i$. The right cell now has a signal carrying the other cell's history. Its own action is A precisely for input 10, and C otherwise.
* By round 14 each run has rejoined its original ten-state cycle. For $i=0$ the cell pair is at original position 6, and for $i=1$ it is at position 4. Both cells continue using all five operations. The phase difference carries the left memory.

At round 18 the right selector has the following inputs and consequences.

| Old bits | Left public answer | Right charge | Right turn | Next right charge | Next A coordinate |
|---|---:|---|---|---|---:|
| 00 | 0 | B | C | BC | 0 |
| 01 | 0 | Bd | A | ABd | 1 |
| 10 | 1 | B | A | AB | 1 |
| 11 | 1 | BCde | C | Bde | 0 |

Thus the existing right selector chooses C exactly for agreement. Its next A coordinate is $i\oplus j$. No decoder is needed to put the mismatch bit into that coordinate. The test is calibrated to a particular round and recurs every ten rounds. No permanent flag or report of the meaning of the coordinate is assumed. [Proof of the action and resulting coordinate](Access.lean#L77)

**The public observer can still fail.** For 10 and 11 the entire public sequence is identical. With $i=1$ the changed round already lands on the original state at round 8. The original public equality therefore persists forever. Yet at round 18 the right action is A for 10 and C for 11. The observer sees three possible public records across the four starts. Some information is exposed by the timing change, while agreement is still unrecoverable in general. [Infinite collision](Access.lean#L120)

## 3. What can a public record establish about the inside?

Construct a second circuit with a private input from the right to the left. This is an added capability. Let $\pi$ exchange the B and C coordinates. It preserves the comparison table, the public answer and the old bit. It fixes A, d, K and e. The right bit $j=H(y)$ is invariant. Replace the left choice by

$$Q'(x,y)=\pi^j Q(\pi^j x,p(y)).$$

Keep the right choice unchanged. At every round the new left charge is the original left charge with B and C exchanged exactly when $j=1$. This holds initially since $\pi$ fixes both left starts. It propagates because relabeling both the charge and turn axis commutes with the update. The right cell receives the same public bit as before. Thus every public answer in the original experiment survives unchanged.

At round zero the new left action is B for 00 and 11, C for 01 and 10. The B coordinate of its next charge equals $E$. The original circuit cannot locally decide $E$ even with infinite observation. The second does so immediately, with the very same public output for each start. [Lean proof](Private.lean)

Consequently an outside observer given only these public traces cannot infer whether there is an internal act of comparison. An observer given the private wiring or additional interventions has a different experiment. This conclusion is about the records and mechanisms specified here. It does not establish awareness or subjective experience.

## Verification

Run **bash check.sh /Users/will/Developer/obelisk-v6** in this directory with the sibling checkout built and Obelisk Local installed. [Log](check.log) · [Native requests and replies](recovery.json) · [Independent replay](audit_access.py)

Lean checks the infinite local collisions, timing intervention, return to the cycles, round 18 comparison, infinite public collision and alternative private circuit. The Python replay checks the first 30 rounds, tests positive steps, and submits the observation records to Obelisk Local. The accessible action pairs are encoded by their six axis coordinates. [Browser checks](test.cjs) use Playwright and Chrome. [Results](browser.log)
