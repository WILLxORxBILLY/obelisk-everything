"""Exact history, receiver and Bayes controls. No simulation."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import csv
import json

D = Path("data")
B = range(2)
pairs = list(product(B, repeat=2))
gates = list(product(B, repeat=2))
laws = {"plus": [5,1,3,3], "product": [4,2,4,2], "minus": [3,3,5,1]}


def save(name, rows):
    with (D / (name + ".csv")).open("w", newline="") as f:
        w = csv.DictWriter(f, rows[0], lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def run(a, k, g):
    x = [0]
    for bit in (a, a, k, k, k & g[a], k & g[a]):
        x.append(x[-1] ^ bit)
    return x


def calc(weights, name, files):
    w = dict(zip(pairs, weights))
    n = sum(weights)
    row = [sum(w[a,k] for k in B) for a in B]
    col = [sum(w[a,k] for a in B) for k in B]
    p, q, z = F(row[1],n), F(col[1],n), F(w[1,1],n)
    # Two margins plus one extra number, discarding path labels.
    joint = [n-row[1]-col[1]+w[1,1], col[1]-w[1,1], row[1]-w[1,1], w[1,1]]
    assert joint == weights
    # Count one distinct path per (a,k), even if a weight vanishes.
    for g in gates:
        paths = [run(a,k,g) for a,k in pairs]
        assert all(x[2] == x[4] == x[6] == 0 for x in paths)
        both = [sum(m for m,x in zip(ms, paths) if x[5]) for ms in ([1]*4, weights)]
        assert both == [sum(g), g[0]*joint[1] + g[1]*joint[3]]
        if g[0] == g[1]:
            assert both == [g[0]*2, g[0]*col[1]]
        if files is not None:
            for (a,k), x in zip(pairs, paths):
                files["histories"].append(dict(law=name,gate=''.join(map(str,g)),A=a,K=k,
                    mass=w[a,k],**{f'y{i}':v for i,v in enumerate(x)}))
    assert p*q - z == F(w[0,1]*w[1,0] - w[0,0]*w[1,1], n*n)
    if min(row+col) == 0:
        return
    f = [[F(w[a,k],row[a]) for k in B] for a in B]
    r = [[F(w[a,k],col[k]) for a in B] for k in B]
    for a,k in pairs:
        assert row[a]*f[a][k] == col[k]*r[k][a] == w[a,k]
    # Record A and signed response (-1)^K
    mu = 1-2*q
    m = [1-2*f[a][1] for a in B]
    de = [1-x*x for x in m]
    U = sum(de[a]*row[a] for a in B)/n
    V = 1-mu*mu-U
    assert V*p*(1-p) == 4*(z-p*q)**2
    # Kernel on K: draw A|K and independently K'|A
    C = [[sum(r[k][a]*f[a][j] for a in B) for j in B] for k in B]
    lam = V/(1-mu*mu)
    assert C[1][1]-C[0][1] == lam
    for k,j in pairs:
        assert C[k][j] == lam*(k==j)+(1-lam)*F(col[j],n)
    assert (lam == 1) == (U == 0)
    assert (V == 0) == (f[0] == f[1])
    if files is None:
        return
    files["laws"].append(dict(law=name,p=p,q=q,z=z,gap=z-p*q,posterior=r[1][1],
        m0=m[0],m1=m[1],D0=de[0],D1=de[1],U=U,V=V,d=abs(mu),r2=1-V,cycle=lam))
    for kernel, mat in [('K_given_A',f),('A_given_K',r),('K_to_A_to_K',C)]:
        for i in B:
            files["kernels"].append(dict(law=name,kernel=kernel,source=i,P0=mat[i][0],P1=mat[i][1]))
    # Analyst sees A=1 at t1, internal second excursion hidden until public K=1 at t5.
    # Population trajectories below are unconditional, in separately named columns.
    for t in range(7):
        def pop(g):
            return sum(F(w[a,k],n)*run(a,k,g)[t] for a,k in pairs)
        files["time"].append(dict(law=name,t=t,filter_K=([q]+[f[1][1]]*4+[1,1])[t],
            smooth_K=1,public_filter_A=p if t<5 else r[1][1],public_smooth_A=r[1][1],
            play_Y=pop((1,1)),gate_Y=pop((0,1)),hold_Y=pop((0,0))))
    for label,answer,record in [
        ('blind',lambda a,k:k,lambda a,k:0),('retain A',lambda a,k:k,lambda a,k:a),
        ('reveal K',lambda a,k:k,lambda a,k:k),('gate by A',lambda a,k:a*k,lambda a,k:a)]:
        count,sign=Counter(),Counter()
        for a,k in pairs:
            b=record(a,k)
            count[b]+=w[a,k]
            sign[b]+=w[a,k]*(-1)**answer(a,k)
        d=abs(F(sum(sign.values()),n))
        u=1-sum(F(sign[b]**2,n*count[b]) for b in count)
        v=1-d*d-u
        assert 0<=u and 0<=v and d*d<=1-v<=1
        files["geometry"].append(dict(law=name,stage=label,d=d,h=1-d,r2=1-v,s2=u,V=v,
            first_shell_residual=64*u-3*(1-v)**2))


def verify():
    for model,total in [('Return',8),('Bridge',13)]:
        t=json.loads(Path('native',model+'.json').read_text())['payload']['result']
        assert t['all_satisfied'] and len(t['judgments'])==total
    # Smallest witness among all one-site pairs of nonempty, equal-length zero-return words.
    witnesses=[]
    for length in range(1,4):
        words=[w for w in product(B,repeat=length) if sum(w)%2==0]
        witnesses.append([(x,y) for x in words for y in words if x<y and x[-1]!=y[-1]])
    assert witnesses[:2]==[[],[((0,0),(1,1))]]
    print("shortest pairs, lengths 1..3:",list(map(len,witnesses)))
    for menu, size in [([(1,1)],2),(gates,3)]:
        classes={tuple(g[a]*k for g in menu) for a,k in pairs}
        assert len(classes)==size
    # Minimal two-history weights 2,1. Independent replay leaks with probability 4/9.
    assert F(2,3)**2 + F(1,3)**2 == F(5,9)
    # Whole-history vs two-bin receiver. Keep, replay and renew with shared denominators.
    comparisons=0
    ops=['reuse','fresh','keep0','keep1','flip']
    for plan in product(ops,repeat=5):
        hist=[((k,),0,2-k) for k in B]
        bins={(k,0):(1,2-k) for k in B}
        for action in plan:
            nh=[]
            for h,y,w in hist:
                if action=='fresh':
                    for j in B: nh.append((h+(j,),y^j,w*(2-j)))
                elif action.startswith('keep'):
                    if y==int(action[-1]): nh.append((h,y,w))
                else: nh.append((h,y^(h[-1] if action=='reuse' else 1),w))
            hist=nh
            nxt={}
            for (j,y),(c,m) in bins.items():
                if action=='fresh': options=[(0,y,2),(1,1-y,1)]
                elif action in ('keep0','keep1'): options=[(j,y,1)] if action==f'keep{y}' else []
                else: options=[(j,y^j if action=='reuse' else 1-y,1)]
                for i,z,w in options:
                    a,b=nxt.get((i,z),(0,0))
                    nxt[i,z]=a+c,b+m*w
            bins=nxt
            for j,y in pairs:
                ms=[w for h,x,w in hist if (h[-1],x)==(j,y)]
                assert bins.get((j,y),(0,0))==(len(ms),sum(ms))
                comparisons+=1
    print("count/mass comparisons",comparisons)
    files={x:[] for x in ['histories','laws','kernels','time','geometry']}
    for name,w in laws.items(): calc(w,name,files)
    for w in product(range(6),repeat=4):
        if sum(w): calc(list(w),'',None)
    print("2x2 weight tables including zero cells",6**4-1)
    # Entire constant-margin family. Also serves as interactive data.
    files['sweep']=[]
    for i in range(97):
        z=F(i,288)
        v=16*(z-F(1,6))**2
        files['sweep'].append(dict(z=z,posterior=3*z,gap=z-F(1,6),V=v,U=F(8,9)-v,
            r2=1-v,cycle=F(9,8)*v))
    for k,rows in files.items(): save(k,rows)
    print((D/'laws.csv').read_text(),end='')
    # Non-involutive counterexample: product is not an adjoint square.
    # Koopman of a 3-bit cyclic shift on uniform bits sends X0 to X1, X2 then X0.
    s=list(product(B,repeat=3))
    assert [sum((-1)**(x[0]^x[t%3]) for x in s) for t in range(4)]==[8,0,0,8]
    # Selection fixed points for y' = g(y') k with k=1
    assert [sum(g[i]==i for i in B) for g in gates]==[1,2,0,1]
    print("history and intervention controls passed")


if __name__=='__main__':
    verify()
