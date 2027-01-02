def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **542. A mass needs no second sheet. It is enough that each point is a little nearer to one of its next points than to the other. Then a net with one point at each spot has just two alike with a mass: one force, and two charges. And points that pair off have more ways than points that do not.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 502 makes a mass with a second sheet, and by step 538 that gives four alike and not two.
  - *Admissible.* The net of step 490 with the signs that win. What a link counts is one over its length (step 518). Now let the links in one direction count 1 + m and 1 - m by turns: shorter, longer, shorter. And let that change from line to line like a chess board. So each point has one next point there that is nearer, and the points pair off.
  - *Forced: what that adds is other to all steps* (`pair_other`, `pair_twice`). [Lean, a net without end in any number of directions]
  - *So it is a mass* (`mass`, `at_rest`). Squares add: what is the same at every place is turned as by a mass of 2 m. [Lean] Each wave has E^2 = p^2 + 4 m^2 cos^2 k, with k the one of that direction. [Every wave on two closed nets, for two m, `checks/PairOffScan.py`]
  - *Forced, counted: just two alike.* The net still comes again after eight points, and a thing with a mass needs four. So there are two alike with a mass. Changes of names that pass steps and mass have four numbers, and just one of them is a turn: one angle, one force. With the second sheet it is sixteen points, four alike and six angles. [Same program] So by step 534 a thing with a mass on this net has one force and two charges, as an electron and its opposite have. What was open in step 538 is closed.
  - *There are six such masses,* and no more, that take each point of a cell to one other: along each of the three directions, and on the slant of each of the three kinds of squares. The seventh way, from a place to the far corner of its cube, can not be made of links. [All ways tried, same program] Those along the three directions are each two other, so their squares add as well: a mass is a way in three directions of its own, and only its size counts at rest.
  - *And it may come by itself.* If what links count were open, as ring signs are in step 478, which choice has the most ways? Compare nets with the same sum of what links count, or with the same sum of its squares. In both the net that pairs off has more ways than the even one, and the more so the stronger it pairs. With the squares kept the logarithm goes up by 0.10, 0.76, 1.97 and 2.55 for m = 0.1, 0.3, 0.6 and 1, on 216 points. [Same program] So points would rather go in twos.
  - *That is too much of a good thing.* Nothing stops it at a small m. At m = 1 the net has come apart into pairs along that direction. The Ellis session has the same from another side: facts with joined meetings let the world fall apart into twos (run 102). What holds the numbers, so that a small mass is left, is open.
  - *What this says.* A mass is an unevenness in the smallest lengths. And a cell of two points is two points that are nearer to each other than to the rest. [Mine, a reading]
  - *What is put in.* What step 490 puts in, and that links count by turns more and less.
  - *What it does not say.* (1) How large m is, and why it is small. (2) The direction in which the points pair off is singled out. At rest that can not be seen, for only the size of the mass counts there. A thing that moves along it is slower, by about half of m^2 as a part. (3) For waves that are not long the two alike are not free from each other (step 538). (4) That what links count is open at all.
  - *Known.* That a row of points pairs off by itself and gets a gap is R. Peierls's (1955). Masses of this kind on such nets are known. From memory. [Mine: that this leaves just two alike, so one force and two charges, and that the count of ways asks for it]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"That a heavy thing has just two alike does not come out here.","That a heavy thing has just two alike does not come out here. (Step 542: it does, if the mass is made without a second sheet.)")
c=r(c,"So for light with charges that stay, what is on a place is no fact. In step 510 it was just so: the angle of a place is a name.","So for light with charges that stay, what is on a place is no fact. In step 510 it was just so: the angle of a place is a name. The Lincoln session has the ground for it in the core: a thing is silent to itself, and an act reads its own two only (P2). So what one place holds by itself is never changed by an act. It is given by the start, or it is a name.")
c=r(c,"(Step 506: a place with a thing and its record has it already. How large is open.)","(Step 506: a place with a thing and its record has it already. Step 542: no second sheet is needed. How large is open.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-542\tIf the links in one direction count more and less by turns, so that points pair off, the net of step 490 has a mass without a second sheet, and holds just two alike with it: one force and two charges; and a net that pairs off has more ways than an even one\tchecks/PairOff.lean (pair_other, pair_twice, mass, at_rest); checks/PairOffScan.py\tLean, Mathlib, a net without end in any number of directions; every wave on two closed nets; all ways to take each point of a cell to one other; the number of ways on 216 points\tthat links count by turns is put in; how large the mass is and what keeps it small; left open the points would pair off wholly; one direction is singled out, seen by moving things in the second order of the mass; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-538\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open:** with a mass on a second sheet there are four alike and not two; and names of the two","- **With a mass on a second sheet there are four alike; without one just two (step 542).** **Open:** names of the two")
open('SHARED.md','w',encoding='utf8').write(s+'''

## A mass is points that pair off (Jan 2, Pusey session, step 542)

For hard problem 3, and for all who have bodies, twins or cells.
- **A mass needs no second sheet.** Let each point be a little nearer to one of its next points than to the other (`checks/PairOff.lean`, `pair_other`, `mass`).
- **Then the net holds just two alike with a mass: one force and two charges** (`checks/PairOffScan.py`). With a second sheet it is four.
- **Points that pair off have more ways than points that do not.** So if what links count were open, a mass would come by itself, and too much of it: the net would come apart into twos, as in the Ellis session's run 102.
- **Open:** what keeps the mass small.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'WhichIsWhich WhyTwo ','WhichIsWhich WhyTwo PairOff '); s=r(s,'WhichIsWhichScan WhyTwoScan','WhichIsWhichScan WhyTwoScan PairOffScan'); open(p,'w',encoding='utf8').write(s)
