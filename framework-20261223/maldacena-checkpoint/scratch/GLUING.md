# Do responding areas add up when pieces are glued?

Agent-written, Dec 26, 2026, for Billy. Follow-up to `POOLED-COUNTS.md`. No repository file was changed.

## Answer

**Yes, exactly, if the pieces are joined by the loop rule.** Put one four-cell piece on each edge of a graph. Join them at the vertices with the rule of steps 35–39: only closed loops are allowed. Then the area of any cut between vertices is 0.9427 bits times the number of loop lines that cross it. Both sides recover exactly what they should.

**If you join pieces by merging legs instead, areas do not add.** The surfaces compete, and the smaller one wins. That is how holography works too. But here it holds only roughly, with many pieces and a scrambled joint. With single pieces it fails.

**So Obelisk now has each half of the holographic area rule, but in two different models.** Areas add in one. The least area wins in the other. I do not have one exact model with both.

**Labels:** **[Lean]** kernel-checked. **[computed]** my Python. **[source]** a paper. **[mine]** my reading.

## Gluing 1: the loop rule

**Setup.** Each edge carries a piece with one shared question: line or no line. A line holds the pooled counts (3, 4), so 0.9427 bits. An empty edge holds (5, 0), so 0 bits. (I flip the sign of the second pool, so that lines carry the pair.) At each vertex, a check word demands an even number of line ends. The states left are the closed loops.

| Graph | Cells | Loop states | Cuts between vertices | Area = 0.9427 × lines crossing |
|---|---|---|---|---|
| Triangle | 12 | 2 | 3 | all exact |
| Square | 16 | 2 | 7 | all exact |
| Square with diagonal | 20 | 4 | 7 | all exact |
| Four points, all joined | 24 | 8 | 7 | all exact |

[computed] Every cut had exact two-sided recovery, and Harlow's formula held to about 10⁻¹⁵. One cut can show several values. In the last graph it is 0, 2 or 4 lines, depending on the state.

**Checked in real cells.** I built the triangle from 12 cells with words and (2,1) pools only. Then I tried **all 2,047 ways** to split the 12 cells, including splits through a vertex. In 1,984 of them, both sides recover exactly, and the area is 0.9427 times the number of lines split. The other 63 are the splits where one side holds every copy of the shared questions. [computed]

**The price from last time is gone.** In the pentagon codes, most cuts lost exact recovery. Here 97% of all splits keep it.

**Two general facts** [Lean, every size]
- Loops cross every cut between vertices an even number of times. So the area comes in steps of two lines, 1.8854 bits. [`crossings_even`]
- n crossing lines have exactly n times the entropy of one. [`area_counts_lines`]

**How surprising is this?** The adding itself is not. Separate pieces always add. What is worth having is that the loop rule links the pieces, and every cut still recovers exactly.

**It resembles loop quantum gravity.** There, space is a network, and the entropy of a region is "a sum over punctures" where the network crosses the boundary (Donnelly, 0802.0880). Here it is a sum over loop lines crossing the cut. The form is the same. The groups differ, and nothing here fixes a physical area for one line. [source; the comparison is mine]

## Gluing 2: merging legs

Join two links in a row through a middle vertex: A — v — B. There are now two surfaces to cut. The holographic rule says that the smaller one gives the entropy.

**One piece per link: the rule fails.** [computed] Each link alone has 0.9427 bits.

| Joint | Entropy |
|---|---|
| Straight | 0.7956 |
| With a turn | 0.8884 |
| With a swap word | 1.0000 |

The answer depends on the joint word, and it can even exceed both links. With the straight and swapped joints, the blocks also end up with unequal sizes.

**Many pieces per link, joint scrambled by random turns: the rule appears.** [computed, up to 9 pieces]
- *Unequal links.* Link 1 has 1 or 0.1414 bits per piece, set by its question. Link 2 has 0.9427. With 9 pieces I get 0.9427 and 0.1405. The rule says 0.9427 and 0.1414.
- **The surface moves with the state.** In the first block the least cut is link 2. In the second it is link 1.
- *Equal links.* The entropy per piece stays about 5% low: 0.897 at 9 pieces. Cheng and coauthors (2206.10482) prove, for random joints, that a tie leaves a correction that grows more slowly than the number of pieces. I did not reach sizes that show it shrinking.
- *Block sizes* come out equal, except for one case at 9 pieces, which was off by a factor of 2.

## Where it still fails as geometry

1. **Superposed loops break the holographic inequality.** Take a square loop that is present with weight p. The inequality fails by exactly h(p), the entropy of "is the loop there?". [computed] For a definite loop it holds with equality. The reason is that every vertex on the loop holds a copy of that answer. The excess is at most 1 bit per loop question, so it matters less when each question controls many pieces. [mine]
2. **Gluing 1 has no least area.** All its vertices are held by one side or the other, so no surfaces compete.
3. **Which loops are present is supplied.**
4. **The graph is supplied.** This is the same gap as before: B does not know which cells are near each other.

## What it changes in Obelisk [mine]

- Steps 35–39 (loops) and the (2,1) pool fit together. The loop rule says which edges can carry a line. The pool gives each line its area.
- "Area" now has an exact finite meaning: the number of loop lines crossing a cut, times 0.9427 bits.
- The number 0.9427 is not special. It belongs to the counts (3, 4). Other pools give other values.

**Next (done):** one network with both features. See `JOINT.md`.

## Files

- `Glue.lean` (Lean 4.15.0, Mathlib v4.15.0): 4 headline theorems (`crossings_even`, `ent_two`, `ent_many`, `area_counts_lines`). No `sorry`, standard axioms. It proves the counting and the adding, not the two-sided recovery, which is computed.
