from turns import *
C=json.load(open('data/reuse.json')); A=C['valid']+[a for a,_ in C['false']]
D={a^b for a,b in combinations(A,2)};bad=[i for i in range(1,1024) if i not in D]
assert len(D)==471
tri=list(combinations(range(5),3))
def wed(a,b,c):
 return sum((sum((a>>i&1)*(b>>j&1)*(c>>k&1) for i,j,k in permutations(T))%2)<<l for l,T in enumerate(tri))
Q={}
for x,y,z in combinations(range(1,32),3):
 w=wed(x,y,z)
 if w:Q.setdefault(w,(x,y,z))
assert len(Q)==155
from functools import lru_cache
@lru_cache(None)
def tree(S,k):
 if len(S)<=1:return S[0]
 if len(S)>1<<k:return
 U=[(u,tuple(v for v in S if pop(u&v)),tuple(v for v in S if not pop(u&v))) for u in Q]
 for u,x,y in sorted(U,key=lambda item:abs(len(item[1])-len(item[2]))):
    if x and y and (L:=tree(x,k-1))!=None and (R:=tree(y,k-1))!=None:return (Q[u],R,L)
def raw(d,question):
    i,j,k=question
    return pop(d&wed(i,j,k))^pop(i&j&k)
def code(d,tests):
    return ''.join(str(raw(d,z)) for z in tests)
def adaptive_check(t,S,h):
    if type(t)==int:
        assert S==[t];return 1
    q,L,R=t
    assert h>0
    # The compiled test subtracts the reference response before branching.
    return 1+sum(adaptive_check(c,[d for d in S if pop(d&wed(*q))==a],h-1) for a,c in enumerate((L,R)))
def run():
    five=[(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
    seven=[Q[u] for u in [25,34,256,327,453,73,512]]
    check=(1,14,22)
    suffix=[(1,2,8),(1,4,16),(1,6,24),(1,8,20)]
    assert len({code(d,seven) for d in A})==52
    assert len({code(d,five+suffix) for d in A})==52
    J=[(d,code(d,five),raw(d,check),d in C['valid']) for d in A]
    assert len({(v,y) for d,v,y,ok in J})==34
    assert all(not any(a==v and b==y and t!=ok for _,a,b,t in J) for d,v,y,ok in J)
    assert {j for j,v in C['codes'].items() if len(v)>1}=={'00011','11111'}
    assert all(code(d,five)==v for v,X in C['codes'].items() for d in X)
    t=tree(tuple(A),6)
    assert adaptive_check(t,A,6)==103
    vals=A+list(Q.keys())
    Path('data/panel.txt').write_text(' '.join(map(str,vals))+'\n')
    write('panel',dict(tests=seven,initial=five,extra=check,recover=suffix,rows=J,tree=t))
    print('52 models. Six adaptive vs seven fixed for full identity. Five plus one fixed for valid identity or rejection.')
if __name__=='__main__':run()
