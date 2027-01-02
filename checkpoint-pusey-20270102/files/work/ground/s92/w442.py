def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **442. Words alone stop at two, and nature does not. Ports go past two, by counts. So nature keeps counts, and does not only take them by twos.** Step 438 gives the odds 0, 1/2 and 1 and no others. The Ellis session calls that the real gap now.
  - *The question.* Two share a start, as in step 438. One asks a or a', the other asks b or b'. For each pair of askings take how often they agree less how often they do not. Add three of these, and take away the fourth: S. [Known: Clauser, Horne, Shimony and Holt]
  - *Forced: words stop at two* (`words_stop_at_two`). Let the facts be any set of signed words that is closed under products and never holds a word with both signs. A reading is 1 on a fact, -1 on its opposite, and 0 on a name (steps 64 and 438). Then S is at most 2, whatever is held and in every start. The reason is short: to pass 2, three of the four have to be facts on the good side, and the product of these three makes the fourth a fact on the good side too. That one is taken away. [Lean, every group of signed words: `checks/Between.lean`; `checks/BetweenScan.py`: two pairs, 43 sets of facts, largest S 2]
  - *Nature passes two.* Measured: S = 2.42 ± 0.20, two electrons 1.3 km apart ([Hensen and others, Nature 526, 682, 2015](https://doi.org/10.1038/nature15759)). So a world in which only words are asked is not ours. That holds for every start, so no other start repairs it.
  - *The repair is in the register: ports.* A port is a direction (u, v) with whole numbers, and [q, w]² counts how much w is other to q (step 78). With the count for the opposite port it makes the whole (`whole`). For the same port it is 0 (`same_port`), so two who ask the same port agree. Take the ports (1, 0) and (1, 1) on one side, (3, 1) and (3, -1) on the other. Then 9 of 10, 9 of 10, 8 of 10 and 2 of 10 agree, and S = 14/5. [Lean: `over_two`]
  - *And it stops where nature stops.* For all ports S² is at most 8. [Lean: `never_over_eight`; known: Tsirelson] With whole numbers up to 2, S is 2.8 already, and up to 12 it is 478/169, which is 2.8284. [`checks/BetweenScan.py`]
  - *Second road.* For all 48 ports with numbers up to 6 on each side, 2,304 pairs, the counts are those of the trace rule on the shared start, and there is no difference in any. [`checks/BetweenScan.py`]
  - *What decides it.* Step 82: "the difference between the words and all ports is whether counts are kept or only taken by twos." By twos (3, 1) and (3, -1) are both (1, 1), a word, and S can not pass 2. So that choice is no longer free. Who takes counts by twos only has a world that was measured not to be ours. And the first port outside the words is enough: step 82's line sends (1, 0) to (1, 2), and with numbers up to 2 S is 2.8.
  - *What is put in.* That a port can be asked, with two answers, the port and its opposite. That two who share a start and ask the same port agree; step 438 proves that for words and not for ports. That shares are the counts of step 78. And the ports beyond the words, which `.obl` keeps in an import (step 82).
  - *What it does not say.* How an asking at a port is done by acts. Step 438 has that for words: two acts. Step 446 has it for ports, and puts one thing in the place of the first three here. The second letter i (step 27) is not used here. [The counts: step 78. The words and the ports: step 82. Known: the bound of two for words with fixed signs, and 8. Mine: that words of any start stop at two by the product of three facts, the four small ports, and that step 82's choice is settled by what was measured]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"Step 78 has counts for these, for one pair. That is the next question.","Step 78 has counts for these, for one pair. Step 442 goes on there.")
i=c.index("So the difference between the words and all ports is whether counts are kept or only taken by twos."); j=i+len("So the difference between the words and all ports is whether counts are kept or only taken by twos.")
c=c[:j]+" (Jan 2, step 442: what was measured on two who share a start needs the counts.)"+c[j:]
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-442\tFor two who share a start, readings of words alone give at most 2 for three agreements less the fourth, in every start; by the counts of step 78 four small ports give 14/5, and no ports pass the root of 8; nature was measured above 2, so counts are kept and not only taken by twos\tchecks/Between.lean (words_stop_at_two, mix_stops_at_two, whole, same_port, over_two, never_over_eight); checks/BetweenScan.py\tLean, Mathlib, every group of signed words, and all ports for the bound of 8; 43 sets of facts on two pairs; 2,304 pairs of ports next to the trace rule\tthat a port can be asked with two answers, that two who share a start and ask the same port agree, and that shares are the counts of step 78; how an asking at a port is done by acts is step 446; the measured value is from Hensen and others, 2015"
i=[i for i,x in enumerate(t) if x.startswith('step-438\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Words stop at two, ports do not (Jan 2, Pusey session, step 442)

For the odds between 0, 1/2 and 1, which the Ellis session calls the real gap.
- **Words alone give S at most 2, in every start** (`checks/Between.lean`, `words_stop_at_two`). Nature was measured at 2.42 ± 0.20. So no start repairs it.
- **Ports repair it, by the counts of step 78:** (1, 0) and (1, 1) against (3, 1) and (3, -1) give 14/5. No ports pass the root of 8.
- **So step 82's choice is settled by what was measured:** counts are kept, and not only taken by twos.
- **Put in:** that a port can be asked, and that two who ask the same port agree. Step 446 has both from one act with counts.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'TakeIn Asking ','TakeIn Asking Between '); s=r(s,'AskingStarts AskingSides','AskingStarts AskingSides BetweenScan'); open(p,'w',encoding='utf8').write(s)
