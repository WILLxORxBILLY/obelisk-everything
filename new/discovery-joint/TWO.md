# A shorter geometric proof and a direct signed check

[Reader calculation](prefix.py) · [Support counts](evidence/prefix.log) · [Signed check](direct.cpp) · [Signed counts](evidence/direct.log)

**Delay plus two.** In this geometry let d be the earliest turn at which some word exposes at least one member of every support, counting all stops including the initial frame. On every absence-priority run, the first hit can occur no earlier than d and at least two more turns are needed after that hit. For the original fixed menu d = 4. This proves the [common-path bound](ADVERSARY.md) without searching five-turn histories for schedules of observations.

## Why the two extra turns are mandatory

Comparison partitions the ten starting grades into two sets of five, {6,33,36,37,38} and {9,18,115,143,231}. Distinct members of the same set have comparison one. Cross comparisons vanish. The charged action T(a,v) = v + B(a,v)a preserves these comparisons by bilinearity and alternation. Thus the partition is transported to every frame. A support is totally singular and its grades are mutually orthogonal. It meets each block at most once.

Two consecutive frames expose **at most three distinct grades on a given support**. Four would require two from each frame and no common hit. Both old hits u,w, one per block, would have to move. Thus B(a,u) = B(a,w) = 1. A new hit would have the form v+a for some old grade v. If v is in the first block it is orthogonal to w in the second, so B(v+a,w) = 1, impossible for two grades of the support. The other block is symmetric. This argument works for every charged actor, including ones outside the historical menu.

With fewer than d turns some support misses every exposed grade. It remains compatible with every earlier absence, preventing the first forced hit. After the first hit two consecutive frames cannot supply four independent signs. Hence the absence-priority history needs d+2 or more turns as well as fifteen misses and four hits. No assumption about how the actor is chosen from the available menu enters this proof.

## Independent signed-table exclusion

[raw.py](../discovery-expend/raw.py) supplies the original first panel, case permutations and unmodified ternary columns. For every prefix of up to three turns, intersect the sets of states with code 1 at all exposed coordinates. Even the least intersection at depth three has 192 signed members. At depth four there are words with none. Group all states just by the pattern of absence in the 135 columns. At the 242 distinct fourth frames, for every fifth actor compare the complete ordered answers of both stops inside each group. Reference corrections and slot permutations are common bijections. The resulting 8,363,520 incidences all have multiplicity at least two. All pre-fourth readings on the adverse path are absent, so these same-support twins agree throughout. Earlier stopping can be padded with arbitrary turns. This does not use the geometry code's sign rank, neighbor table or forced-hit computation.

## A sensitive control

[expand.py](expand.py) pulls unseen supports back to the starting coordinates after each move, then selects from an actor menu in **those coordinates**. With eight such relative actors the minimum at three turns is 22 invisible supports. This differs from the 12 in the historical fixed coordinates. The two eight-actor models cannot be interchanged. For the complete set of 120 charged actors conjugation preserves the menu, so the relative and fixed descriptions agree. [Counts](evidence/expand.log) give 5,400 of 1,728,000 charged triples with no invisible support. Two turns always leave at least 24 supports invisible. The enlarged menu therefore has d = 3. This is a change of the expenditure model and supplies no free actuator in the historical theorem.
