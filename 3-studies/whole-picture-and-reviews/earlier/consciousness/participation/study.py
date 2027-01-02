"""Exhaustive trajectories for deterministic control on the six-bit charge."""
from collections import Counter
from pathlib import Path
import sys, subprocess, json
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'execution'))
from verify import A,B,C,D,d,e,j,test,turn,name
assert __debug__
K=D^d
qs=dict(zip('ABCKe',(A,B,C,K,e)))
p=[test(x,j) for x in range(64)]
past=[test(x,j^e) for x in range(64)]
endpoints=set(range(32))-{d}
moves=[[(q,x^v) for q,v in qs.items() if test(x,v)] for x in range(64)]
assert all(turn(qs[q],x)==y and past[x]==past[y] and (p[x]!=p[y])==(q=='K') for x in range(64) for q,y in moves[x])

def paths(x,h,w):
    # A deterministic path ends its first pass at the first repeated state.
    # A silent turn would trap this state forever.
    if x in h:
        k=h.index(x)
        if 'e' in w[k:] and 'K' in w[k:]:
            yield h,w,k
        return
    for q,y in moves[x]:
        yield from paths(y,h+[x],w+q)

def record(h,k,n=13):
    v=''.join(str(p[x]) for x in h)
    return (v+v[k:]*n)[:n]

def trial(label,rows,expect):
    req={'tool':'recovery','input':{'records':[[int(c) for c in s] for s,b in rows],
                                    'targets':[b for s,b in rows]}}
    kit=here.parents[1]/'obelisk-local'/'obelisk'
    ans=json.loads(subprocess.run([kit,'run'],input=json.dumps(req),text=True,
                                  capture_output=True,check=True,cwd='/').stdout)
    assert ans['verdict']==expect
    print(label,ans['verdict'],ans['distinct_records'],'distinct records',ans['ambiguous_records'],'ambiguous')
    return dict(request=req,response=ans)

def run():
    count=Counter()
    clean=Counter()
    cycles=Counter()
    possible=[set() for _ in range(64)]
    for x in range(64):
        b=past[x]
        for h,w,k in paths(x,[],''):
            s=record(h,k)
            assert ('1111' in s)==(b==0)
            count[b]+=1
            if k==0 and x==min(h):cycles[b]+=1
            if x in endpoints:clean[b]+=1
            possible[x].add(s)
    print('Trajectories by old bit',sorted(count.items()),'of which recording starts',sorted(clean.items()))
    print('Directed cycles up to rotation',sorted(cycles.items()))
    evidence={}
    for tag,domain in [('all',range(64)),('recording',sorted(endpoints))]:
        for n in (12,13):
            rows=sorted(set((s[:n],past[x]) for x in domain for s in possible[x]))
            a,b=[{s for s,r in rows if r==u} for u in (0,1)]
            print(tag,n,'shared',sorted(a&b))
            if a&b:
                for val in (0,1):
                    s=min(a&b)
                    x=next(x for x in domain if past[x]==val and any(t.startswith(s) for t in possible[x]))
                    h,w,k=next((h,w,k) for h,w,k in paths(x,[],'') if record(h,k).startswith(s))
                    print(' witness',val,name(x),w[:k]+'('+w[k:]+')',record(h,k),h)
            evidence[tag+str(n)]=trial(tag+str(n),rows,'recovers' if n==13 else 'collision')
    for n in range(13,0,-1):
        same=[name(x) for x in range(1,16) if {s[:n] for s in possible[x]} & {s[:n] for s in possible[x+d]}]
        if same:
            print('Longest agreement of same-present twins',n,'from',same)
            break
    # Shared selector keyed only by the present charge and one phase bit.
    selector={}
    inputs=[]
    for start in (A,A^d):
        x=start
        bit=0
        word='BACeBeKCeAeK'
        log=[]
        seen=set()
        active=set()
        for q in word:
            assert (x,bit) not in seen
            seen.add((x,bit))
            assert selector.setdefault((x&15,bit),q)==q
            log.append(str(p[x]))
            if test(x,qs[q]): active.add(q)
            x=turn(qs[q],x)
            bit^=int(q=='e')
        assert (x,bit)==(start,0) and active==set(qs)
        inputs.append((''.join(log),past[x]))
    print('Autonomous selector on present and bit',selector,'cycles',inputs)
    evidence['extra_bit']=trial('extra_bit',inputs,'collision')
    # Each step can also be charge-changing if the selector reads the full charge.
    table={}
    active=[]
    for x0,w in [(A,'BACBKCeAeK'),(A^d,'BAeeKBCCAK')]:
        x=x0
        seen=set()
        log=''
        for q in w:
            log+=str(p[x])
            key=(x,int(x in seen))
            assert key not in table and test(x,qs[q])
            table[key]=q
            seen.add(x)
            x=turn(qs[q],x)
        assert x==x0 and set(w)==set(qs)
        active.append((log,past[x]))
    print('Fully active cycles',active)
    evidence['active']=trial('active',active,'collision')
    (here/'recovery.json').write_text(json.dumps(evidence,indent=2)+'\n')
if __name__=='__main__':run()
