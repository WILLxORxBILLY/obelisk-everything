# Turns BOX.md (78bde375) into the next one: perl -0pi fix_box_1.pl BOX.md
s{(in the words of `ELLIS-grounded\.md`\.) No Python\.}{$1 Corrected the same day: sections 4, 5 and 7. My first count asked only if at least 4 waves run, and missed that the rival has 6. No Python.};
s{With the tick upright, the edges of space may still lean\. Then there are 4 waves, and they run if the tick is short enough\. The law has nothing against it\.}{With the tick upright, the edges of space may still lean. For small leans there are 4 waves, and they run if the tick is short enough. The law has nothing against it.};
s{## 5\. The runner-up\n.*?\n## 6\.}{## 5. The runner-up, and why it is out too

There is one rival. Give each place eight nearest neighbours in space and not six: four edges alike, x, y, z and one against all three. The tick is upright. And if all its links are links of the register, they also say how to cut it.

**It falls for the same two reasons as the all-alike box.** [Program: `rival.lean`]

| Tick² | Waves that run, 60 ways by chance |
|---|---|
| −0.10, −0.20, −0.25 | 6 in all 60 |
| −0.28 | 6 in 51, 4 in the others |
| **−1/3 (the tick of run 43)** | **6 in only 22,** 4 in the others |

- **One wave too many.** Beside the two shapes there is a third wave, a fast one that never becomes slow. The start would have to give 6 numbers for each way and not 4.
- **It does not fit run 43.** Above about −0.257 for the square of the tick the third wave runs away for some ways.

(My first text said: "There are 4 waves. The longest tick is again 1/√3." I had only asked if at least 4 run. So I had struck this box for a thin reason, one edge too many. Now there are two good ones.) The third wave comes in when the three edges lean away from each other by somewhere between 0.05 and 0.1, at a tick² of −0.2.

## 6.}s;
s{- \*\*Weight leans the boxes a little,\*\* by about 2 × 10⁻⁶ near the sun\. Then the cut leaves a trace, that small\. Which cut it is, nothing says\. So where space is not flat, the law on a net of cubes is not quite fixed\. That is a gap\.}{- **Weight leans the boxes a little,** by about 2 × 10⁻⁶ near the sun. Then the cut leaves a trace in the lag, of about an eighth to a half of the lean, times k². That is far below anything seen. Which cut it is, nothing says. So where space is not flat, the law on a net of cubes is not quite fixed. That is a gap.
- **And there is a jump.** If the three leans add up to nothing, as 0.001, −0.001 and 0, one of the two shapes gets another lag, up to several times the old one. It does so however small the lean is. For the way 1, 2, 3 it is 0.064 k² and not 0.010 k², at leans of 0.02 and of 0.0002 alike. [Program: `rival.lean`] The reason is the length that nothing holds (`WAVES.md`, section 4). A lean holds it, and the more the leans add up to, the better. Where they add up to nothing, it is as good as loose, and moves with the news. Long waves do not feel it, since it goes with k². And where space bends, this can only happen in thin layers, where the sum goes through nothing. [Mine] But it shows that the free length is a true fault of the straight box. What holds it there is not found.};
s{- That only the straight box is free of a trace of the cut\. I tried five boxes and five ways, and proved nothing\.}{- That only the straight box is free of a trace of the cut. I tried five boxes and five ways, and proved nothing. Small leans of nine kinds left a trace too.};
s{(\| `gen\.sh` \| Writes U1, U2 and U3 \|)}{| `rival.lean` | The third wave of the rival, and the jump |\n$1};
s{it gives again the lags of `leaning\.lean`, and the formula of the paper\.}{it gives again the lags of `leaning.lean`, and the formula of the paper.}i;
s{That is a link from a place to itself\. The law reads it from the present state\.}{That is a link from a place to itself. The law reads it from the present state. (That things which are the same to all count as one is a demand of Lincoln's round 37, `one` in `back_again`, `checks/lincoln/r37/Order.lean`. It is taken there, and not proved.)};
s{The boxes are straight where the net is plain\. New places go in by pairs\. \*\*So the question is still: what does short news do on an uneven net\?\*\*}{The straight box comes out, and it has a length at each place that nothing holds. A lean, however small, can make it matter. **So the question to force is: what holds the loose length?** After that comes the old one: what does short news do on an uneven net?};
