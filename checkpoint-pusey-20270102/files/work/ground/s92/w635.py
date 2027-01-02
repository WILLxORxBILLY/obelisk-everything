def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"So the count of ways does not pick three either. It would have as many as it can get.","So the count of ways does not pick three either. It would have as many as it can get. (That is so if the count of links of a point can be shared out over the directions. Step 634: with plain links, two for each open direction, each direction more costs ways.)")
open('CHAIN.md','w',encoding='utf8').write(c)
s=open('SHARED.md',encoding='utf8').read()
s=r(s,"0.109 less for the net of run 109. More directions cost less.","0.109 less for the net of run 109. More directions cost less, if the count of links is shared out over them. With plain links they cost more (step 634).")
open('SHARED.md','w',encoding='utf8').write(s)
