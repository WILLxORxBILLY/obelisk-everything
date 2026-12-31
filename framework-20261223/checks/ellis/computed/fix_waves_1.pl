# Turns WAVES.md (d544195d) into the next one: perl -0pi fix_waves_1.pl WAVES.md
s{(Sixty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded\.md`\.)}{$1 Corrected the same day: the answer holds for boxes with right angles. Section 4b is new.};
s{1\. \*\*Yes, and it is exactly the same lag\.\*\* Not only for long waves, but for every wave down to two links\.}{1. **Yes, and it is exactly the same lag, if the boxes of the net have right angles.** Not only for long waves, but for every wave down to two links.};
s{5\. \*\*So the limits and forecasts of `TRACE\.md` now stand on area × gap\.\*\* They are the mildest that a plain net can give\.}{5. **So the limits and forecasts of `TRACE.md` now stand on area × gap, for boxes with right angles.** Of those they are the mildest.\n6. **If the boxes lean, it is no longer so.** The two shapes then lag by different amounts, and in some ways one of them is faster than the long waves. [Program] And nothing in the law holds the boxes straight. (Section 4b)};
s{This is known in other words\. M\. Roček}{That is a check of a known result. M. Roček};
s{\*\*So `TRACE\.md` took the mildest case\.\*\*}{**So, among boxes with right angles, `TRACE.md` took the mildest case.**};
s{It carries no news, and no thing reads it by itself\. But it is a number at each place that is not fixed\. In smooth space there is nothing like it\. If it is held when the changes are not small, is not shown\.}{This too is known. H. W. Hamber's review of this net (2009) names it: a fifth free wave, of the longest link. As far as I know, Roček and Williams found it first. Of the 15 lengths, 10 answer to smooth space (the four moves of the places are among these), 4 are held at nothing, and this one is left over. (My first text said that smooth space has nothing like it. That is so, but I should have said that it was known.)

It carries no news. But it is a gap and not a mere oddity: at each place one length is not fixed by the law.

**It is a gap of straight boxes only.** I let one edge of the box lean toward another, by any amount, and counted again without rounding. Then only the four moves are free, and the longest link is held. [Program: `free.lean`, seven shapes of box, 40 tries each]

## 4b. If the boxes lean

A net of leaning boxes is flat too, if all 15 links fit. So it costs nothing, and the law is content with it. To lean a box is only to put the places elsewhere in the same flat space. **So the law does not say how the boxes stand.** Straight boxes are one more thing in the start. I had not seen that.

And it matters for short news. Two links lean toward each other, the tick stays upright, and 0 means a right angle:

| Way | Lean 0 | Lean 0.05 (3 degrees), the two shapes | Lean 0.2 (12 degrees), the two shapes |
|---|---|---|---|
| square to one leaning link, nearly along the other | 0.0278 | 0.0346 and 0.0277 | 0.0633 and 0.0261 |
| across the leaning face, by its long diagonal | 0.0070 | 0.0080 and 0.0011 | 0.0111 and **−0.0263** |
| across the leaning face, by its short diagonal | 0.0070 | 0.0128 and 0.0059 | 0.0401 and 0.0028 |
| from corner to corner, one of the ways | 0 | 0.0005 and **−0.0025** | 0.0017 and **−0.0129** |
| along the upright link | 0.0278 | 0.0278, both | 0.0278, both |

(The lag beside k², k = 0.2. Below 0 it is faster than the long waves. [Program: `leaning.lean`])

So `never_faster` is a theorem on the rule, and the rule is only for straight boxes.

J. Washburn and E. Allahyarov (arXiv 2612.04408, Dec 1, 2026) have worked this out for another family of leaning boxes, where time runs along the longest link. They found the same: two speeds, and on some ways one of them is faster. My program gives their numbers. For their box with κ = 1 they have 5/24 and −59/24 on the face ways, and −16/9 and −23/18 on the threefold ways. With k = 0.05 it gives 0.209, −2.40, −1.73 and −1.26, and with k smaller it comes closer. So the two works check each other. They also take the step from the lag to the fastest rays, by the shedding of news, and get links of at most about one Planck length for that box, under conditions that they state. **I found that paper only after this run.**

What does it do to our forecasts? A small lean changes them little. The pull of bodies leans the boxes too, but by less than one part in ten thousand almost everywhere. [By hand] A great lean in the start would change them much. That was not worked out here.};
s{for the plain net: the lag comes from area × gap, with the same number\.}{for the plain net with right angles: the lag comes from area × gap, with the same number.};
s{What is new here is only the use: the lag against the fastest rays, and the limit for a link\.}{The use, the lag against the fastest rays, is not new either (section 4b). New here is, as far as I know, only the rule for a tick of any length beside the limits, and that it joins run 43.};
s{- \*\*An uneven net\.\*\*}{- **What holds the boxes straight.** The law does not (section 4b).\n- **An uneven net.**};
s{Nothing\. A tick is no longer free: it is at most 1/√3 of a link\.}{A tick is no longer free: it is at most 1/√3 of a link. But the start must also say how the boxes stand. With 15 lengths given for each place that is already said (line 1 of `PRICE.md`). So it is no new line, but it is one more thing that is chosen and not forced.};
s{New places go in by pairs, and pairs make the net uneven\. \*\*So the question to force is: what does short news do on an uneven net\?\*\* If it is stopped or scattered there, the forecasts change\.}{New places go in by pairs, and pairs make the net uneven. And the law does not say how the places lie, straight or leaning. **So the question to force is: what does short news do on an uneven net?** If it is stopped or scattered there, or runs ahead, the forecasts change.};
s{- Papers, by their records and from memory:}{- `leaning.lean` (argument `paper`, or `x` and the lean in hundredths) and `free.lean` run in under a minute each.\n- Read: H. W. Hamber, "Quantum gravity on the lattice", Gen. Rel. Grav. 41, 817 (2009), arXiv 0901.0964, section 10. J. Washburn and E. Allahyarov, arXiv 2612.04408 (the main text; not reviewed by a journal as far as I know).\n- Papers, by their records and from memory:};
s{(\| `exact\.lean` \| The rule without rounding \|\n)}{$1| `leaning.lean` | The lag of both shapes on leaning boxes, and the numbers of the paper |\n| `free.lean` | How many waves cost nothing, for boxes of seven shapes |\n};
