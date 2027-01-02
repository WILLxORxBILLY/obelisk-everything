# Audit: can a price be a count of comparings?

Agent-written by the auditor, Jan 1, 2027 (UTC). The 6 theorems of `Price.lean` are right (rebuilt, same file; no `sorry`). **Claims 3 and 6 say more than they show.** They hold for a count taken with a plus, over gaps that are all free. Ellis takes the least over *allowed* gaps, which must make up what is told. There the count can have a least, and taken with a minus it can even *be* the sum of squares. New proofs: `AuditPrice.lean` (8 results, no `sorry`). Program: `price48.py`.

| Claim | Verdict | Old? |
|---|---|---|
| 1. In the record it moves | Right | |
| 2. In the end it is what the two are to each other | Right, with both orders as two acts | |
| 3. It never picks a least | **False where something is told** | |
| 4. So for any price | Right for free gaps only. With a told total "a gap by itself costs nothing" says nothing | Standard: a form that is nowhere below 0 and has a 0 on the diagonal has zeros beside it |
| 5. By the comparison alone, itself is as silent | Right. But "what they mean only" and the shared turns do allow three cases | The first half is step 51 |
| 6. So it must be supplied | **Too strong.** There is a count of comparings with a floor that looks at the two only | |
| 7. Ways, not comparings | Right for one told total, and for every size. **Not for other laws** | Asked by Ellis in section 7. The mathematics is standard |

## Is it Ellis's price?
- Whole numbers or real ones, things or an index: no matter for what is shown here.
- **Free or allowed gaps does matter.** Ellis: "four new numbers ... which must make up what is told". In `count_is_no_price` all gaps are free. That is another question.
- His "other" for two gaps has no meaning yet, as he says. So nothing here settles b / a in his net.

## Claim 3, and 4
**A told total.** Add one number to all weights, and the price changes by a fixed amount (`total_told`). So only a - c and b - c count. A price with a = 0 may be the sum of squares in other clothes.
- **Take the count with a minus:** the more comparings, the less it costs. Let the readings be other to each other, and the total be told. Then the price is twice the sum of squares, less a fixed number (`minus_the_count`). It picks just what the squares pick (`it_picks_the_squares`). So here a count of comparings *is* Ellis's price, and a > 0 was not put in.
- **When does this go through?** Just when silence is shared: what is silent to the same thing is silent to each other. If not, there is no floor (`silence_has_to_be_shared`). By program on all 1,096 nets of 3 to 5 readings: 72 have a floor, just those. On one pair, x and y, silence is always shared. With two pairs, or links far apart in a net, it is not. So in a net like Ellis's it most likely fails. That is a better reason than "never".
- Where readings are silent to each other, such a price sees only their total. It does not spread a gap among them.

**With a plus** it can have a least, too: x and y, and it is told that one gap is 2 more than the other. Then the count has just one least, at 1 and -1 (`a_line_with_a_least`). With a told *sum* of two others it has none.

## Claim 5
- By the outcome of the comparison alone it is right, and step 51 has it: a law built from comparing the two has the form c + d B(u, v).
- But "what they mean only" reads more than the outcome: it may see that two mean the *same*. No shared turn mixes "the same", "other" and "silent" (`three_cases`, any frame). So under P2 with decisions 3 and 4 three numbers stay free, as Ellis says.
- **One thing neither of you says:** then it is "mean the same", and not "are the same one". Two gaps far apart whose readings mean the same would cost a together as well. Ellis's `weight` asks for i = j, the same one. That is more than what they mean.

## Claim 6: other counts
| Count | Floor? | Only the two? |
|---|---|---|
| how often the two were compared | see above | in the end, yes |
| **how many acts went into both of them** | **yes, always** (`common_makings`), and a made thing by itself costs more than 0 (`its_own_makings`) | **yes.** But it reads how they were made, so "what they mean only" goes |
| each comparing costs by its two gaps, say their squares | yes | each term yes. What a gap costs by itself is then how many others it has, and that is a third thing [by hand] |
| fewest acts between the two | | no: it goes by what lies between (Ellis) |
| acts that settle one gap (run 79: 2 or 4) | yes, if only these count | yes, but it needs "acts settle lengths" |

So "it is no count of comparings" is true of one count, and not of counting as such. The second row also gives nearness by another road: two things with no act in common cost nothing together. That is for Ellis to weigh.

## Claim 7
- **Right for one told total,** every n, every number of gaps: if two gaps differ by 4 or more, moving 2 from the larger to the smaller gives more ways and smaller squares. [By hand] So "small cases" can go.
- **Not for other laws.** Told g1 + 2 g2 = -18 with 8 steps: most ways at (-6, -6), least squares at (-2, -8). Of 25 told values 2 fail. Nor if the gaps have different numbers of steps (4 and 8: right in 7 of 13). It holds in the limit of many steps.
- **Not new as a question:** Ellis, section 7: "Either the least price is what comes out when *all* ways of settling are done and all count alike ...". That many small steps give squares is standard (de Moivre, Laplace). [From memory]

## Replacement wording
- **3:** "With all gaps free it has no least. With something told it can: with a told total and a minus before the count it is the sum of squares, if the readings are other to each other. In a net where silence is not shared it has no floor."
- **4:** "For free gaps. If the total is told, only the differences a - c and b - c count."
- **5:** "By the outcome of comparing alone. Who may see that two mean the same has three numbers, as Ellis says. 'The same one' is more than that."
- **6:** "As the number of times two have been compared, and by what they mean only, it does not give the price in a net like Ellis's. Another count does have a floor: the acts that went into both. It reads how things were made. So 'only those two' for prices leaves a choice, and the choice is what is supplied."
- **7:** "For one told total, always. For other laws only in the limit. The question is Ellis's own (section 7)."

## Files
`AuditPrice.lean` (imports `Price`, `OnlyThoseTwo`; compiled files in `lib/`), `axioms-price.txt`, `price48.py`, `price48.txt`.
