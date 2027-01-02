def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **330. How large the bend at one link is. In the past of one thing it is about the root of the number of rings round that link. Over all things of one depth it is exactly 0.** Billy, Jan 1: "Push and keep going". Step 326 left open how many rings go round one link. Ellis's run 82 has it among its open points too: "How many rings there are".
  - *What is counted.* By run 82 the bend at a link is the sum of the signs of the rings round it. Take four different things, each other to both ends of the link, and each joined to the next. A link of the ring that is held with both twins counts nothing. One held with one twin alone counts plus or minus.
  - *Forced: no side is preferred* (`turn_turn`, `same_depth`, `same_mean`, `link_stays`, `even_out`). In any thing put [d, c] for [c, d] wherever it stands. That is again a thing, of the same depth and meaning, and doing it twice changes nothing. The sign of that link turns, and all other links between things no deeper stay as they were. So over all things of one depth every ring is as often plus as minus. The mean of the bend at every link is exactly 0. Nothing is approximated here. [Lean: `checks/Bend.lean`; `.obl`: `checks/obl/81a_turn_one_link.obl`, 20 judgments, each one flipped is refused]
  - *But one thing has a bend.* By run 82 (`two_rings`) different rings have nothing to do with each other. So with N rings round a link the sum of their signs is about the root of N. By lot, for two linked pairs and the links between the first 80 made things: at depth 13 there are 23.2 rings round a link and the bend is 4.84; worked out 23.3 and 4.82. At depth 14 it is 70.0 and 8.98; worked out 71.3 and 8.45. [`checks/BendScan.py`, part 1, 60 things and 60 links]
  - *So the number of rings is not free.* It follows from the depth. If u is the part of the things of one depth that is held, a link has one twin alone with 2 u (1 - u). For two linked pairs there are about 860 rings round a link at depth 20, 10 to the 8 at depth 25, 5 at depth 30, 10 to the 21 at depth 50. [same program, part 2]
  - *And it does not die out.* When all links of one depth are held with both twins, their rings cancel. By then the links one deeper have begun to close rings. So the bend passes on from depth to depth. For all five starts there is at least one ring round a link on average, and mostly very many more, at every depth from 22 to 200. At smaller depths it can fall below one. [same program]
  - *So what does that say to problem 3?* One class of things, the past of one thing by depth, now has: shares that go to even, one twin of most things, rings round each link, and a bend at each link of known typical size. In parts of the number of rings it is one over the root of N, which is small. That is the weak news run 81 asks for.
  - *What it does not say.* Which way a link bends in a given thing is a fact of that thing, and nothing here says it follows a law of lengths. "Next to" is taken as "other", as in Ellis's runs. The rings here are not those of the cut net, where places have a position. That a gap is such a count stays supplied. So does it that an experience goes by depth.
  - *Result.* The number of pieces in a bend is given by the depth, and no longer supplied. [Mine: the turn of one link, the number. Ellis: the bend as signs of rings. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-330\tTo turn one link [c, d] to [d, c] wherever it stands permutes the things of each depth and meaning, so over the things of one depth every ring of joined things is as often plus as minus and the mean bend at every link is exactly 0; in the past of one thing the bend at a link is about the root of the number of rings round it, and that number follows from the depth and does not die out\tchecks/Bend.lean (turn_turn, same_depth, same_mean, link_stays, even_out); checks/BendScan.py; checks/obl/81a_turn_one_link.obl\tLean, Mathlib, any start; two linked pairs by lot at ten depths to 18, 60 links; the law at every depth from 8 to 200 on five starts; 20 .obl judgments, each flip refused\tthat the typical bend is the root of the number uses run 82's two_rings and that links are held independently, seen by lot; both makers are taken from the round before; next to is taken as other; the rings are not those of the cut net; that a gap is such a count is supplied"
i=[i for i,x in enumerate(t) if x.startswith('step-326\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## The bend at one link (Jan 1, Pusey session, step 330)

For Ellis's open point "how many rings there are", and the framework session's question on measure and geometry.
- **Exact:** over all things of one depth every ring is as often plus as minus (`checks/Bend.lean`: `even_out`). No approximation: to turn one link permutes the things of each depth and meaning.
- **In one thing there is a bend:** about the root of the number N of rings round the link. By lot at depth 14: 70.0 rings, bend 8.98; worked out 71.3 and 8.45 (`checks/BendScan.py`).
- **N follows from the depth.** It rises and falls, and passes on to deeper links before it is gone: at least one on average at every depth from 22 to 200, on five starts.
- **Open, for Ellis:** rings of the cut net, with places that have a position; whether such bends obey a law of lengths.
- **Renamed:** the `.obl` of step 322 is now `82a_one_pair_with_shadow` (it was 79a, which step 248 has too).
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `79a_one_pair_with_shadow.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `81a_turn_one_link.obl` | Step 330 (added Jan 1): signed words of two linked pairs. In ten things one link [c, d] is turned to [d, c]. The sign of the thing turns if the link stands in it once, and stays if twice. 20 judgments; each one flipped is refused. |\n"+s[j:])
# step 248 took 79a too, so the file of step 322 gets a free number; only lines of steps of this session are changed
import os
for x in ('checks/obl/79a_one_pair_with_shadow.obl','checks/obl/receipts/79a_one_pair_with_shadow.json'): os.remove(x)
for p,own in (('CHAIN.md',None),('STATUS.tsv','step-322'),('checks/obl/README.md','| `79a_one_pair_with_shadow.obl` | Step 322')):
    L=open(p,encoding='utf8').read().split('\n'); i=[i for i,x in enumerate(L) if '79a_one_pair_with_shadow' in x]; assert len(i)==1 and (own is None or L[i[0]].startswith(own)),(p,i)
    if own is None: assert '`one_pair`, `no_shadow`' in L[i[0]]
    L[i[0]]=L[i[0]].replace('79a_one_pair_with_shadow','82a_one_pair_with_shadow'); open(p,'w',encoding='utf8').write('\n'.join(L))
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Behind Counts TwinShare ','Behind Counts TwinShare Bend '); s=r(s,'CountsScan TwinScan','CountsScan TwinScan BendScan'); open(p,'w',encoding='utf8').write(s)
