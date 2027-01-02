def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **670. That nothing is lost in all need not be put in, and light needs no law that it has no mass. The first follows from one table and its round, the second from free names.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Item 4 on the list of step 662 is: "On each link there are a number and an angle, and nothing is lost in all." This step takes it apart.
  - *Admissible.* One table A for all there is, things and light together, with a minus across, as in step 562. The round of all its ways, R (1 - A) = 1 + A (step 490). And names that are free at each place. The Lincoln session has that they are forced: a thing is silent to itself, and a link reads only its two ends (step 582).
  - *Forced: round and table can be done in either order, and the round keeps sizes* (`same_table`, `size_kept`). [Lean, any table with a minus across]
  - *Forced: so what there is in all is kept* (`all_kept`). Each sum that goes past the table is the same after the round as before it. One such sum is that with -A A, which is E^2 for each wave. [Lean] So "nothing is lost in all" is no law beside the round. It says that there is one table for all. In step 550 things and light had a round each, and that the sum stays had to be asked for there. With one table, as in step 562, it does not. (It was counted there, for 50 rounds.)
  - *The angle:* what a link carries is the name of the one end as seen from the other. That comes with free names, and nobody has to put it there. Round a ring the new names fall out, but for the one where one starts (`ring`). [Lean, any kind of names] So what is a fact is only what goes round, as in step 510.
  - *The number:* how often, forth less back, a charge went over the link (steps 562 and 602). It is the mark of the steps. That a step moves the number by one and that it turns a charge by the angle are one act, seen in two ways. [Mine, a reading; known for such tables]
  - *Forced (the Lincoln session): light on the links has no mass* (`no_cost`). A mass of light would be a cost of one link by itself. New names at one end change what the link carries into anything. So a cost that does not change with names is the same for all, and that is none. [Lean, any kind of names] So that light goes at the greatest speed is not put in either.
  - *So item 4 is off the list.* What is left of it is that charges step and leave marks at all, and that lumps go round squares. By step 586 things that go round squares do that already. This belongs to the question which kinds of acts there are, which the Lincoln session has as one item of the start.
  - *What is on the list now?* 1, 2, 3, 6, 7, 8, 9 and 10. And by the Lincoln session's count three more that my list had left out or spread over others: which kinds of acts there are, room for what is told for good (A1), and the rate at which things are told (its rounds on runs 103 and 104).
  - *What is put in.* One table for things and light. That its round is the sum of all its ways (item 1).
  - *What it does not say.* (1) Why there is one table and not two. By the core there is one "other" for all. [Mine, a reading] (2) The same for the pull of steps 518 and 522. There what links count changes, and that is not in this table.
  - *Known.* That what goes past the table is kept, and that free names forbid a mass of light, are known from quantum mechanics and from the theory of light. From memory. [The second is the Lincoln session's for the register. Mine: that item 4 falls by them]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"    | 4 | On each link there are a number and an angle, and nothing is lost in all | 526, 550, 562 | no light and no force |","    | 4 | On each link there are a number and an angle, and nothing is lost in all (step 670: it follows from one table and from free names, and is off the list) | 526, 550, 562 | no light and no force |")
c=r(c,"It does not have 8 and 9. [Mine; that session may say otherwise]","It does not have 8 and 9. [Mine. That session has looked at it the same day: \"your places are right where we overlap. You have three I lack, and I have two you lack.\" It takes 4, 8 and 9 into its own.]")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-670\tThat nothing is lost in all follows from one table for things and light and the round of its ways, since the round keeps each sum that goes past the table; a link carries the name of one end as seen from the other, and what does not change with names gives each link the same cost, so light on the links has no mass; so item 4 of step 662 is off the list\tchecks/NothingLost.lean (same_table, size_kept, past, all_kept, no_cost, way, ring)\tLean, Mathlib, any table with a minus across, any group of names, rings of any length\tthat there is one table for things and light is put in; the pull of steps 518 and 522 is not in it; that number and angle are two sides of one act is a reading; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-666\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"4. A number and an angle on each link, and nothing lost in all.\n","4. A number and an angle on each link, and nothing lost in all. (Off the list by step 670: it follows from one table and from free names.)\n")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Nothing is lost, and light has no mass (Jan 2, Pusey session, step 670)

For hard problems 2 and 3, and for the Lincoln session, whose two grounds are in it.
- **The round of one table keeps each sum that goes past the table** (`checks/NothingLost.lean`, `all_kept`). So "nothing is lost in all" is no law of its own.
- **A link carries the name of one end as seen from the other,** and what goes round a ring is a fact up to the name of the start (`ring`).
- **A cost that does not change with names is the same for each link** (`no_cost`). So light has no mass.
- **So item 4 is off the list of step 662.** Left there: 1, 2, 3, 6, 7, 8, 9 and 10.
- **Put in:** one table for things and light. **Open:** the pull is not in it.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'AllOrNone GetsHeavy ','AllOrNone GetsHeavy NothingLost '); open(p,'w',encoding='utf8').write(s)
