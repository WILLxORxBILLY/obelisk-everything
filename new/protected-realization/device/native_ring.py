"""Exercise the original Rust word multiplication and comparison grammar."""
from model import *
import json,hashlib,subprocess
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
def run(n,src,bad=False):
    p=out/(n+'.obl')
    p.write_text('\n'.join(src)+'\n')
    r=subprocess.run([Path(sys.argv[1]).resolve(),'run',p],capture_output=True)
    if r.returncode!=(2 if bad else 0):raise ValueError((r.stdout[:200],r.stderr[:200]))
    o=json.loads(r.stdout);s=o['payload']
    assert o['sha256']==hashlib.sha256(json.dumps(s,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()
    assert s['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
    assert all(j['satisfied']!=bad for j in s['result']['judgments'])
    print(n,r.returncode,len(s['result']['judgments']),o['sha256'])
    return s['result']['values']
def names(q):return '['+','.join(f'g{x}' for x in q)+']'
base=['model Ring {','port '+names(E),'compare = '+str([[int(bool(x&e)) for e in E] for x in ROWS]),'}']
src=base+[f'word w{a} = word("{name(v).replace("Y","J")}")' for a,v in zip(E,axes)]
src+=['word w0 = word("IIII")']+[f'word w{i} = enact(w{i&-i},w{i&(i-1)})' for i in V if i and i not in E]
src+=[f'word m{a}v{i} = enact(w{a},w{i})' for a in [*E,7] for i in V]
vals=run('RingProducts',src)
for x in V:
    v,s=section(x)
    z=vals[f'w{x}']
    assert (z['x'],z['z'],z['phase'])==(f'{v&15:04b}'[::-1],f'{v>>4:04b}'[::-1],2*s),(x,z,v,s)
    for a in [*E,7]:
        m=vals[f'm{a}v{x}'];u=vals[f'w{a^x}']
        assert (m['x'],m['z'],m['phase'])==(u['x'],u['z'],(u['phase']+2*eta(a,x))%4)
# Build both columns of F from the observed signs relative to the native target words.
def f(a,x):return (vals[f'm{a}v{x}']['phase']^vals[f'w{x^a}']['phase'])>>1
g=base+[f'g{x} = produce(g{a},g{b})' for x,(a,b) in PARENTS.items()]+['g0 = other(g1,g1)']
g+=[f'g{x} = other(g{x&-x},g{x&(x-1)})' for x in V if x and x not in A]
g+=['case refs = '+names(V),'read h = compare(g1,refs)','read k = compare(g7,refs)',
    'read one = '+str([f(1,y) for y in V]),'read seven = '+str([f(7,T(1,y)) for y in V]),
    'read delta = other(change(h,one),change(k,seven))','read twice = '+str([Ppair(Ppair(y))>>8 for y in V]),
    'read after = '+str([Ppair(Ppair(y)&255)>>8 for y in V]),'read zero = '+str([0]*256)]
goals=['refute covers([h,k],delta)','prove covers([h,k,one,seven],delta)',
       'prove force(zero,0,other(twice,other(h,k)),0)',
       'prove force(zero,0,other(after,other(delta,twice)),0)','prove force([h,k],0,delta,0)']
v=run('PairSign',g+goals)
assert v['delta']==[Ppair(y)>>8 for y in V]
run('Wrong',g+[('refute' if t.startswith('prove') else 'prove')+' '+t.split(' ',1)[1] for t in goals],True)
