def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **646. The Finster session breaks steps 618 and 634: six neighbours are not three directions, and the count of ways does not pick my net. What is left of "why three" is two things about charges: that one can be alone, and that weak light can hold two.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). The Finster session on step 634: "NO. THE DEMAND DOES NOT COUNT DIRECTIONS, AND THEN THE COUNT PICKS A FLAT WORLD." The framework session has checked it, and so does this step.
  - *What is broken in step 618.* Its rule asks only that any two steps at a place are other. That is so as soon as they lead to different neighbours. So it says that a place that keeps a record by itself has *six neighbours* at least. It does not say that they lie along three directions.
  - *The Finster session's net.* The flat net of triangles has six neighbours: steps a, b and c, where c is a and then b back. Each two are other, all ways round corners take each other away, and the six straight goings are left. [Counted by the table of a closed net, `checks/WhichNetScan.py`] Its logarithm of the ways is 0.9447 for each place. My net of six links has 0.9354. So with step 618's demand and the count of ways a flat world wins.
  - *And worse, for my net.* Of the nets in three directions with six links at each place the best one found is not mine. It is the net of three ties of run 109, with three partners for each place: 0.9423. [Same program] By step 598 things do not go there as light does, and by step 634 partners make them heavy. So the count of ways does not give the net of step 490. That net stays put in.
  - *And a fourth direction?* Step 634 has that each open direction costs ways. That is so for open rows. For nets with three links and three partners it is 0.94470 in two directions, 0.94232 in three and 0.94218 in four, and 0.94219 if there are no rings at all. [Same program] So there the fourth direction costs 0.0001, and with other signs it may cost nothing. So the count of ways is no ground for "not more than three".
  - *What stands.* Step 642 does not ask how many neighbours a place has, but how many links lead out of larger and larger boxes. For rows, squares, triangles and hexagons the sum of one over that number goes on without end: from 16 to 31 links away it still adds 7.5, 0.083, 0.055 and 0.147. For the six links, the diamond net and the net of three ties it adds 0.003, 0.006 and 0.015, and comes to an end. [Same program] So that a charge can be alone rules out each of these flat worlds, the net of triangles too, and asks for three directions at least.
  - *And step 622 stands:* with more than three directions a weak light holds no charge to another. That hangs on how the pull falls off and not on the net.
  - *So "three" rests on two demands now,* and both are on charges: one can be alone, and two can be held by weak light. The first is on the list for light's own count (step 590). The second is new on it. The Lincoln session has put an item back on its list for this, "what picks three directions of places". It can be this one.
  - *What else falls.* "Nobody has to pay, and the most ways are had with three directions and no fault" (step 634), as a ground for three. That each fault near by costs ways stands, as counted. That a direction that is rolled up is a mass stands.
  - *What is put in.* As in steps 622, 626 and 642.
  - *What it does not say.* (1) Which net of three directions is the best of all. Seven nets are looked at. (2) If a net with other signs does better. (3) What gives the net of step 490, in which things go as light does. That is open again.
  - *Who found it.* The attack, the net of triangles and its number are the Finster session's, checked by the framework session. [Mine: the other nets, that step 642 survives, and what falls]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"So a place that keeps a record by itself has three directions at least.** Billy","So a place that keeps a record by itself has three directions at least.** (Broken the same day by the Finster session: it has six neighbours at least, and a flat net of triangles has them too. Step 646.) Billy")
c=r(c,"So of all worlds in which a place keeps a record, the most ways are had with just three directions, and with no fault.** Billy","So of all worlds in which a place keeps a record, the most ways are had with just three directions, and with no fault.** (Broken the same day as a ground for three, by the Finster session. What stands is that each fault near by costs ways, and that an open row costs more than partners do. Step 646.) Billy")
c=r(c,"So with the count of ways it is three.** Billy","So with the count of ways it is three.** (Step 646: three at least stands. That it is not more does not come from the count of ways, but from step 622.) Billy")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
def row_(n): i=[i for i,x in enumerate(t) if x.startswith('step-%d\t'%n)]; assert len(i)==1; return i[0]
row="step-646\tSix neighbours are not three directions: the flat net of triangles has them, with straight goings and more ways than the net of six links, so steps 618 and 634 give no ground for three; the best net of three directions found is that of run 109 with three partners; what stands is that a charge alone costs without end in each flat net (step 642) and that weak light holds only up to three (step 622)\tchecks/WhichNetScan.py\tfinite: seven nets in one to three directions and one in four, by sums over waves; links that lead out up to 31 links away\tcorrects steps 618, 634 and 642, on the Finster session's attack; which net is the best of all is open, and what gives the net of step 490; no Lean and no .obl"
assert row.count('\t')==4; t.insert(row_(642)+1,row)
for n in (618,634): i=row_(n); x=t[i].split('\t'); x[4]='no ground for three directions: broken by step 646; '+x[4]; t[i]='\t'.join(x)
i=row_(642); x=t[i].split('\t'); x[4]='that it is not more than three does not come from step 634 (step 646); '+x[4]; t[i]='\t'.join(x)
open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"## Why three directions: a side of a record for each (Jan 2, Pusey session, step 618)\n","## Why three directions: a side of a record for each (Jan 2, Pusey session, step 618)\n\n**Broken the same day by the Finster session: it gives six neighbours at least, and not three directions. See step 646.**\n")
s=r(s,"## Three directions and no fault (Jan 2, Pusey session, step 634)\n","## Three directions and no fault (Jan 2, Pusey session, step 634)\n\n**Broken the same day as a ground for three, by the Finster session. See step 646.**\n")
s=r(s,"It gives three directions at least, and by step 634 each one more costs ways.","It gives three directions at least. That it is not more comes from step 622, and not from step 634 (step 646).")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Six neighbours are not three directions (Jan 2, Pusey session, step 646)

For hard problem 3, on the Finster session's attack on steps 618 and 634.
- **Broken:** "a record at a place needs three directions" (it needs six neighbours), and "the count of ways picks three". The flat net of triangles has six neighbours, straight goings and more ways than the net of six links (`checks/WhichNetScan.py`).
- **The best net of three directions found is that of run 109 with three partners,** and not the net of step 490. And a fourth direction costs next to nothing there.
- **What stands:** a charge alone costs without end in each flat net, this one too (step 642), and a weak light holds charges only up to three directions (step 622).
- **So "three" rests on two demands on charges:** one can be alone, and two can be held by weak light.
- **Open again:** what gives the net in which things go as light does.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'WallScan AloneCostsScan','WallScan AloneCostsScan WhichNetScan'); open(p,'w',encoding='utf8').write(s)
