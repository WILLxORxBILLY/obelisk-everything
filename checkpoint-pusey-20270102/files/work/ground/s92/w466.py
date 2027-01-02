def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **466. Who acts first makes no difference. In a start without rounds all orders are one motion, seen with other names, and that motion is quantum motion. So such a world moves by itself, and nobody picks.** Billy, Jan 2: "Push and keep going". Step 458 ends with the question what a world does by itself. The sum of all acts, 1 + A, is no quantum motion (the Ellis session's attack, in step 458).
  - *Admissible.* A beat: each start thing acts once, one after the other, in some order. What is followed is left alone or acted on, and both ways count (step 454). So the act by w is 1 + w. The start has no rounds: it can be put there one by one, each new thing other to at most one that is there. (Each linked start can be turned into such a one, step 116.)
  - *Forced: each beat is a turn* (`a_turn`). (1 + w)(1 - w) = 2. So each act can be undone, up to size, and no state gains on another. That is the difference to 1 + A, where one of all acts or none does. [Lean]
  - *The question that is left.* Who acts first? An order of the start things looks like a pick, and like a name for each place in the line.
  - *Forced: no* (`one_motion`). Two things allow one to change an order. Silent neighbours in the line may change places, for their acts do not touch each other. And the first may act last instead, for that only says where one beat ends and the next begins. In a start without rounds these two lead from any order to any other. [Lean, every start without rounds, of any size]
  - *And then it is the same motion, seen with other names* (`turned_round`). The change of names is made by acts of the start things themselves. So whatever counts without names is equal: after how many beats all is back, the energies, and all odds. [Lean, any acts that can be undone]
  - *So the order is a name, and not a pick.* This is what the Lincoln session asks of a law that says who acts: here all orders are one orbit, and there is nothing to supply between them.
  - *Counted.* All 720 orders for E6, and up to 300 drawn ones for seven other starts without rounds: one motion for each. As a control, rings of four, five and six things have 2, 2 and 3. All is back after 12 beats for E6, 9 for E7 and 15 for E8. [`checks/OneMotionScan.py`] [`.obl`: `checks/obl/s466_who_acts_first.obl`, two orders in E6 and the names between them, 8 judgments, each flipped is refused]
  - *With one start thing doubled it does not come back.* Then one act is 1 + 2 w (step 450). Still one motion for all orders, for the proof asks only that acts can be undone. After one beat a start thing is no word any more, and in 100,000 beats the world is never just as it was. So such a world leaves the words by itself, and nobody has to choose rounds (step 458). [`checks/OneMotionScan.py`]
  - *And what is made?* It comes in twos, [u, v] and [v, u], and these are opposite. If the two act one after the other they undo each other: (1 + m)(1 - m) = 2. So if each pair of twins acts side by side, all that is made may act as well, and the beat is that of the start things alone. That the twins act side by side is put in.
  - *What is put in.* That each start thing acts once in each beat, none more often than another. That they act one after the other and not one of all. That the start has no rounds. And what step 454 puts in.
  - *What it does not say.* Which changes such a motion reaches. It is one motion and not all of them. What its energies mean. What a start with rounds does: there the order is more than a name, up to three motions in the small rings tried. [Known: for reflections in a tree all orders are conjugate, the Coxeter elements, with the periods 12, 18 and 30 for E6, E7 and E8; here the periods of E7 and E8 are half of it, for a turn of all signs is no change. Mine: that it is so for the acts of the register with signs, and for doubled things, and what it says of the pick]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"So by itself, as the register stands, a world does not do quantum mechanics, but where each two start things are other.","So with one of all acting, or none, a world does not do quantum mechanics by itself, but where each two start things are other. (Step 466: with each start thing acting once in a beat, one after the other, it does.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-466\tIn a start without rounds, where each start thing acts once in each beat, all orders of acting are one motion seen with other names, and the names are changed by acts of the start things; each beat is a turn, also with a start thing doubled, and then it does not come back\tchecks/OneMotion.lean (one_motion, turned_round, a_turn); checks/OneMotionScan.py; checks/obl/s466_who_acts_first.obl\tLean, Mathlib, every start without rounds and any acts that can be undone; all orders for starts of up to 6 things and drawn ones for 7 and 8, rings as a control; .obl, 8 judgments, each flipped is refused\tthat each start thing acts once in each beat, one after the other, that the start has no rounds, and what step 454 puts in; for reflections the theorem is known (Coxeter elements of a tree)"
i=[i for i,x in enumerate(t) if x.startswith('step-462\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Who acts first makes no difference (Jan 2, Pusey session, step 466)

For hard problem 1.
- **In a start without rounds all orders are one motion,** seen with other names, if each start thing acts once in each beat (`checks/OneMotion.lean`, any size). The names are changed by acts of the start things.
- **Each beat is a turn.** So such a world has quantum motion by itself, and nobody picks.
- **With one start thing doubled** it leaves the words by itself and is never just as it was.
- **Put in:** each start thing acts once in each beat, one after the other. No rounds.
- **Open:** why once each. And starts with rounds, where the order is more than a name.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s458_one_doubled.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s466_who_acts_first.obl` | Step 466 (added Jan 2): two orders in which the six things of E6 act, and the change of names between them, made by acts. 8 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'EveryChange SureIsSure ','EveryChange SureIsSure OneMotion '); s=r(s,'EveryChangeScan SureIsSureScan','EveryChangeScan SureIsSureScan OneMotionScan'); open(p,'w',encoding='utf8').write(s)
