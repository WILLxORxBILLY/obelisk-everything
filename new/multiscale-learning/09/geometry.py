"""Incidence, the service trace, protection and loss. All distances counted exactly."""
import json,subprocess
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
from pathlib import Path
edges=list(combinations(range(4),2))+[(0,3),(1,2)]
centers={0:'E',2:'P0',3:'P1',4:'F00',5:'F11',6:'F01',7:'F10'}
def marks(m):return [0,m&1,m>>1&1,m>>2&1]
def read(m,pairs=edges):
    a=marks(m)
    return sum((a[i]^a[j])<<k for k,(i,j) in enumerate(pairs))
def dist(a,b):return (a^b).bit_count()
def decode(w):
    hits=[m for m in centers if dist(read(m),w)<=1]
    assert len(hits)<=1
    return hits[0] if hits else None
def masks():
    best=[]
    for l in range(9):
        score=-1;winners=[]
        for p in combinations_with_replacement(edges[:6],l):
            gap=min(read(m,p).bit_count() for m in range(1,8))
            if gap>score:score=gap;winners=[]
            if gap==score:winners.append(p)
        best.append([score,len(winners)])
    return best,winners
def minimal_views():
    result=[]
    for k in range(9):
        worst=7;gap=9
        for cols in combinations(range(8),k):
            mask=sum(1<<i for i in cols)
            size=max(Counter(read(m)&mask for m in centers).values())
            if size<worst:worst=size;gap=9
            if size==worst:gap=min(gap,sum(1 for a,b in combinations(centers,2) if not ((read(a)^read(b))&mask)))
        result.append([worst,gap])
    return result
def apply(m,x,y,t):
    return 4+(m&1)+2*t if m in (2,3) else 2+x*y
def check():
    best,winners=masks()
    assert sorted(edges) in [list(p) for p in winners] and len(winners)==6
    counts=Counter()
    for m in centers:
        for z in range(256):
            if z.bit_count()<=2:
                counts[z.bit_count()]+=1
                assert decode(read(m)^z)==(m if z.bit_count()<=1 else None)
    triple=next((m,z,decode(read(m)^z)) for m in centers for z in range(256)
                if z.bit_count()==3 and decode(read(m)^z)!=None)
    wrong=sum(decode(w)!=None for w in range(256))
    assert wrong==63
    for i in range(8):
        a,b=next((a,b) for a,b in combinations(centers,2) if dist(read(a),read(b))==4 and (read(a)^read(b))>>i&1)
    # Reader equivalence, including all admitted one-step continuations.
    for m in centers:
        for x,y,t in product(range(2),repeat=3):
            v=apply(m,x,y,t)
            assert decode(read(v))==v
            if m in (2,3):
                n=m&1;d=read(v)>>3&1
                assert d==n^t and d^n==t
    return dict(columns=edges,code={s:read(m) for m,s in centers.items()},best=best,winners=winners,
        small_views=minimal_views(),protection=dict(counts),triple_alias=triple,rejected=256-wrong)

def replay():
    src=Path('Lift.obl').read_text().split('read unit')[0].splitlines()
    vals=json.loads(subprocess.check_output(['obelisk-lang','run','Lift.obl']))['payload']['result']['values']
    first=src[:4]
    # Keep only the DD turns before the next native word.
    names=[l.split()[0] for l in src[4:] if ' = compare(' in l][:40]
    first+=src[4:next(i for i,l in enumerate(src) if l.startswith(names[-1]+' = '))+1]
    checks=['read unit = [1]']
    def plus(a,b):
        v='a'+str(len(first))
        first.append(f'{v} = other({a},{b})')
        return v
    def check(a,v):
        k='r'+str(len(checks))
        checks.extend([f'read {k} = [{a}]',f'prove force(unit,1,{k},{v})'])
    for j in range(8):
        x,y,t,d,r=names[5*j:5*j+5]
        assert [vals[k] for k in (x,y,t)]==list(map(int,f'{j:03b}'))
        n=plus(t,d)
        check(n,vals[x]*vals[y])
        # F uses the actual post-DD value. P has R=1 even when the target is 0.
        for h in (0,1):
            z=[0,n,r if h else 1,h]
            m=vals[x]*vals[y]+2*(vals[t] if h else 1)+4*h
            for k,(i,l) in enumerate(edges):
                c=plus(z[i],z[l])
                check(c,read(m)>>k&1)
                if k==3 and h:
                    check(plus(d,c),0)
                    check(plus(n,c),vals[t])
    # The inverse parity checks run on every byte, including non-codewords.
    for w in range(256):
        for mask in [11,21,38,68,136]:
            v=0
            for i in range(8):
                if mask>>i&1:v=plus(v,w>>i&1)
            check(v,(mask&w).bit_count()%2)
    checks.append('refute force(unit,1,r1,1)')
    p=Path('Edges.obl')
    p.write_text('\n'.join(first+checks)+'\n')
    res=json.loads(subprocess.check_output(['obelisk-lang','run',p]))['payload']['result']
    assert res['all_satisfied'] and len(res['judgments'])==len(checks)//2
    return len(res['judgments'])
if __name__=='__main__':print(json.dumps(dict(**check(),judgments=replay()),indent=2))
