def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"It can have the other sign, but with a second one r that squares as q does, [[[[p, q], q], r], r] means p with its own sign, and then no lasting reading tells the two apart (Lincoln, by step 116).","It can have the other sign, but [[[[p, q], q], q], q] means p with its own sign, for any q that is other to p, and then no lasting reading tells the two apart (Lincoln, by steps 100 and 116; checked here on all signed words of two linked pairs. Corrected Jan 2: I had put in a condition that is not needed).")
open('CHAIN.md','w',encoding='utf8').write(c)
