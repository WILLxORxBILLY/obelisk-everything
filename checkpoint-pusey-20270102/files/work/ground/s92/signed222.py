import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s222/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:100]); return s.replace(a,b)
s=open(S+'SignedTotal.lean',encoding='utf8').read()
s=r(s,"include skew kept in\ntheorem same_turner","include kept in\ntheorem same_turner"); s=r(s,"(same_turner skew f kept ih.1 o)","(same_turner f kept ih.1 o)")
open('checks/SignedTotal.lean','w',encoding='utf8').write(s)
n=open(S+'neighbours.py',encoding='utf8').read()
body=n[n.index("perms="):].replace("c=min(tuple((0,)+p)[0] if False else tuple(0 if a==0 else p[a-1] for a in w) for p in perms)","c=min(tuple(0 if a==0 else p[a-1] for a in w) for p in perms)")
body=r(body,"def run(r,empty):","def row(r,empty):").replace("): run(r,False)","): row(r,False)").replace("): run(r,True)","): row(r,True)")
body=r(body,"""        val=rings@N; tot=np.linalg.matrix_rank(val,1e-8); odd=np.linalg.matrix_rank(rings@null(np.vstack([A,rev+np.eye(n)]) if len(A) else rev+np.eye(n)),1e-8) if null(np.vstack([A,rev+np.eye(n)]) if len(A) else rev+np.eye(n)).size else 0
        return int(tot),int(odd)""","""        O=null(np.vstack([A,rev+np.eye(n)])); rank=lambda Z:int(np.linalg.matrix_rank(rings@Z,1e-8)) if Z.size else 0
        return rank(N),rank(O)""")
body=r(body,"    triv=null(rings) if len(rings) else np.eye(n)\n","")
p='checks/WhatPairsKeepScan.py'; q=open(p,encoding='utf8').read().rstrip('\n')
q=r(q,"4. A crowd of things on a net, turned pair by pair by chance.\"\"\"","4. A crowd of things on a net, turned pair by pair by chance. 5. Amounts of neighbours in a row (the Maldacena session's scan, own program).\"\"\"")
q+='''
print('5. things in a row, of the kinds x, y, x + y; any two neighbours may act, from either side. Amounts of neighbours without names, not counting those that are 0 on every ring: (all, those that change sign when the row is read backwards)')
'''+body
open(p,'w',encoding='utf8').write(q)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("- **222. Turns of pairs keep one number, how many things there are, and no direction. Things that a kept amount tells apart are silent to each other. So with whole things and turns of pairs alone, a crowd carries no wave like sound.**","- **222. By meanings only, turns of pairs keep one number, how many things there are, and no direction. Things that a kept amount tells apart are silent to each other. So with whole things and turns of pairs alone, a crowd carries no wave like sound.**")
rep("The other seven, the turn among them, keep the count only (`nine_rules`). Nothing lies between.","The other seven, the turn among them, keep the count only (`nine_rules`). For one act at a time nothing lies between.")
rep("Then a kept f is nothing at every thing that is other to anything (`bare_keeps_nothing`).","Then a kept f is nothing at every thing that is other to anything (`bare_keeps_nothing`). Where only nothing is silent to all, as step 75 has it, it is nothing at every thing. (The framework session.)")
rep("  - *What turns of pairs do to a crowd.*","""  - *Forced: why there is no direction. What a is to b, b is to a.* (The Maldacena session, in its review.) A wave like sound needs a kept amount that changes sign when things are read backwards, beside one that does not. An amount of two things that reads only whether they are other is the same both ways, by F2. In the one-way world of step 188 a pair has a direction without any names. With three neighbours, if places may be empty, or four, if not, there is an amount without names that changes sign. But none of the rules that do something keeps it. [that a wave needs it: the usual argument, not proved here; the amounts of up to four neighbours in a row, or three with empty places: computed, the Maldacena session's scan and my own, same numbers, same scan as above]
  - *With an order of making, something does lie between: a signed total.* (The Ellis session, in its review.) Let om(x, w) be a whole number that turns its sign over when x and w change places. The sign law of step 26a gives such a sign, by which of two came first. And let w turn all that are other to it at one beat: x becomes x + om(x, w) w. Then the sum of all things turns as one thing would (`all_at_once`). So it stays just when w has as much on the one side as on the other (`balanced`). That sum has as many parts as the start has items.
    - *And nothing else does.* Let f be any amount that is kept whenever one thing on each side of w turns. Then f is a count and an amount that adds up with the meanings (`nothing_else`, `these_are_kept`). [Lean, Mathlib: `checks/SignedTotal.lean`; the first two are the Ellis session's `Kept.lean`, done again here]
    - *What that asks for.* A sign from the order of making. No meaning has it, and by decision 4 the law does not read it. And balance at each turner: the law can not ask for that, since it does not see the sides.
    - *It is not yet a wave.* (The Maldacena session.) What is kept is a mark that a thing carries. In the gas below the kept direction is also the way in which the thing goes on. A mark that does not say so only spreads, as a count does. So one more thing is needed: a tie from the meaning to the step.
  - *What turns of pairs do to a crowd.*""")
rep("  - *Least repair.* Two things have to be supplied together: a direction that is kept, and that things which go different ways do something to each other. The register has each of the two, but never both for the same things: what does something is other, and others do not keep a direction apart.","  - *Least repair.* Three things have to be supplied: a sign from the order of making, a tie from that sign to the way a thing goes on, and an act between things that go different ways. By meanings only the register has a direction (on the net of step 170) and it has acts, but never both for the same things: what does something is other, and others do not keep a direction apart. Whether these three together do give a round wave is not tried here.")
rep("A direction could be read off how a thing was made, for it has a first and a second maker (decision 2). By decision 4 no rule reads that.","A direction could be read off how a thing was made, for it has a first and a second maker (decision 2). By decision 4 no rule reads that. What it would keep: the point on the signed total.\n    - *One act at a time.* The same point: all others of w at one beat.")
rep("In the gas below the kept direction","In the first gas above the kept direction")
rep("[Mine: the question for the register, the argument. The gas is the Ellis session's idea.","[Mine: the question for the register, the argument, and that nothing else is kept. The gas and the signed total are the Ellis session's; the point on reading backwards, the neighbours and the tie are the Maldacena session's.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"where x + y is added and both makers stay, nothing is kept at things that are other to anything; so turns of pairs keep no direction, which a wave in a crowd needs\t","where x + y is added and both makers stay, nothing is kept at things that are other to anything; so by meanings only turns of pairs keep no direction, which a wave in a crowd needs; with a sign for the order of making and all others of w turned at one beat, a count and a signed total can be kept, and nothing else\t")
t=r(t,"pairs_too, made_is_kept); checks/WhatPairsKeepScan.py\t","pairs_too, made_is_kept); checks/SignedTotal.lean (all_at_once, balanced, nothing_else, these_are_kept); checks/WhatPairsKeepScan.py\t")
t=r(t,"the gas, its seats and its chance are supplied;","the sign, the balance, the gas, its seats and its chance are supplied; what a wave needs is the usual argument, not proved here;")
open('STATUS.tsv','w',encoding='utf8').write(t)
u=open('tools/run_all.sh',encoding='utf8').read(); u,k=re.subn(r'(?<![\w/])WhereTheTurnWaves(?!\w)','WhereTheTurnWaves SignedTotal',u,count=1); assert k==1; open('tools/run_all.sh','w',encoding='utf8').write(u)
