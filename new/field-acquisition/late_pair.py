"""Matched public prefixes. A sampled atlas is fixed by coordinate masks.
These stress instances use smaller reserves than the asymptotic guarantee.
"""
from late import *
from shared import SharedWide
from interleave_game import greedy
from check_order import verify
from collections import Counter
import json

def paired(k=58,rounds=5,noisy=False):
    rnd=Random(942)
    def policy(F,I,label,b,history):
        v=rnd.getrandbits(len(F))
        d=row(label^row(b,F),I)
        return v^unit_solve([b,d],1^col([b,d],v))
    g=SharedWide(k,policy if noisy else greedy)
    decisions=g.block(k)
    B=list(eye(2*k+1))
    for _ in range(10*k):
        i,j=rnd.sample(range(len(B)),2)
        B[i]^=B[j]
    # The wide X basis grows in order. Transform released rows only.
    def lift(t):
        return row(coords(g.X,t),B)
    def wide(t):
        return row(coords(B,t),g.X)
    def agree():
        assert [row(s.b,M) for M in s.frames[1:]]==[lift(x) for x,_ in g.history]
    s=Late(B[0],B[:k+1],B[1:k+1],len(B))
    for dec in decisions:s.play(B[len(s.old)],**dec)
    s.reload(s.clear,k-len(decisions))
    agree()
    events=[]
    for step in range(rounds):
        A=[wide(t) for t in s.A]
        S=[wide(t) for t in s.S]
        U=intersect(A,g.X[:k+1+len(decisions)])
        W=[row(x,U) for x in basis_ker([col(U,col(g.I,e)) for e in g.errors],len(U))]
        g.check(W)
        V=intersect(S,W)
        y=g.fresh()
        a=None
        # Every chart seed, flag and prior marker index is a deterministic
        # function of the transmitted row in these sample fixtures.
        inside=len(V)>0
        for h in range(1,1<<min(10,len(V) if inside else len(W))):
            a=row(h,V if inside else W)
            seed=coords(A,a)
            inner=bool(seed&1)
            if inner and (not inside or len(V)<sum(shape(len(S)))+4):continue
            if not inner and k-len(S)-int(not inside)<sum(shape(len(S)+1))+2:continue
            c=Chart(g.b,g.X,A,S,y,a,inner,seed)
            lifts=c.lifts(V if inner else W)
            if lifts:break
        else:raise RuntimeError('fixture lacks chart')
        check=V if inner else W
        hit=None
        chart=[g.b]+A+[y]+add_independent([g.b]+A,g.X,len(g.X)-k-1)
        for d in check:
            if row(d,g.I)==d:continue
            for p in masks(k,2):
                if not dot(coords(A,d),p):continue
                f=unit_solve(chart,2*p)
                if not dot(d,col(g.I,f)):
                    hit=(d,p,f)
                    break
            if hit:break
        g.X.append(y)
        if hit:
            d,p,f=hit
            if not inner and rank(S+[d])==len(S):
                d=next(d^x for x in kill(kill(W,f),col(g.I,f)) if rank(S+[x])>len(S))
            g.visit([y,g.b])
            Vz=kill(kill(W,f),col(g.I,f))
            # Distinct coordinates are mapped to a weight-one or two mask.
            choices=list(masks(k,2))
            def code(z):return choices[Random(coords(A,z)).randrange(len(choices))]
            z=next(t for h in range(1,1<<min(len(Vz),17)) if code(t:=row(h,Vz))==p)
            g.edges([d,d^y^z,y^z])
            # Decode only the marker and d.
            f0=unit_solve([lift(t) for t in chart],2*code(z))
            s.prior(lift(y),lift(d),f0,lift(z))
            name='prior'
        else:
            g.visit([y,y^a])
            for spec in c.tests(lifts):
                d,R,f,edges=c.branch(spec)
                if not col([d,R],col(g.I,f)):break
            else:raise AssertionError('no collision')
            g.edges(edges)
            mode,i,j,d0,h0=spec
            cn=Chart(s.b,s.old,s.A,s.S,lift(y),lift(a),inner,seed)
            s.test_late(cn,(mode,i,j,lift(d0),lift(h0)))
            name=mode
        g.retain(f)
        agree()
        events.append([name,len(W),len(V),len(s.S)])
    pad(s,max(k-len(decisions)+rounds,len(s.S)))
    g.edges(clear_edges([wide(t) for t in s.clear],g.b))
    g.check()
    z=s.end()
    agree()
    verify(z)
    return dict(k=k,noisy=noisy,history=events,retained=len(g.errors),
                observations=len(g.history),closed_turns=z['turns'])

if __name__=='__main__':
    print(json.dumps([paired(58,5,n) for n in (False,True)],indent=2))
