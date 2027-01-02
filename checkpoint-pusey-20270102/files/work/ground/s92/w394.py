def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **394. Two things made of one do not keep apart. Either they meet at once, or one act later nothing can tell them apart. It is always just one of the two.** Step 390 left a way open: all is made, and each branch pulls only where it is. So do branches keep apart by themselves? The Lincoln session gave the argument, by meaning alone.
  - *Admissible.* y is other to p and to q. So [y, p] and [y, q] are made, two next things of y. Nothing is asked but what is other and what is silent.
  - *If p and q are other: they meet.* Then [y, p] and [y, q] are other too, so they act on each other. (`not_claw_shows` in `new/start-fork/Fork.lean`.) And each is silent to the partner of the other one.
  - *If p and q are silent: they come back.* Then [y, p] and [y, q] are silent to each other. But [y, p] is other to q, and [y, q] is other to p. So [[y, p], q] and [[y, q], p] are made, and they mean the same (Lincoln).
  - *Forced: just one of the two* (`meet_or_rejoin`). One comes up if p and q are other, and one if they are silent. There is no third case. [Lean: `checks/Branches.lean`; `.obl`: `checks/obl/s394_two_branches.obl`, 8 judgments, each one flipped is refused]
  - *With one sign as well* (`same_sign`). Step 116 has that two things of one meaning have the same sign or opposite signs, and that no lasting reading tells more. These two have the same. As makings they are still two, for a thing is how it was made. But nothing that lasts can tell them apart. [Lean, `.obl`; the wording is from the Lincoln session]
  - *So no rule keeps branches apart.* Step 390 said first that it takes a rule that reads how a thing was made. That was too strong. For two that are silent nothing is needed in the first act, for meaning keeps them from meeting. But after the second act nothing tells them apart. To stop that, a law must look at what is there already, and step 52's second premise shuts that out (Lincoln).
  - *So what is left of the second way?* It can not rest on branches that keep apart. It has to rest on where a pull is told: on its own links, as step 374 puts it in. Then a thing made on one branch pulls where it is, and a thing made on another pulls where that one is. Whether nature's gravity goes so is open.
  - *What it does not say.* This is about two next things of one thing and the partners that made them. With other things at the place more can happen. And nothing is said about space. Two made things have one meaning if the same start things went into them an odd number of times (step 118), so this is about what went in, and not about how far apart they are. If a place is a start thing, one meaning is also one set of places. If places are told apart from meanings, one meaning at two far places is possible (Lincoln).
  - *Result.* Two next things of one thing do not just go their own ways. They act on each other, or after the next act nothing tells them apart, if the other partner is there to act. [The argument by meaning: Lincoln. Mine: that it is just one of the two, that the signs are equal, the Lean and the `.obl`]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-394\tTwo things made of one thing y by two partners do not keep apart: if the partners are other, the two are other and meet, and if the partners are silent, the two have one meaning and one sign after the next act, so no lasting reading tells them apart; it is always just one of the two\tchecks/Branches.lean (meet_or_rejoin, same_meaning, same_sign, silent, next_act, meet); checks/obl/s394_two_branches.obl\tLean, Mathlib, any meanings and any ring with signs; .obl, 8 judgments, each flipped is refused\tthe argument by meaning is from the Lincoln session; only for two next things and the partners that made them; the other partner must be there to act; where a pull is told is put in by step 374"
i=[i for i,x in enumerate(t) if x.startswith('step-390\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Two things made of one do not keep apart (Jan 2, Pusey session, step 394, on Lincoln's argument)

- **[y, p] and [y, q]:** if p and q are other, they meet at once. If p and q are silent, [[y, p], q] and [[y, q], p] have one meaning and one sign, and no lasting reading tells them apart. Always just one of the two (`checks/Branches.lean`, `checks/obl/s394_two_branches.obl`).
- **So branches do not stay apart by themselves.** To pull only where it is, a branch needs the pull to keep to its links, and not the branches to keep apart.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s354_round_a_link.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s394_two_branches.obl` | Step 394 (added Jan 2): two things made of one, [y, p] and [y, q]. With silent partners they are silent to each other, and [[y, p], q] and [[y, q], p] have one meaning and one sign. With partners that are other they are other. 8 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Strength Growing Shared ','Strength Growing Shared Branches '); open(p,'w',encoding='utf8').write(s)
