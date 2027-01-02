def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **306. Why the whole past? Because every rule that looks back a bounded way fails.** Billy, Jan 1: "Push and keep going". Step 302 shows that an order of acts by the shapes of pasts makes every share even at every moment, and that two shorter looks do not. What is left open for that order is why. Here is half an answer: nothing shorter can do it.
  - *Setting.* The register in step. An order rule sorts the acts of a round into levels. Inside a level it says nothing, so any order may happen there. Asked for: all shares near even at every moment, whatever happens inside the levels.
  - *Forced: few kinds are not enough* (`few_kinds`). Say a round has n levels and there are K meanings. Let a round at least double the whole, as it does here. Then one level holds at least a part 1/n of the round, and in it one meaning a part 1/K. Let those acts come first. So if all shares stay within e of 1/K, then 1 - 1/K - e is at most 2 e (2 n K + 1). For a fixed n that bounds e from below, for ever. It holds for any rule, also for one that reads meanings or names. [Lean: `checks/LookBack.lean`]
  - *Forced: looking down a fixed number of steps is not enough* (`both_inside`, `steps_down`). Late in the register nearly all things are new, and nearly all acts have two new makers. So looking k steps down, nearly all pasts look alike: new, from two new, each from two new, and so on. Let the rule also tell finitely many kinds apart where its look ends. Then that one group falls into finitely many levels, and the first result applies. [the two steps in Lean; put together on paper]
  - *Seen.* For two linked pairs, looking 0, 1, 2, 3 steps down, the largest level in round 6 is 1.0000, 1.0000, 0.9979 and 0.8186 of all there is. Each look does well for some rounds and then fails. With the whole shape it is 0.0125, and it goes on falling. The same on both rosters of rank 6. [`checks/LookBackScan.py`]
  - *In small.* Two acts of round three whose makers all stand in round two make two different things. Their depths do not tell the two acts apart; one step further down their pasts do. [`.obl`: `checks/obl/74a_one_look_two_things.obl`, 13 judgments, each one flipped is refused]
  - *With step 302:* without names, an order rule keeps all shares even for sure only if it looks down without a bound, and looking all the way to the start is enough.
  - *What it is not.* It does not say that there is such an order, only how far it must look. A shorter rule is not refuted if something else mixes the acts inside its levels, chance for one (step 132). And it speaks of the register in which makers stay. On a fixed net of parts that wait the rounds are small, and no such rule is needed (step 278).
  - *Beside it.* To leave nothing out, acts must reach back without a bound (`Past.must_reach_back`, Dec 29). This is the like for the order of acts.
  - *Result.* An even share at every moment costs memory without a bound, or chance. [Mine: the argument. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-306\tIn the growing register in step, an order rule that sorts a round into n levels can not keep all shares within e of even in every order inside the levels if e is small against 1/(n K); nor can a rule that looks down a fixed number of steps and there tells finitely many kinds apart; so without chance the rule must look down without a bound\tchecks/LookBack.lean (a_swing, few_kinds, both_inside, steps_down); checks/LookBackScan.py; checks/obl/74a_one_look_two_things.obl\tLean, Mathlib, any number of meanings and levels; six rounds, looks of 0 to 4 steps, three starts; 13 .obl judgments, each flip refused\tthat a fixed look leaves nearly all acts in finitely many levels is put together on paper from both_inside and steps_down; a shorter rule is not refuted if chance mixes the acts inside its levels; the order rule itself stays supplied"
i=[i for i,x in enumerate(t) if x.startswith('step-302\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read(); s=r(s,"- **Open:** why that order.\n","- **Open:** why that order. (Step 306: nothing that looks back a bounded way can do it.)\n").rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## How far back an order rule must look (Jan 1, Pusey session, step 306)

For problem 3, after step 302.
- **Few kinds are not enough.** A rule that sorts each round into n levels leaves some share off even by a fixed amount, in some order inside its levels, in every late round (`checks/LookBack.lean`: `few_kinds`). It holds for rules with names as well.
- **A look of fixed length is not enough.** Late in the register nearly all pasts look alike for any fixed number of steps down (`both_inside`, `steps_down`). Looking 3 steps down, one level is 0.82 of all there is in round 6; with the whole shape 0.0125 (`checks/LookBackScan.py`).
- **So:** an even share at every moment, in the growing register in step, costs a look back without a bound, or chance. Step 302 shows that the whole shape is enough.
- **Supplied still:** that there is such an order.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `73a_shape_without_names.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `74a_one_look_two_things.obl` | Step 306 (added Jan 1): two acts of round three whose makers all stand in round two. They make two different things. The depths of the makers do not tell the acts apart; a look one step further down does. 13 judgments; each one flipped is refused. |\n"+s[j:])
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'ActIsFact EvenOnTheWay ','ActIsFact EvenOnTheWay LookBack '); s=r(s,'PastShapeScan StartOrderScan','PastShapeScan StartOrderScan LookBackScan'); open(p,'w',encoding='utf8').write(s)
