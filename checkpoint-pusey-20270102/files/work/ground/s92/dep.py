import importlib.util
from collections import Counter
sp=importlib.util.spec_from_file_location('h','/home/user/obelisk-everything/framework-20261223/checks/HowManyAnswers.py'); h=importlib.util.module_from_spec(sp); sp.loader.exec_module(h)
B=h.Bn([(0,1)],2)
for st in ([1,2],[1,2,3],[1,2,1]):
    r=h.run(st,B,True,120)
    if r[0] is None: print(st,'not closed at',r[1])
    else:
        S,M,mul,f=r; print('start meanings',st,'->',len(S),'things, by meaning',dict(Counter(M[a] for a in S)))
        if len(st)==3:
            x,y,z=f(0),f(1),f(2); g=lambda a,b:f(mul[(a,b)]); d=g(x,y) if st[2]==3 else x; o=g(y,x) if st[2]==3 else g(g(x,y),y); print('   the third start item is the made one:',z==d,', its opposite:',z==o)
