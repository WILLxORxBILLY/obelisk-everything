"""Drive the archived parser, checker and evaluator. No new dictionary words."""
from bank import *
import hashlib, subprocess, json, sys
from pathlib import Path
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
out.mkdir(parents=True,exist_ok=True)
digest=hashlib.sha256()
def run(name,lines,bad=False):
    f=out/(name+'.obl')
    f.write_text('\n'.join(lines)+'\n')
    proc=subprocess.run([exe,'run',f],stdout=subprocess.PIPE)
    assert proc.returncode==(2 if bad else 0),name
    data=json.loads(proc.stdout)
    payload=data['payload']
    packed=json.dumps(payload,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
    assert hashlib.sha256(packed).hexdigest()==data['sha256']
    assert hashlib.sha256(f.read_bytes()).hexdigest()==payload['input']['source_sha256']
    digest.update(packed)
    r=payload['result']
    assert r['all_satisfied']!=bad and all(j['satisfied']!=bad for j in r['judgments'])
    return r['values']
def names(xs): return '['+','.join('g'+str(x) for x in xs)+']'
mat=[[int(bool(r&j)) for j in E] for r in ROWS]
base=['model Protection {','port '+names(E),'compare = '+str(mat),'}']
live=set(E)
seen=set()
for n in [20,68,120,120]:
    trials=list(combinations(sorted(live),2))
    trials=[p for p in trials if p not in seen]
    seen.update(trials)
    v=run('wave'+str(len(live)),base+[f'u{a}x{x} = produce(g{a},g{x})' for a,x in trials])
    for a,x in trials:
        y=v[f'u{a}x{x}']['coord']
        assert y==(a^x if B(a,x) else 0)
        if y and y not in live:
            assert PARENTS[y]==(a,x)
            live.add(y)
            base.append(f'g{y} = produce(g{a},g{x})')
    assert len(live)==n
assert sorted(live)==A and len(seen)==7140
base+=['g0 = other(g1,g1)']
base+=[f'g{x} = other(g{x&-x},g{x&(x-1)})' for x in V if x and x not in live]
probes=base+['case bank = '+names(V)]+[f'read h{a} = compare(g{a},bank)' for a in V]
acts='['+','.join(f'turn(g{a})' for a in A)+']'
goals=[f'refute reuse(bank,h1,{acts})',f'prove reversible(bank,closed,h1,{acts})',
       'refute covers(h1,h2)','prove force(h1,0,h2,"free")']
def both(name,src,goals):
    vals=run(name,src+goals)
    run(name+'Wrong',src+[('refute' if g.startswith('prove') else 'prove')+' '+g.split(' ',1)[1] for g in goals],True)
    return vals
v=both('Closure',probes+[f'closed = compile(bank,h1,{acts})'],goals)
assert v['closed']['class_of']==list(V)
for a,row in zip(A,v['closed']['transitions'],strict=True):
    assert row==[T(a,x) for x in V]
for a in V: assert v[f'h{a}']==[B(a,x) for x in V]
def word(x,z,n):
    return ''.join('IXZJ'[((x>>i)&1)+2*((z>>i)&1)] for i in range(n))
axes=[f'word w{i} = word("{word(*xz(i),4)}")' for i in E]
words=base[:4]+axes+['word w0 = word("IIII")']+[
    f'word w{x} = enact(w{x&-x},w{x&(x-1)})' for x in V if x and x not in E]
for i in range(0,120,12):
    block=A[i:i+12]
    v=run('Products'+str(i),words+[f'word m{a}v{x} = enact(w{a},w{x})' for a in block for x in V])
    for x in V:
        assert v[f'w{x}']['phase']==2*phase(x)
        for a in block:
            m=v[f'm{a}v{x}']
            z=v[f'w{a^x}']
            assert (m['x'],m['z'])==(z['x'],z['z'])
            assert m['phase']==(z['phase']+2*eta(a,x))%4
# Seven nonzero reports. Actual signed words yield the syndrome by reversing order.
H=[sum(parity(i&j)<<(j-1) for j in range(1,8)) for i in [1,2,4]]
checks=[(w,0) for w in H]+[(0,w) for w in H]
faults=[(0,0)]+[(x<<i,z<<i) for i in range(7) for x,z in [(1,0),(0,1),(1,1)]]
src=base[:4]+[f'word d{i} = word("{word(x,z,7)}")' for i,(x,z) in enumerate(checks+faults)]
for i in range(6):
    for j in range(6,28):
        src.extend([f'word m{i}v{j} = enact(d{i},d{j})',f'word m{j}v{i} = enact(d{j},d{i})'])
v=run('Syndrome',src)
synd=[[v[f'm{i}v{j}']['sign']^v[f'm{j}v{i}']['sign'] for j in range(6,28)] for i in range(6)]
assert len(set(zip(*synd)))==22
for j,(x,z) in enumerate(faults):
    assert [s[j] for s in synd]==[parity(z&r) for r in H]+[parity(x&r) for r in H]
src=base[:4]+[f'read s{i} = {s}' for i,s in enumerate(synd)]+['read err = '+str([0]+[1]*21)]
both('Repair',src,['prove covers([s0,s1,s2,s3,s4,s5],err)','refute covers([s0,s1,s2],err)',
                    'prove force([s0,s1,s2],0,err,"free")'])
# The marker y=1+2t+6e gives t by comparing to 1. Retain all 480 cases.
records=base+['case inputs = '+names(g&255 for g in CTRL),
    'case markers = '+names(1^(2*(g>>8&1))^(6*(g>>9)) for g in CTRL),
    'read hit = change(compare(g1,inputs),compare(g7,inputs))',
    'read marker = compare(g1,markers)',
    'read delta = '+str([((g^K(g))>>9)^(joint(g)*B(32,g&255)) for g in CTRL])]
res=both('Contact',records,['refute covers(hit,delta)','prove force(hit,1,delta,"free")',
    'prove force(hit,0,delta,0)','prove derive([hit,marker],delta)',
    'prove force(hit,1,other(delta,change(hit,marker)),0)'])
assert res['delta']==[joint(g)*(g>>8&1) for g in CTRL]
assert (out/'Repair.obl').read_bytes()==Path(__file__).with_name('SyndromeRepair.obl').read_bytes()
print('native production 7140, comparisons 65536, transitions and signed 4-site products 30720 each')
print('native 7-site syndrome words 264, 22 distinct, 12 judgments + 12 inversions; payload digest',digest.hexdigest())
