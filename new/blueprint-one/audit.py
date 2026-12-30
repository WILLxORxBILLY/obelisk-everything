"""Check saved allocation bounds with integer arithmetic, without an LP solver."""
from pathlib import Path
from math import gcd
import json
from copy import deepcopy
from itertools import chain
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"blueprint-binary"))
from spectral import solve,verify

HERE=Path(__file__).resolve().parent
DATA=HERE/'evidence'


def check_lp(n, rows, lp):
    c=list(map(int,lp["numerators"]))
    w=list(map(int,lp["prices"]))
    d=int(lp["den"])
    assert len(c)==n and min(c)>=d>0
    a=[0]*n
    for (_,i,s),price in zip(rows,w,strict=True):
        assert price>=0
        assert 2*c[i]>=sum(c[j] for j in s)
        a[i]+=2*price
        for j in s:
            a[j]-=price
    assert max(a)<=d and sum(c)-n*d==-sum(a)
    return c,d


def audit(rec):
    g=rec["graph"]
    n=g['states']
    rows=g['rows']
    a=rec['allocation']
    ev=a['evidence']
    c,d=check_lp(n,rows,ev['lp'])
    active=set(range(n))
    sinks=[]
    used=set()
    for letter,i,s in rows:
        assert letter in (0,1) and i in active and s
        for j in s:
            assert j in active and (letter,j) not in used
            used.add((letter,j))
    for info in ev['sinks']:
        ids=info['s']
        assert ids==sorted(set(ids)) and set(ids)<=active
        active-=set(ids)
        p=dict(zip(ids,map(int,info['primitive']),strict=True))
        assert gcd(*p.values())==1 and min(p.values())>=1
        internal=[(i,s) for _,i,s in rows if any(j in p for j in s)]
        assert sorted(i for i,s in internal)==ids
        assert sorted(chain.from_iterable(s for i,s in internal))==sorted(2*ids)
        assert all(2*p[i]==sum(p[j] for j in s) for i,s in internal)
        for u in ids:
            reach={u}
            for _ in ids:
                reach|={i for i,s in internal if reach.intersection(s)}
            assert reach==set(ids)
        sinks.append(p)

    def extend(x):
        for p in sinks:
            k=1
            for _,i,s in rows:
                if i in p and not set(s).intersection(p):
                    k=max(k,-(-sum(x[j] for j in s)//(2*p[i])))
            for i,b in p.items():
                x[i]=k*b
        return x

    def bad(x):
        return [j for j,(_,i,s) in enumerate(rows) if sum(x[t] for t in s)>2*x[i]]
    lo=extend([-(-x//d) for x in c])
    upper=lo[:] if not bad(lo) else [x//d for x in c]
    marked=set()
    for step in ev["steps"]:
        assert step["add"]==[j for j in bad(upper) if rows[j][1] in active]
        assert step["add"] and not marked.intersection(step["add"])
        marked.update(step["add"])
        copies=[(j,i,s+([n] if j in marked else [])) for j,(_,i,s) in enumerate(rows) if i in active]
        v,q=check_lp(n+1,copies,step['lp'])
        upper=[x//q for x in v[:-1]]
    extend(upper)
    assert not bad(upper)
    if 'refinement' in ev:
        ref=ev['refinement']
        assert list(map(int,ref['initial_lower']))==lo
        rounds=int(ref['rounds'])
        assert rounds>=0
        for _ in range(rounds):
            nxt=lo[:]
            for _,i,s in rows:
                nxt[i]=max(nxt[i],(sum(lo[t] for t in s)+1)//2)
            assert nxt!=lo
            lo=nxt
        if not bad(lo):
            upper=lo[:]
        assert ref['precision']*(bits(upper)-bits(lo))<=bits(lo)
    t=len(active)
    h=len({rows[j][1] for j in marked})
    assert a["transient"]==t and ev["guarded_targets"]==h
    assert int(a["factor"])==1+sum(min(k,h) for k in range(1,t+1))
    assert list(map(int,a["upper"]))==upper and list(map(int,a["lower"]))==lo
    assert all(l<=u<=int(a['factor'])*l for l,u in zip(lo,upper,strict=True))
    assert int(a['sum'])==sum(upper) and a['exact']==(lo==upper)
    assert (a["lower_bits"],a["live_bits"])==(bits(lo),bits(upper))
    return (sum(lo),sum(upper),bits(upper)-bits(lo))


def bits(x):
    return (sum(x)-1).bit_length()


def main():
    for name in ('example','precision'):
        src=json.loads((HERE/(name+'.json')).read_text())
        rec=json.loads((DATA/(name+'.json')).read_text())
        assert rec['graph']=={k:src[k] for k in ('states','rows')}
        print(name,audit(rec))
    for line in (DATA/'allocations.jsonl').read_text().splitlines():
        rec=json.loads(line)
        print(rec['name'],audit(rec))
        wrong=deepcopy(rec)
        wrong['allocation']['upper'][0]='0'
        try:
            audit(wrong)
        except AssertionError:
            pass
        else:
            raise AssertionError("invalid capacity accepted")
    print("Four modified upper vectors rejected")
    for row in json.loads((DATA/'compose.json').read_text())['joint_controller']:
        ans=solve(row['graph'],2)
        verify(ans)
        c=ans['certificate']
        assert c['lambda_interval']==['1','1']
        assert c['d']==int(row['name']=='full_starts')
        assert row['least_radix']==2+c['d']
        print(row['name'], 'lambda=1 d='+str(c['d']), 'least radix',row['least_radix'])
        if c['d']==0:
            audit(dict(graph=row['graph'],allocation=row['radix_two']))


if __name__=='__main__':
    main()
