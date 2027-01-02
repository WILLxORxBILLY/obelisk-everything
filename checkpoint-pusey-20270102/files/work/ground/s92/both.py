import importlib.util,re
from collections import Counter
src=open('/home/user/obelisk-everything/framework-20261223/checks/HowManyAnswers.py',encoding='utf8').read(); src=src[:src.index("FRAMES=")]
# both turns: T_c s = [s, c] and T'_c s = [c, s]
a="""    def turn(c,u):
        if not B(M[u],M[c]): return u
        w=g(u,c); return None if w is None else find(w)
"""; assert src.count(a)==1
src=src.replace(a,"""    def turn(c,u,side):
        if not B(M[u],M[c]): return u
        w=g(u,c) if side==0 else g(c,u); return None if w is None else find(w)
""")
b="""            for c in S:
                for (u,v),w in list(mul.items()):
                    a,b,d=turn(c,find(u)),turn(c,find(v)),turn(c,find(w))
"""; assert src.count(b)==1,src
src=src.replace(b,"""            for c,side in [(c,k) for c in S for k in SIDES]:
                for (u,v),w in list(mul.items()):
                    a,b,d=turn(c,find(u),side),turn(c,find(v),side),turn(c,find(w),side)
""").replace("elif e is not None and d is None: mul[(find(w),find(c))]=e; ch=True","elif e is not None and d is None: mul[(find(w),find(c)) if side==0 else (find(c),find(w))]=e; ch=True")
ns={}; exec(src,ns)
F=[('one pair',[(0,1)],2),('three in a row',[(0,1),(1,2)],3),('three, each other to the rest',[(0,1),(1,2),(0,2)],3),('a star of four',[(0,1),(0,2),(0,3)],4),('four in a row',[(0,1),(1,2),(2,3)],4),('a ring of four',[(0,1),(1,2),(2,3),(3,0)],4),('five in a row',[(i,i+1) for i in range(4)],5)]
for sides,t in (((0,),'turn from one side'),((1,),'turn from the other side'),((0,1),'both')):
    ns['SIDES']=sides
    for name,E,n in F[:5 if sides!=(0,1) else 7]:
        S,M,mul,find=ns['run']([1<<i for i in range(n)],ns['Bn'](E,n),False,4000); P=len({M[a] for a in S})
        print(f'{t} | {name}: {P} meanings, {len(S)} things; 2 x meanings x start items + start items = {2*P*n+n}; 2 x meanings + start items = {2*P+n}',flush=True)
