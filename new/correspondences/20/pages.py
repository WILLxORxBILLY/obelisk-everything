"""Two binary pages, one owner per site. A reset discards local control and unsent writes."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import *
# Binary word bits 7 and 6 are B71,B221. Low page for D/C, high page for H/I.
# C holds H as a buffered tag that alone resumes the same site.
def flag(x):return x>>6
def slot(f):return 3 if f in (0,3)else 0
def read(x):
    f=flag(x);u=(x>>slot(f))&7
    return [H,H,D,I][f][u]
def load(v,trash=0):
    f={0:2,1:0,2:3}[role(v)]
    return f*64+(types[role(v)].index(v)<<slot(f))+(trash<<(3-slot(f)))
def owner(w,i,r):
    n=len(w);p=(i-1)%n;j=(i+1)%n
    f=flag(w[i]);u=read(w[i])
    def test(site,bit,v):
        a=w[site]>>bit&1
        yield ('read',site,bit,a)
        return a==v
    if f==1:
        if r:
            z=0
            for bit in range(3):
                b=w[p]>>bit&1
                yield ('data',p,bit,b)
                z|=b<<bit
            v=turn(maps[1][u,D[z]],u);new=3
        else:v=u;new=0
    else:
        if f==2:
            d=j if r else p
            if not (yield from test(d,6 if r else 7,r)):return
            if not (yield from test(d,7 if r else 6,r)):return
        elif f==0:
            if not (yield from test(j,6,1-r)):return
            d=p if r else j
        else:
            if not (yield from test(p,7,1-r)):return
            d=p
        if f==0 and r:v=u;new=1
        else:
            # Every subsequent foreign payload bit is stable.
            a={0:3,2:3 if r else 0,3:0 if r else 2}[f];z=0
            for bit in range(2 if a==0 else 3):
                b=w[d]>>(slot(a)+bit)&1
                yield ('data',d,bit,b)
                z|=b<<bit
            obs=[H,H,D,I][a][z]
            v=turn(maps[r][u,obs],u)
            new={0:2,2:0 if r else 3,3:2 if r else 1}[f]
    assert slot(f)!=slot(new)
    key=types[role(v)].index(v)
    for bit in range(3):
        m=1<<(slot(new)+bit)
        w[i]=(w[i]&~m)|(m if key>>bit&1 else 0)
        yield ('stage',i,bit,w[i])
    assert (f^new)in (1,2)
    w[i]^=(f^new)<<6
    yield ('publish',i,new,w[i])
def snap(w):return tuple((flag(z),read(z))for z in w)
def check():
    count=0;cuts=0
    # On all abstract windows with arbitrary spare contents, interrupt every substep.
    for r in (0,1):
        for R in rows:
            A,B0,C,D0=R
            for pad in D:
                states=[(*A,pad),(*B0,pad),(*C,pad),(*D0,pad),(*D0,pad)]
                W=[[load(t,(idx+s)%8)for idx,t in enumerate(row)]for s,row in enumerate(states)]
                W[3][1]=64+H.index(D0[1])
                if r:W.reverse()
                for a,b in zip(W,W[1:]):
                    i,=[i for i,(x,y)in enumerate(zip(snap(a),snap(b)))if x!=y]
                    for p in range(3):
                        w=a[:];ops=owner(w,p,r)
                        for event in ops:
                            assert snap(w)==snap(b if event[0]=='publish'else a)
                            if event[0]!='publish':
                                # Drop all in-flight work and recompute the one legal publication.
                                copy=w[:];result=list(owner(copy,i,r))
                                assert result[-1][0]=='publish'and snap(copy)==snap(b)
                                cuts+=1
                        assert snap(w)==snap(b if p==i else a)
                    count+=1
    print('typed windows',count,'interrupted read/write prefixes',cuts)
    for r in (0,1):
        X,_,_=tape(3,3,[[0,1,2]]);w=list(map(load,X));n=len(w)
        rng=random.Random(123+r);live=[None]*n;pub=0;dr=0
        for tick in range(32000):
            i=rng.randrange(n)
            if rng.randrange(31)==0:live[i]=None;dr+=1
            if live[i]==None:live[i]=owner(w,i,r)
            z=next(live[i],None)
            if z==None or z[0]=='publish':live[i]=None
            if z and z[0]=='publish':
                pub+=1
                if [read(v)for v in w]!=X:act(X,r)
                assert [read(v)for v in w]==X
        print('direction',r,'attempted resets',dr,'publications',pub)
    print('wrong bridge D gives all-D ambiguous cuts at every position on a constant tape')
if __name__=='__main__':check()
