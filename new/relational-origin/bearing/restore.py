"""Minimum silent cost to recover BOTH original full return maps at ALL
old bases in the path-replacement family. This is an offered word test."""
from fork import *
from geometry import operator
extra=[[(2,3)],[(0,4),(0,5),(4,1),(4,0),(6,2),(6,1)]]
def test(t):
    L,A,R,x,y,*_=prepare(t)
    F=A[1:];d=D[t];used=set();groups=[];tape=[]
    for n,c in enumerate(d['cuts']):
        e=c['owner'];i=R.index(c['k'])
        v=(x,y)[e];u=hot(A[i],v)
        w=[i-1]if i else V[e];p=[]
        for j,b in enumerate(w):
            if not i and e not in used:
                for l,a in extra[e]:
                    if l==j:
                        assert not dot(v,F[a]);p.append((e,F[a][0]));tape.append((n,j,a))
            v=hot(F[b],v)
            p.append((e,F[b][0]))
        if not i:used.add(e)
        assert u==v
        groups.append(p)
        if e:y=v
        else:x=v
    assert sum(map(len,groups))==95 and len(tape)==7
    for n in range(49):
        for e in (0,1):
            a=operator([g for p in rot(groups,n)for j,g in p if j==e])
            b=operator([L[c['k']][0]for c in rot(d['cuts'],n)if c['owner']==e])
            assert a==b
    print(t,'95 offers, 88 hits, same 98 return maps on 256 inputs, silent insertions',tape)
if __name__=='__main__':
    for t in D:test(t)
