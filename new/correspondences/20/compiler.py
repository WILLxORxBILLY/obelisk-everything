"""A circular program of binary selectors for the same fixed hardware."""
from pathlib import Path
import sys,os,json
args=sys.argv[1:];invoke=Path(args[0]).resolve() if args and not args[0].startswith('-')else None
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ring import *
def allwords():
    I=tuple(range(8));D={I:''};Q=deque([I])
    while Q:
        a=Q.popleft()
        for i,b in enumerate([A,C]):
            v=tuple(b[x]for x in a)
            if v not in D:D[v]=D[a]+str(i);Q.append(v)
    assert len(D)==40320
    return D
def perm(controls,target):
    return tuple(x^(1<<target if all(x>>i&1 for i in controls)else 0) for x in range(8))
def swap(j):
    return tuple(x^((1|1<<j)if(x^(x>>j))&1 else 0)for x in range(8))
@lru_cache(None)
def words():
    d=allwords()
    return {k:d[v]for k,v in dict(N=A,S=swap(1),R=swap(2),T=perm([0,1],2),K=perm([0],1)).items()}
def block(m,j,word):
    # Encounters in the order d_0,d_1,...,d_(m-1). One block restores the tape positions.
    assert m%2 and 0<=j<m
    out=[]
    if j&1:out+=[0]*m
    for ch in word:
        chunk=[0]*m;chunk[j]=int(ch);out+=chunk
    if j&1:out+=[0]*m
    return out
def compile_bits(n,gates):
    if type(n)!=int or n<3:raise ValueError('at least three wires')
    m=(n-2)|1
    def exchange(k):
        return [] if k==0 else block(m,0,words()['S'])if k==1 else block(m,k-2,words()['R'])
    def route(u,v):
        if u==v:return []
        if 0 in (u,v):return exchange(u+v)
        return exchange(u)+exchange(v)+exchange(u)
    tape=[]
    for gate in gates:
        if not 1<=len(gate)<=3 or any(type(i)!=int or i not in range(n)for i in gate)or len(set(gate))!=len(gate):raise ValueError(gate)
        loc=list(range(n));path=[]
        for i,w in enumerate(gate):
            j=loc.index(w);path.append(route(i,j));loc[i],loc[j]=loc[j],loc[i]
        for r in path:tape+=r
        tape+=block(m,0,words()[['N','K','T'][len(gate)-1]])
        for r in path[::-1]:tape+=r
    if not tape:tape=[0]*(2*m)
    return tape
def reference_gate(x,gates):
    for g in gates:
        if all(x>>j&1 for j in g[:-1]):x^=1<<g[-1]
    return x
def runprogram(n,x,gates,physical=True):
    if x not in range(1<<n):raise ValueError(x)
    tape=compile_bits(n,gates);m=(n-2)|1
    pre=(x&3,[x>>(2+i)&1 for i in reversed(range(m))],tape[::-1])
    k,init=initial(*pre)
    if physical:
        state,_=run(*pre,len(tape))
    else:
        state=pre
        h,d,p=state
        for i,cmd in enumerate(tape):
            j=m-1-i%m
            h,q=logic('H',h,d[j]+2*cmd)
            d[j]=q&1
        state=h,d,p
    h,data,pr=state
    y=h+sum(b<<(i+2) for i,b in enumerate(reversed(data)))
    assert y==reference_gate(x,gates)and pr==tape[::-1]
    return dict(input=x,output=y,bits=''.join(map(str,tape)),sites=k,contacts=6*len(tape)*len(k),initial=[ix[t]for t in init])
if __name__=='__main__':
    if invoke:
        z=json.loads(invoke.read_text())
        print(json.dumps(runprogram(z['n'],z['input'],z['gates'],'--logical'not in args)))
    else:
        D=allwords()
        print('permutations',len(D),'maximum shortest word',max(map(len,D.values())),words())
        for m in [1,3,5,7]:
            for j in range(m):
                for word in words().values():
                    chunk=block(m,j,word)
                    for x in range(8):
                        z=x
                        for bit in word:z=(A,C)[int(bit)][z]
                        y=x&3;ds=[1]*m;ds[j]=x>>2
                        for i,b in enumerate(chunk):
                            y,v=logic('H',y,ds[i%m]+2*b);ds[i%m]=v&1
                        assert y+4*ds[j]==z and sum(ds)==m-1+ds[j]
        print('PASS addressed block truth tables for widths 1,3,5,7')
        for n in [3,4,5,8,17]:
            for g in [[[0]],[[n-1,1]],[[n-1,0,1]],[[1,2,0],[0,1],[n-1]]]:
                for x in range(1<<n) if n<=5 else [0,1,5,7,(1<<n)-1]:runprogram(n,x,g,False)
        print('PASS logical routing, all words at widths 3,4,5 and examples at 8,17')
        for g in [[[0]],[[0,1]],[[0,1,2]],[[0,1,2],[0]]]:
            for x in range(8):e=runprogram(3,x,g)
            print(g,e['bits'],len(e['sites']),e['contacts'],'all 8 inputs through the guarded ring')
        z=runprogram(5,21,[[4,0,1],[2]])
        print('5-bit physical trace',z['output'],len(z['bits']),len(z['sites']),z['contacts'])
