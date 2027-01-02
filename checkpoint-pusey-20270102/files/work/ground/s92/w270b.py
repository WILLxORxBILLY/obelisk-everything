def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("  - *What is missing.*\n    - *Who is linked to whom is given for ever.* Nothing begins and nothing ends.","""  - *Beside the framework session's note on the bond and the ways* (Dec 31, after step 266, at Billy's word to it: "keep going, force the bond and the ways in one law"). It proves that a bond that is kept, and is there when two things are near, needs acts that reach two links farther than the bond (`checks/BondWays.lean`, `reach_needed`; read and compiled here). For two things that come from far would else be bound before any act has touched them. With acts at touch only things of one way can be bound so (`only_one_way`). It names three roads: acts at a distance, a bond between things of one way only, or no bond that is kept.
    - *This is a fourth.* The proof takes the bond as something read off from how near two things are. In a string it is not. Two ways are bound if they are in one ring, and beside each other if their seats are. Things that come near do not get into the ring by that. So nothing has to pay for it, and acts at touch are enough. [plain]
    - *The price is the other side of it:* what is not read off from nearness does not come about by coming near.
  - *What is missing.*
    - *Who is linked to whom is given for ever.* Nothing begins and nothing ends.""")
open('CHAIN.md','w',encoding='utf8').write(c)
