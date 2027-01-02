def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **290. When is an act a fact? When the actor is other to a third thing that is there. The two that act can not tell by themselves.** Billy, Jan 1, as the framework session passes it on: "keep going, all sessions on the three hard problems". Problem 1 asks why a next act happens. Step 286 found that most signs are names. Can a whole act be only a name?
  - *Setting.* A bank of held signed things. A hit of a on b: if they are other, b becomes b times a, in its own place. All things made by hits from the residents have charge 1, as the residents have. [Hand: 1 + 1 + 1 = 1]
  - *Forced: yes, it can* (`only_a_name`). Let a be other to nothing that is held but b. Then the bank after the hit is the bank before it with all names changed at once: take each thing that is other to a, times a. That change keeps all products (`turn_mul`). So no program tells the two banks apart, by comparing, by "same or opposite", or by multiplying held things, now or after any more hits (`same_to_all`). [Lean: `checks/ActIsFact.lean`]
  - *Forced: with a third, one comparison tells* (`a_fact`). Let a be other to a third thing c as well. Then b and c compare the other way from before, always. So a hit can be told from inside just when there is such a third (`fact_iff`).
  - *The two alone never can* (`two_alone`). What b is to a does not change by the hit. Where only two things are held, no hit is ever a fact.
  - *Counted.* All banks of two to five things on two pairs, all 45,360 hits: with a third 40,320, none of them a change of names; without 5,040, all of them. [`checks/ActScan.py`]
  - *In Origin's rosters.* In the six residents of rank 6, 3 of the 10 hits of one resident on another are only names: p4 on p3, p5 on p2, p6 on p1. In the other roster of rank 6, and in both of rank 8, none is. A target held beside any of the four rosters always shows its hit, in one comparison at least; in the two of rank 8 in exactly 3, and exactly 5. In the nine-role gate each of the eight hits changes 5 to 7 comparisons. [`.obl`: `checks/obl/71a_a_third_is_needed.obl`, 33 judgments, each one flipped is refused]
  - *What it says of problem 1.* It does not make a next act happen. It says what "it happened" can mean for those inside: a third compares otherwise than before. Where there is no such third, "did it happen?" has no answer inside, so nothing inside can ask for it or miss it.
  - *Limits.* This is a bank that writes over its target. Where the makers stay and a thing is added, as in the register, the added thing is there to be counted. And "otherwise than before" needs that the earlier answer is kept somewhere; that place is supplied.
  - *Known.* That a change of all names together is no change is what gauge freedom means. The map is a transvection with its sign, and is not new.
  - *Result.* An act is between two, and a fact only for a third. [Mine: the argument. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('- **298. '); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-290\tIn a bank that writes over its target, a hit by a charged thing can be told from inside just when the actor is other to a third thing that is held; if not, the bank after the hit is the bank before it with all names changed together, and no program tells them apart; two things alone never make a fact\tchecks/ActIsFact.lean (turn_mul, same_to_all, only_a_name, a_fact, fact_iff, two_alone, there_is_one); checks/ActScan.py; checks/obl/71a_a_third_is_needed.obl\tLean, Mathlib, any number of things, signs included; all 45,360 hits in banks of two to five things on two pairs; Origin's four rosters; 33 .obl judgments, each flip refused\tit makes no next act happen; where makers stay and a thing is added, the added thing can be counted; a place that keeps the earlier answer is supplied"
i=[i for i,x in enumerate(t) if x.startswith('step-286\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## When an act is a fact (Jan 1, Pusey session, step 290)

For problem 1. It does not force a next act. It says which acts can count as having happened, for those inside a bank that writes over its target.
- **A hit is a fact just when the actor is other to a third thing that is held** (`checks/ActIsFact.lean`: `fact_iff`). Then the target and the third compare the other way from before.
- **Without a third it is only a change of names,** and no program tells, now or later (`only_a_name`). Two things alone never make a fact (`two_alone`).
- **In Origin's rosters:** 3 of the 10 hits among the six residents of rank 6 are only names. A target held beside any of the four rosters always shows its hit.
- **Supplied:** a place that keeps the earlier answer. Where makers stay and a thing is added, the added thing can be counted, and this does not apply.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `70a_cycle_sign.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `71a_a_third_is_needed.obl` | Step 290 (added Jan 1): Origin's six residents of rank 6, all ten hits of one on another. The target compares with the actor as before. It compares otherwise with something else just when the actor is other to a third; three of the ten have no third, and show as soon as one is held. 33 judgments; each one flipped is refused. |\n"+s[j:])
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'OneBit Evenly ','OneBit Evenly ActIsFact '); s=r(s,'EvenlyScan BondWaysScan','EvenlyScan BondWaysScan ActScan'); open(p,'w',encoding='utf8').write(s)
