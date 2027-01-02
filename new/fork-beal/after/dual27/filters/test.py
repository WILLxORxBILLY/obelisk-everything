import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from faces import *
def parity(cols,m):
 w=0
 for i in indices(m):w^=cols[i]
 return w

def basis(cols):
 B={}
 for b in cols:
    while b:
        i=b.bit_length()
        if i not in B:B[i]=b;break
        b^=B[i]
 return B

def contains(B,v):
 while v:
    i=v.bit_length()
    if i not in B:return False
    v^=B[i]
 return True

import itertools
def span(L):
 S={0}
 for x in L:S|={t^x for t in S}
 return S
def hard(G,z):
 f=lambda x:min(x,x^z)
 V=[x for x in range(128)if x==f(x)]
 d={x:99 for x in V};d[0]=0
 tri=[]
 for i,(a,b) in enumerate(G):
    c=f(1<<i);a,b=f(a),f(b)
    for x,y in itertools.combinations([c,c^a,c^b,c^a^b],2):
        t=span([x,y])
        if len(t)<4:continue
        for v in V:
           if v==min(v^u for u in t):tri.append([v^u for u in t])
 loop=True
 while loop:
    loop=False
    for r in tri:
       m=sorted(d[k]for k in r)
       if m[3]>m[2]:
         for k in r:
            if d[k]>m[2]:d[k]=m[2];loop=True
    for i,(a,b) in enumerate(G):
      c=f(1<<i);a,b=f(a),f(b)
      for v in V:
        t=max(d[v],d[v^a],d[v^b],d[v^a^b])+1
        if d[v^c]>t:d[v^c]=t;loop=True
 return d

def raw(G,w):
    t=g=0
    for i,pair in enumerate(G):
        j=(w>>(2*i))&3
        for m,a in enumerate(pair):
            v=(1^(j>>(1-m)&1))^((g&a).bit_count()&1)
            t|=v<<(2*i+m)
        if j==0:g|=1<<i
    return t,g

def refine(G,z,q,S=None,quiet=False,fast=False):
    n=len(G);N=4**n
    if S is None:S=survivors(G,z,q)
    FF=facebits(n);g=[Q[0]for Q in FF]
    t=[(b[0]|b[j])^parity(g,f)for b,ab in zip(FF,G)for j,f in enumerate(ab,1)]
    CZ=parity(g,z);target=parity(g,q)
    out=dict(z=z,q=q,score=hard(G,z)[min(q,z^q)],layers=[],widths=[],slices=[])
    while True:
        out['layers'].append(format(S,'04096x'))
        free=[u&S for u in t]+[S,CZ&S]
        r=len(basis(free))
        a=len(basis(free+[g0&S for g0 in g]))
        out['widths'].append([S.bit_count(),len(basis(free[:-1])),a-r,bool(S>>(N-1))])
        if not S or fast and (not S>>(N-1) or a-r<6 or out["widths"][-1][1]<12):break
        # Continue even after a failed rank or origin test to measure the slice test alone.
        bad=0;V={S};counts=[]
        for i in range(5):
            W=set();hits=0
            for L in V:
                if fast and not (L & ~bad):continue
                B=basis([u&L for u in t]+[L,CZ&L])
                if contains(B,L&target):
                    bad|=L;hits+=1;continue
                if i==4:continue
                for C in FF:
                    for x in [*C,*(C[0]|u for u in C[1:])]:
                        D=x&L
                        if D and D!=L and contains(B,D):
                            W.add(D)
                            W.add(L^D)
            if fast and bad>>(N-1):break
            counts.append([len(V),hits,bad.bit_count()]);V=W
        out['slices'].append(counts)
        if not bad:break
        S^=bad
    if not quiet:print(z,q,'score bound',out['score'],'rows, free rank including 1, paid rank over free+z, origin',out['widths'])
    return out

def census():
    trials=[
      ([(0,0),(1,0),(0,0),(2,5),(12,0),(15,16),(27,47)],86,106),
      ([(0,0),(1,0),(3,0),(1,2),(4,10),(2,5),(5,18)],59,103),
      ([(0,0)]*5+[(5,24),(27,38)],51,71)]
    cases=[]
    for G,z,q in trials:
        axes=[refine(G,a,b) for a,b in [(z,q),(q,z)]]
        assert len({raw(G,w)[0] for w in range(16384)})==16384
        assert all(a['widths'][0][3] for a in axes)
        cases.append(dict(gates=G,corners=table(G),axes=axes))
    for a,n in zip(cases[0]['axes'],[4160,3968]):
        assert a['widths'][0][0]==n and not int(a['layers'][0],16)&facebits(7)[5][2]
    for a,n in zip(cases[1]['axes'],[8224,8560]):
        assert a['score']==5 and a['widths'][0][0]==n and a['widths'][0][2]>=6
    assert cases[1]['axes'][1]['widths'][-1][0]==0
    for a in cases[2]['axes']:
        assert a['score']<5 and a['widths'][-1][0]==16384
    return cases
if __name__=='__main__':
    from pathlib import Path
    import sys,json
    data=census()
    f=Path('sieve.json')
    text=json.dumps(data,indent=1)+'\n'
    if '--write' in sys.argv:f.write_text(text)
    assert f.read_text()==text
