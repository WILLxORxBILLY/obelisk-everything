# How far apart must the two factorizations be?

## 1. What is forced

Take two disjoint stars, each with three leaves. These are the only six-target banks left by [Star](Star.md). Take arbitrary chronological words in A through H and suppose their six separate firing lists agree. This includes agreement in the original names E and F. Call A,B,C,D,G,H the **ordinary letters** here.

Choose cuts on the two words, starting and ending together. At each paired cut require equality of the six prefix lists **after deleting E and F from the lists**. The commands E and F still act on the tokens. Each paired stretch between successive cuts is a stage.

> If each stage uses at most four ordinary letters on each side, the complete extension responses agree. The number of stages, the number of E and F commands, and the lengths of the original lists are unrestricted.

Consequently, a counterexample needs a stretch with at least five ordinary letters on one side even if every available cut is used. This holds after arbitrary rewrites preserving both the lists and response on each side. The result includes the [common reduction](Runs.md) case and permits different ordinary words. In particular the construction in [Star](Star.md) uses two stages of three ordinary letters with different factorizations, separated and flanked by common steps. Its mechanism cannot succeed at the same stage bound on two stars.

### Proof with finite transition check

Label tokens by their starting positions. At a paired cut, the outside sites 2,4,5,6,7,8 hold the same tokens in the two runs. Indeed for each target, its membership bit at an outside site toggles precisely on the reported ordinary letters incident there. No deleted letter touches such a site. All eight incidence signatures are distinct. Consequently sites 1,3 hold the same unordered pair J. At intermediate cuts we may align their order by a bookkeeping E on one side, canceled by another E at the next stage's start. This changes neither the token signs nor any report at ordinary letters. This device is used only in the relaxed transition check.

Let d be the symmetric difference of the two sets of tokens toggled oddly by F. It has even size. For each star restrict J and d to that star, writing j and b. Maintain the following condition separately on both stars.

* b is empty or equals j, or
* j contains just the center and b contains at most one leaf, with the center optional in b.

Initially d is empty. The condition is unchanged on replacing d by its symmetric difference with J. Thus we may ignore differences in the number of F letters modulo two in the first and last duplicate runs of a stage. Signs are always attached to tokens, so the first run's net difference can be incorporated into the input d. Length parity still controls the swap in each run.

Here is the entire finite step. The [checker](stages.cpp) labels centers 0,4 and the three leaves following each by consecutive integers. Permuting leaves and exchanging stars gives 560 initial placements to test. Together with all allowed even discrepancies there are 2,440 input states. A route of k ordinary commands has k+1 independent swap bits. Hence there are

$$
2\sum_{k=0}^4 12^k=45,242
$$

routes per placement. Group by final aligned placement and the six ordinary lists. The program sorts by a hash and retests exact equality inside each bucket, including diagonal pairs. It tests unordered pairs since exchanging sides preserves difference. A possible hash collision costs time only.

Use one binary variable per interior gap per route. An odd F count toggles the signs on precisely the token pair in the gap. Either F parity is possible with either swap parity. At each matched ordinary report of lane i require

$$
d(c)+d(i)+\sum_{g} x_g\,[\text{exactly one of }c,i\text{ in }J_g]=0
$$

over the binary field. Here c is its center and the sum uses earlier interior gaps on **both** routes. This follows because the original equal lists have equal F parity before the same ordinary ordinal. It does not impose equal global time. We discard the remaining restrictions on E,F order. This makes the exclusion stronger.

The checker eliminates each highest set bit first, using bits 0 through 7 for input d and higher bits for gap variables. For each admissible d, rows with only input bits test consistency. Visiting gap variables from low to high forces each pivot from already assigned bits and branches on every free variable. XOR the selected gap pairs into d and test the invariant at the new J. [Both runs](logs/stages.txt) passed 98,679,456 paired routes and 2,215,987,232 assignments. [Dropping the matched-report equations](logs/stages-negative.txt) breaks the invariant already with one ordinary command. This is a failure of the relaxation.

Induct over the stages. At termination full list equality gives equal placements, and d is constant on each star by F parity. A nonempty constant discrepancy requires four tokens. The invariant permits at most two. Thus d is empty and [the signed response theorem](Six.md) applies. [Lean](Stages.lean) verifies the initial, gap, terminal and induction implications. The finite transition premise uses C++ and the argument above.

## 2. What is supplied

The stage bound is a condition on a pair of words. The six lists alone do not force it, even for words with a common answer.

Place the first center at 8 with leaves 1,2,7 and the second at 4 with leaves 3,5,6. Set P to an even positive run of D of length 2m. Compare **HPHP** and **PHPH** by concatenation. Both act as identity. The lists for 81 and 82 are PP. Those for 87 and 43 are HPH. The last two are empty. During the interval between the two H commands each D is reported by both groups. Outside that interval only the first group reports D.

There is no common nonempty proper prefix vector. Before the first H in a list of the second group, only the second word can have started with D. Between its H entries, equal numbers of intervening D leave the first group behind by 2m on the first word. After both H entries the second word is finished. The words have length 4m+2 each and adjacent distinct letters do not commute. [Replay for m from 1 to 15](logs/terminal.txt). A proof by universally bounded literal cuts therefore fails. An argument allowing more general replacements could still work.

## 3. The minimum repair

[Terminal.obl](Terminal.obl) varies the four discrepancy bits of one star in mask order. Reading whether any lane has a parity discrepancy leaves the nonempty answer free at zero, witnessed by masks 0 and 15. One further bit testing weight above two suffices jointly, and neither reading alone suffices. [Receipt](logs/terminal.json) · [reversals](logs/terminal.txt). This is an auxiliary 16-case test. The invariant supplies the weight bound on the stated class without adding a recorded bit.

## 4. The next irreducible reduction

One tempting shortcut erases C and D too. The [attempt](attempts/two-strong.cpp.txt) allowed arbitrary rearrangement within 56 and 78, retaining the other token's location up to these swaps at each reported A,B,G,H and the F parity there. The invariant fails in that relaxation.

For 12,14,15 and 36,37,38 compare EHDHDEFHE with EDHDHDEFHED. The placements agree, and the signs differ on 7,8, although the central pair is 1,3. At their matched H reports the F parities agree. [Actual lists](logs/two-outercase.txt) show the missing information, including different D entries on 37 and 38. This example cannot disprove six. The remaining issue is to control the discrepancy across long stretches with no simultaneous cut, or to convert a violation into two equal full lists and a nonzero terminal difference.
