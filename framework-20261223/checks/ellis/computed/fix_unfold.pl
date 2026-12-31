# Turns UNFOLD.md (6dc35aa8) into the next one: perl -0pi fix_unfold.pl UNFOLD.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day, after a review: sections 2, 4 and 9.\n};
s{\*\*Room is the least that works\.\*\* Is it against decision 3\?}{**Room is the least that fits nature.** That is the grounding rule, and not a proof that there is no other way. The register needs nothing, and gives all at once. Chance needs a number, and fails. Room needs one rule, with a length b in it. Is it against decision 3?};
s{- \*\*It must open gently\.\*\* If the content grows evenly.*?It only changes the strength a little\. \[Mine\]\n}{- **It must open gently.** If the content grows evenly with time, the energy depends on how small it begins, and has no bound. From the square of time on, it does not matter how it begins, if H is well below one for each tick. (At H = 0.3 it still does.)
- **It must close gently too.** In this table the new place stops with a jerk: in the end it grows faster than the old ones. What is left then goes as H². I first wrote that this "only changes the strength a little". A review struck that. While space is full of light, such energy piles up, and it would be about five times as much as all light. [By hand] Nature allows about a twentieth.

So the program was run once more. Now the new place begins gently, and in the end it grows just as the old ones do: [Program: `room_3.lean`]

| H | 0.4 | 0.2 | 0.1 | 0.05 | 0.025 |
|---|---|---|---|---|---|
| Energy left, in millionths | 14,000 | 623 | 15 | 0.8 | 0.2 or less |

**From 0.4 to 0.05 it falls to about a twentieth, or less, for each halving of H,** so about with the fourth power or faster. (The last number is at the limit of the program.) Then only the births of the first few ticks leave anything, and that is light like all light of the start. Later births leave nothing that counts. So births do no harm, if they are gentle at both ends. That the places know how to do that is one more thing which is not shown.
}s;
s{`room\.lean`: 24 swings along the row, for each of 48 cases\.}{`room.lean`: 24 swings along the row, for each of 48 cases. `room_3.lean`: the same with a gentle end, with two sizes of step and four beginnings.};
s{(\| `room\.lean` \| The table of section 4 \|\n)}{| `room.lean` | The first table of section 4 |\n| `room_3.lean` | The second table of section 4 |\n};
