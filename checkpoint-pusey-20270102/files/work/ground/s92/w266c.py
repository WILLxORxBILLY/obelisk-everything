def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
i=c.index("  - *Known before.* Laws that can be undone and keep a count over neighbours are known: G. Vichniac 1984"); j=c.index("  - *What it is not.* It is not matter with a weight and a speed.",i)
c=c[:i]+"""  - *Known before.* This is a known class of laws. (Names and works from the Maldacena and framework sessions.)
    - *A change over of neighbours that is done only if a count over neighbours stays* is known by the name Kawasaki-Q2R: L. Stocker and H. J. Herrmann, "Periods in the Q2R, X2R and Kawasaki-Q2R Cellular Automata", 2022. [abstract read; it names such an "update" and speaks of "an evident formation of clusters of finite cycles"; by its name it is this law with two kinds, or close to it] Q2R itself is from G. Vichniac 1984 and Y. Pomeau 1984. There a place changes its kind, so the number does not stay. (From memory. The works exist as named, checked against OpenAlex, not read here.)
    - N. Margolus shows a law of the kind of Q2R in three directions in which a ball comes about and stays ("Crystalline Computation", arXiv:comp-gas/9811002, page 8).
    - A count of unlike neighbours for three kinds is known as the Potts model. (From memory.)
    New here is only that the register forces the act, and that the count is its own comparison.
"""+c[j:]
rep("What the count takes, something else would have to give.","What the count takes, something else would have to give.\n      The Maldacena session puts it so, as its reading and not as a proof: if the count stays strictly, a thing that comes alone can not touch a lump, for that would add a pair. It has to turn back one link before. Then the lump must take up twice its way. With one speed only, something in the lump must be coming the other way just then.\n    - *Where to look.* There is a law that has sound and a body that lasts, if who is linked to whom is given for ever: the strings of B. Chopard, \"A cellular automata model of large-scale moving objects\", 1990. There each bead changes over the two stretches at its sides. (The Maldacena session, which has rebuilt such a rule: the sum of ways and the lengths stay. The work exists as named; not read here.) That is a turn once more, but of links and not of places. What is open is what lets a link begin and end. For lumps that come about by themselves and keep the sum of ways, the laws that session found can not be undone.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read(); t=r(t,"no ways, so no sum of ways and no sound; both in one law is open","no ways, so no sum of ways and no sound; both in one law is open; a known class of laws (Kawasaki-Q2R), only the forcing and the reading of the count are new"); open('STATUS.tsv','w',encoding='utf8').write(t)
