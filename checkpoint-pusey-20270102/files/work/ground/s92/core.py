import importlib.util
from collections import Counter
sp=importlib.util.spec_from_file_location('h','/home/user/obelisk-everything/framework-20261223/checks/HowManyAnswers.py'); h=importlib.util.module_from_spec(sp); sp.loader.exec_module(h)
def go(name,E,n):
    B=h.Bn(E,n); S,M,mul,find=h.run([1<<i for i in range(n)],B,False,4000)
    op=lambda u,v: find(mul[(u,v)])
    depth={find(i):0 for i in range(n)}; 
    print(name,'| all',len(S),dict(Counter(M[a] for a in S)))
    # which are never made again: iterate the set of made things
    cur=set(S); k=0
    while True:
        new={op(u,v) for u in cur for v in cur if B(M[u],M[v])}
        k+=1; print('   made from those:',len(new),sorted(Counter(M[a] for a in new).values()))
        if new==cur: break
        cur=new
    # first depth at which a thing is made by firing everything, and whether late things are in the core
    seen={find(i) for i in range(n)}; lev=[set(seen)]
    while True:
        nx=seen|{op(u,v) for u in seen for v in seen if B(M[u],M[v])}
        if nx==seen: break
        lev.append(nx-seen); seen=nx
    print('   core',len(cur),'| new at each depth',[len(x) for x in lev],'| of these in the core',[len(x&cur) for x in lev])
    return S,M,op,cur,B
S,M,op,cur,B=go('one pair',[(0,1)],2)
go('three in a row',[(0,1),(1,2)],3); go('three, each other to the rest',[(0,1),(1,2),(0,2)],3); go('a star of four',[(0,1),(0,2),(0,3)],4); go('four in a row',[(0,1),(1,2),(2,3)],4)
# in one pair: which pairs of things are confused with a core thing by later firing
nm={}
def name(d):
    return d
T=[('x',0),('y',1)]; seen={0:'x',1:'y'}; f=[0,1]
while len(seen)<len(S):
    add={}
    for u in list(seen):
        for v in list(seen):
            if B(M[u],M[v]) and op(u,v) not in seen and op(u,v) not in add: add[op(u,v)]=f'[{seen[u]},{seen[v]}]'
    seen.update(add)
for a in S: print('  ',seen[a],'means',M[a],'core' if a in cur else 'EARLY ONLY', '| twice turned back by y or x:',seen[op(op(a,1),1)] if B(M[a],2) else seen[op(op(a,0),0)])
