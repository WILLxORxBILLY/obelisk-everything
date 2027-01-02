"""Closed panel schedules using two prepared update directions. Python 3.10+."""
from synthesis import dot,turn,pack,OLD,encode
from itertools import product
import json

def assignment(eq):
    piv={}
    for m,t in eq:
        while m:
            i=m.bit_length()-1
            if i not in piv:
                piv[i]=(m,t)
                break
            x,y=piv[i]
            m,t=m^x,t^y
        if not m and t:return None
    x=0
    for i,(m,t) in sorted(piv.items()):
        x|=(dot(m,x)^t)<<i
    return x

def mask(bits):
    return sum(1<<i for i in bits)

def path(b):
    # Read the initial mask first if it is in the demand. Reindex to OLD on emission.
    if b==63:return [63,1,2,4,8,16,32,27,14,45,48,63]
    return [b]+[a for a in OLD if a!=b]+[b]

def project(d,x):
    return pack(dot(a,x) for a in d)

def make(b,n=6):
    a=path(b)
    d=[x^y for x,y in zip(a,a[1:])]
    tries=0
    for w in range(1,1<<n):
        if not dot(w,b):continue
        for z in range(1,1<<n):
            if dot(z,b):continue
            tries+=1
            eq=[(mask(i for i,e in enumerate(d) if e>>j&1),0) for j in range(n)]
            for j,y in enumerate(a[1:]):
                test=(z*dot(y,w))^(w*dot(y,z))
                eq.append((project(d[:j+1],test),1^dot(y,w)))
            t=assignment(eq)
            if t is None:continue
            mat=[1<<j for j in range(n)]
            ops=[]
            for i,delta in enumerate(d):
                v=w^(z*((t>>i)&1))
                u=assignment((col,(delta>>j)&1) for j,col in enumerate(mat))
                assert dot(u,v)==0
                ops.append((u,v))
                mat=[x^(v*((delta>>j)&1)) for j,x in enumerate(mat)]
            assert mat==[1<<j for j in range(n)]
            return dict(sensor=b,masks=a,w=w,z=z,prefix_trials=tries,choices=t,ops=ops)
    raise ValueError("No two-direction lift in this order")

def simulate(plan,s,skip=-1):
    x=(0,s)
    hist=[x]
    for j,(u,v) in enumerate(plan['ops']):
        for l,g in enumerate(((u,0),(u,v))):
            if skip!=2*j+l:x=turn(g,x)
        hist.append(x)
    out={a:dot(plan['sensor'],y) for a,(_,y) in zip(plan['masks'][:-1],hist)}
    return hist,pack(out[a] for a in OLD)

def audit(b):
    plan=make(b)
    dec={}
    for s in range(64):
        hist,y=simulate(plan,s)
        assert all(not x[0] for x in hist) and hist[-1]==(0,s) and y==encode(s,OLD)
        for j in range(-1,10):
            key=y^(1<<j if j>=0 else 0)
            assert key not in dec
            dec[key]=s
    skipped=broken=leak=wrong=undetected=0
    witness=None
    for s,i in product(range(64),range(2*len(plan['ops']))):
        h,t=simulate(plan,s,i)
        skipped+=1
        bad=h[-1]!=(0,s)
        broken+=bad
        leak+=any(x for x,y in h)
        if t in dec and dec[t]!=s:
            wrong+=1
            if encode(dec[t],OLD)==t:
                undetected+=1
            if witness is None:witness=dict(input=s,skip=i,final=h[-1],answer=t,decoded=dec[t])
    assert broken==leak==skipped//2
    plan.update(turns=2*len(plan['ops']),correct=len(dec),skipped_cases=skipped,
                lost_return=broken,nonzero_dual=leak,wrong_if_read_while_dirty=wrong,
                valid_wrong_word=undetected,witness=witness)
    return plan

CHECKS={2:[6,8,18,32],63:[2,4,9,33]}

def actors(plan):
    return [a for u,v in plan['ops'] for a in ((u,0),(u,v))]

def effects(plan):
    word=actors(plan)
    ans=[]
    for j,g in enumerate(word):
        e=g
        for a in word[j+1:]:e=turn(a,e)
        ans.append(e)
    return [(0,0)]+ans


def certify(b):
    plan=audit(b)
    rows=CHECKS[b]
    E=effects(plan)
    tags={}
    for i,(a,c) in enumerate(zip(plan['masks'],plan['masks'][1:])):
        d=a^c
        tag=project(rows,d)
        assert tag and tag not in tags
        tags[tag]=i
        assert { (u,dot(a,v)) for u,v in E[2*i+1:2*i+3]}=={(d,0),(d,1)}
    patches=[0]
    for j in range(plan['turns']):
        g=actors(plan)[j]
        patch=0
        for k,op in enumerate(actors(plan)):
            if k>j:g=turn(op,g)
            if k>=j and k%2 and k//2+1<len(plan['ops']):
                m=plan['masks'][k//2+1]
                patch|=dot(b,g[1])<<OLD.index(m)
        patches.append(patch)
    for j in range(-1,plan['turns']):
        for s in range(64):
            h,c=simulate(plan,s,j)
            x,y=h[-1]
            label=project(rows,x)
            idx=0
            if label:
                i=tags[label]
                a=plan['masks'][i]
                split=dot(b,h[i][1])^dot(a,y)
                idx=1+2*i+(split^dot(a,E[1+2*i][1]))
            assert idx==(j+1 if x else 0)
            assert turn(E[idx],(x,y))==(0,s)
            assert c^patches[idx]==encode(s,OLD)
    plan.update(rows=rows,effects=E,patches=patches)
    return plan

if __name__=='__main__':print(json.dumps([certify(b) for b in CHECKS],indent=2))
