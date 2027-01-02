def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"A body at rest has the most. (That is not the rule for clocks that move. There it is the root of 1 − v².)","""A body at rest has the most.
    - *It is not the rule for clocks that move.* There it is the root of 1 − v². A clock that counts the acts of such a body is off by the square. The Ellis session has worked out when the root would come: if each act turns round the whole part of a way that goes across, at one fixed width. Then what one act takes gets smaller too, as the root, and the acts go as the root. That is the clock of light between two mirrors. (`checks/EllisRoot.lean`, `fixed_take`, `root`, `only_then`; compiled here.) Here the ways and links are few and fixed, so what one act takes can not shrink. To look for: bodies of one kind at several speeds, in which it does.""")
c=r(c,"  - *It does not last in a crowd.* One thing that comes within a link of it:","  - *Supplied, beside step 258:* that the order of the rows stays, and which it is. It is used for this body only. It would fall away if a body at rest were found that holds in any order.\n  - *It does not last in a crowd.* One thing that comes within a link of it:")
open('CHAIN.md','w',encoding='utf8').write(c)
