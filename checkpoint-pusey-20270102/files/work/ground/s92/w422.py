def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **422. May what is kept still act? Then where a thing is can be read, if the thing itself acts on the places. But it does not pay for both: what makes a thing go on is the same act that moves it.** The Ellis session's lead on steps 406 and 414: items are kept (step 83). If kept things may still act, a shared world goes on, and the kept start things could tell where a thing is. So one demand would pay for two.
  - *Admissible.* A start of places. Each start thing is kept and may act at all times. What y makes of x is x + y.
  - *What works: to read where x is* (`compared_with_all`). Two meanings that compare alike with each start thing compare alike with everything that is made. So whoever has x compared with each kept place knows all that comparing can tell of x. [Lean: `checks/KeptStart.lean`] And x need not change for that. Let x act on the place p. Then [p, x] is there if p is next to an odd number of the places of x, and x is as it was. On a closed net of 216 places, 216 such acts tell each place from all others. [`checks/KeptScan.py`]
  - *What fails: to go on and to stay* (`acted_on_moves`). The line of x goes on only if something acts on x. If p is other to x, what comes of x then does not mean x any more. So each act that makes x go on moves it. [Lean, no axioms] Seen on the same net: if one act in a thousand is a place acting on x, x means 2 places after 1,000 acts. With one in a hundred it is 8, with one in ten 53, and with all of them 109, half of the net. Only with none is it 1.
  - *So the first way out of step 406 and the places of step 414 do not come together.* A past that acts on x keeps the world going and spreads x. A past that x acts on holds x still, and then only the places go on.
  - *And the balance* (`not_acted_on`, `what_is_left`). By step 390, if acts exchange motion, what v makes of u weighs as much as what u makes of v. So a kept thing can not act and be left as it is. It goes on with a part of its weight in what is made, and what is left at the kept thing gets less by that part in each beat, down to nothing. [Lean] Where no motion is exchanged, as in reading, there is no such price.
  - *Is a kept start thing a name?* The Lincoln session says yes, the Ellis session says that it is there already. Both hold, for two different things. It is there, and it may act. But nothing marks it: [[p, q], q] means p too. It can have the other sign, but with a second one r that squares as q does, [[[[p, q], q], r], r] means p with its own sign, and then no lasting reading tells the two apart (Lincoln, by step 116). And no law without names treats the two differently (`made_alike` in `checks/Somewhere.lean`). So to compare is free, and to know which ones are the start is a name, of at least log to base 2 of the size of the orbit (Lincoln, `new/who-acts/`). [Mine, a reading]
  - *A second road to step 414.* The Lincoln session: in a start whose tree holds E6 every charged meaning that is not silent is made, and they are one orbit of turns. So no property that turns keep tells a place from any other made meaning. The framework session found the one orbit in all 880 trees of 6 to 12 items that hold E6. [`closure/one_orbit.py`; their results, reported]
  - *What it does not say.* Who puts the 216 answers together. In step 406's words, a reader of that kind has all of them in its past.
  - *Result.* To be read is free, and to go on is to move. [The lead: Ellis. The name and its price: Lincoln. Mine: the split, the Lean and the counts]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-422\tIf kept start things may still act, where a thing is can be read by letting the thing act on each place, and it stays as it is; but each act that makes the thing itself go on changes what it means, so that the world goes on and that a thing stays at its place do not come from the same demand\tchecks/KeptStart.lean (acted_on_moves, compared_with_all, not_acted_on, what_is_left); checks/KeptScan.py\tLean, Mathlib; a closed net of 216 places, 1,000 acts, 20 runs for each of five parts of acts\tthe lead is from the Ellis session; which of the kept things are the start is a name that is put in (Lincoln); who puts the answers together is not said"
i=[i for i,x in enumerate(t) if x.startswith('step-418\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## May what is kept still act? (Jan 2, Pusey session, step 422, on Ellis's lead)

- **Where a thing is can be read:** let it act on each kept place. It stays as it is, and the answers tell each place from all others (`checks/KeptStart.lean`, `checks/KeptScan.py`).
- **But to go on is to move:** each act on the thing changes what it means. One in a hundred such acts is enough to spread it over 8 places in 1,000 acts.
- **So one demand does not pay for both,** for a world that goes on (406) and for places (414).
- **A kept start thing is there, but nothing marks it.** Which ones are the start is a name (Lincoln).
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Agree Tournament EmptyPlace ','Agree Tournament EmptyPlace KeptStart '); s=r(s,'TournamentScan SomewhereScan','TournamentScan SomewhereScan KeptScan'); open(p,'w',encoding='utf8').write(s)
