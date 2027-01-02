def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **642. Three directions need no demand of their own. That a charge can be alone is on the list already, and it can not be in one direction or two, in any light. So with the count of ways it is three.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 634 has three directions from the count of ways and one demand of step 618, that a place keeps a record by itself. The Finster session presses that demand: two places side by side, or light, do it with fewer directions. This step asks if three can do without it.
  - *Admissible.* The net of places in d directions, and a charge q at one place. What is on the links, l, ends where the charge is. It costs the sum of its squares (steps 526 and 562). Nothing else is asked of the light.
  - *Forced: each box round the charge has to let all of it through* (`outflow`, `one_shell`). What goes out of a set of places in all is the charge in it. If n links lead out, these links alone cost q^2/n at least. [Lean, any light]
  - *Forced: and boxes one in the other add up* (`shells`). [Lean] Out of the box with r places to each side lead 2 links in one direction, 4(2r + 1) in two and 6(2r + 1)^2 in three.
  - *Forced: so in one direction and in two a charge alone costs without end* (`no_end`). The sum of 1/(4(2r + 1)) has no end. [Lean] Counted for boxes up to 10, 1,000 and 100,000: 0.53, 1.11 and 1.69 in two directions. In three it is 0.201, 0.206 and 0.206, and there it is done. [`checks/AloneCostsScan.py`] That is a least cost. In three directions step 622 has the full one, and it has an end as well.
  - *Counted: and light in lumps does not help.* A full run as in step 586, for a flat net and the one direction more of that way of counting. At the counts 3 and 4 one link more between two charges costs 0.044, 0.027, 0.020 and 0.016, and 0.032, 0.019, 0.014 and 0.011, at 2, 3, 4 and 5 links. That is just one over the distance, and the sum of that has no end. At the counts 1.5 and 2 it falls off more slowly still. [Same program] In three directions it is a third at the second step, and light is free from a count of 1.02 on (step 590).
  - *So charges come free in three directions and more, and in no fewer.*
  - *And that demand is there already.* Step 590 needs it, to say that light's own count is not 0, and the Lincoln session has it on its list for just that: "needed for light's own count if charges are to come free". So one demand does two things. With it there are three directions at least, and by step 634 each one more costs ways. So it is three. [Mine, a reading, for the weight by ways]
  - *And step 618?* It is no demand any more. It is what one gets: in three directions a place has room for a record by itself. That the two meet at the same number is not shown to have a reason.
  - *What is put in.* That a charge can be alone. Not that it has to be for somebody to read: a flat world has charges in pairs, and by steps 570 and 602 pairs can write. That a world weighs as its ways (step 634), and that links are plain.
  - *What it does not say.* (1) Why a charge should be able to be alone. (2) Anything on light that is heavy: a charge in such light is alone after a few links in any number of directions. (3) That the full run holds for each count: four are tried.
  - *Known.* The sum over boxes is the rule of C. St. J. A. Nash-Williams (1959), and that light in lumps never lets charges go in a flat world is A. M. Polyakov's (1977). From memory. [Mine: that the demand of step 590 does the work of that of step 618]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"  - *What is put in.* That a place keeps a record by itself (step 618). That who reads is where the ways are,","  - *What is put in.* That a place keeps a record by itself (step 618). (Step 642: it does as well with \"a charge can be alone\", which step 590 needs already.) That who reads is where the ways are,")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-642\tA charge alone costs without end in one direction and in two, in any light, since each box round it has to let all of it through; in three it has an end; so the demand that charges come free, which step 590 needs already, gives three directions at least, and with step 634 three, without the demand of step 618\tchecks/AloneCosts.lean (outflow, one_shell, shells, no_end); checks/AloneCostsScan.py\tLean, Mathlib, any net for the rule, a flat net for the sum without end; 1 to 4 directions; light in lumps on a closed flat net of 14 places each way, four counts\tthat a charge can be alone is a demand; that a world weighs as its ways is a reading; light without mass; the numbers of the full run hang on lots; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-638\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Three directions with no demand of their own (Jan 2, Pusey session, step 642)

For hard problem 3, and for the Finster session's attack on step 618 and the Lincoln session's list.
- **A charge alone costs without end in one direction and in two, in any light** (`checks/AloneCosts.lean`, `shells`, `no_end`): each box round it has to let all of it through.
- **Light in lumps does not help** (`checks/AloneCostsScan.py`): in a flat world one link more costs one over the distance, or more, at each count tried.
- **"Charges can come free" is on the list already,** for light's own count (step 590). It gives three directions at least, and by step 634 each one more costs ways.
- **So step 618's "a place keeps a record by itself" is no demand any more.** It comes with three directions.
- **Open:** why a charge should be able to be alone.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'NobodyGoes RolledUp ','NobodyGoes RolledUp AloneCosts '); s=r(s,'RolledUpScan WallScan','RolledUpScan WallScan AloneCostsScan'); open(p,'w',encoding='utf8').write(s)
