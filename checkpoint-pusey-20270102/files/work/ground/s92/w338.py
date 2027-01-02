def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"Links of different depths are not covered by `each_way_once`, for a turn of a less deep link changes which deeper links there are.","Links of different depths are not covered by `each_way_once`, for a turn of a less deep link changes which deeper links there are. (Step 338 goes further on both: no depth is needed, and links of different depths are covered if none stands inside another.)")
new='''- **338. "Each way once" does not even need depth. It holds for every measure on things that does not ask who came first. So the geometry needs less than the even shares do.** Billy, Jan 1: "Push and keep going". Step 334 got each way once from the count by depth. Its proof uses depth in one place only: a turned thing has the same depth. So ask what is really needed.
  - *Forced: for every weight that is the same after a turn* (`each_way`). Give each thing any weight. Let it be the same for a thing and for the thing with one link turned, [d, c] for [c, d]. Take any links, none of them inside another. Then all ways to give the signs have the same weight. The links can have different depths. That was open in step 334. [Lean: `checks/Alike.lean`; `.obl`: `checks/obl/s338_makers_alike.obl`, a link of depth 1 and one of depth 2, 16 judgments, each one flipped is refused]
  - *Forced: which counts are so* (`same_count`). Depth, size, and every count that is read off the two makers and treats them alike. Meaning stays too (step 330). So each thing of one depth once, or each thing of one size once, or any mixture of these: all give each way once. [Lean]
  - *Seen in full.* For two linked pairs all things of depth 3, of size 4 and 5, and with 4 and 5 acts were taken. There are 34,734 sets of one to three links, none inside another, that some of them hold with one twin each. Not one has a way that comes up more often than another. [`checks/AlikeScan.py`]
  - *Where it fails: a count that asks who came first.* Let the first maker count once and the second twice. Then 92 of 100 such sets are uneven at count 7, and 400 of 414 at count 9. [same program]
  - *And where: links inside one another* (`tied`). If [c, d] is a maker in the other link, then who holds that one holds [c, d]. So their signs are not free of each other. All 293,012 sets of that kind are uneven. A ring still comes out as often plus as minus, for its deepest link is inside none of the others (step 330). But two rings where a link of one stands inside a link of the other can be tied. Run 82 takes the links as free. How often that happens in a deep past is not counted. [Lean for the tie; same program]
  - *Who came first is just what the sign says.* [c, d] and [d, c] have the same makers and the same meaning. They differ in the order, and that is their sign. So a measure that asks who came first has the bend put in by hand. One that does not, gives each way once. [my reading]
  - *So what does that say to problem 3?* The two halves are of different kinds. Even shares in a past need a class of things, and the classes disagree (steps 318 and 322). Each way once needs no class, only that the order of two makers is not asked. So this line of run 81 is not a choice among measures. It says that no bend was put in.
  - *What is left there:* that a gap is a count of rings, and the identities of lengths. How rings of four and of six weigh was open in step 334. Ellis's run 84 answers it: if no act counts twice, a link has as many rings as there are copies of each act, for rings of any length. Then it is 0.97 rings of six for one of four. [Read: `closure/reader/README.md`]
  - *Result.* The mean of the ways stands for every measure that does not ask the order. [Mine: the question, the proof, the count. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-338\tFor every weight on things that is the same after a link [c, d] is turned to [d, c], all ways to give the signs of any links, of any depths and none inside another, have the same weight; depth, size and every count that treats the two makers alike are so; a count that asks who came first is not, and links inside one another are tied\tchecks/Alike.lean (apart, each_way, same_count, tied); checks/AlikeScan.py; checks/obl/s338_makers_alike.obl\tLean, Mathlib, any start; two linked pairs, all things of depth 3, sizes 4 and 5, 4 and 5 acts, and two counts that ask the order, all sets of one to three links; 16 .obl judgments, each flip refused\tthat the number of acts stays after a turn is seen and not proved in general; how often links of two rings stand inside one another in a deep past is not counted; that a measure should not ask the order is a reading"
i=[i for i,x in enumerate(t) if x.startswith('step-334\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Each way once needs no class of things (Jan 1, Pusey session, step 338)

For the audit's question if "each way once" is a measure of its own, and for both limits of step 334.
- **Every measure that does not ask which maker came first gives each way once** (`checks/Alike.lean`: `each_way`). Depth, size and every count that treats the makers alike are so (`same_count`). Depth is not needed.
- **Links of different depths are covered,** if none stands inside another.
- **It fails for a count that asks the order** (92 of 100 sets uneven), and for links inside one another (`tied`; `checks/AlikeScan.py`).
- **So it is no choice among measures.** The order of the two makers is what the sign says. A measure that asks it has the bend put in.
- **Open, for Ellis:** two rings where a link of one stands inside a link of the other can be tied. Run 82's `two_rings` takes the links as free.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s334_each_way.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `s338_makers_alike.obl` | Step 338 (added Jan 1): as the one before, but the two links have depth 1 and 2, none inside the other. Four things, each with both, one or none turned. 16 judgments; each one flipped is refused. |\n"+s[j:])
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'TwinShare Bend EachWay ','TwinShare Bend EachWay Alike '); s=r(s,'BendScan EachWayScan','BendScan EachWayScan AlikeScan'); open(p,'w',encoding='utf8').write(s)
