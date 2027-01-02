"""Run the actual signed products first, then transport their signs into read goals."""
from aperture import *
import subprocess,hashlib
out=Path(sys.argv[2])
out.mkdir(exist_ok=True,parents=True)
def run(name,lines,bad=False):
    f=out/(name+'.obl')
    f.write_text('\n'.join(lines)+'\n')
    r=subprocess.run([Path(sys.argv[1]).resolve(),'run',f],capture_output=True)
    if r.returncode!=(2 if bad else 0):raise ValueError((r.stdout[:300],r.stderr[:300]))
    obj=json.loads(r.stdout)
    p=obj['payload']
    assert obj['sha256']==hashlib.sha256(json.dumps(p,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()
    assert p['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
    v=p['result']
    assert all(j['satisfied']!=bad for j in v['judgments'])
    print(name,'exit',r.returncode,'judgments',len(v['judgments']),obj['sha256'])
    return v['values']
def both(name,src,goals):
    v=run(name,src+goals)
    run(name+'Wrong',src+[('refute' if l.startswith('prove') else 'prove')+' '+l.split(' ',1)[1] for l in goals],True)
    return v
def names(q):return '['+','.join(f'g{i}' for i in q)+']'
base=['model Exposure {','port '+names(E),'compare = '+str([[int(bool(r&e)) for e in E] for r in ROWS]),'}']
for x,(a,b) in PARENTS.items():base.append(f'g{x} = produce(g{a},g{b})')
base.append('g0 = other(g1,g1)')
def word(i):
    x,z=xz(i)
    return ''.join('IXZJ'[((x>>j)&1)+2*((z>>j)&1)] for j in range(4))
s=base[:4]+[f'word w{i} = word("{word(i)}")' for i in [0,*E]]
s+=[f'word w{i} = enact(w{i&-i},w{i&(i-1)})' for i in V if i and i not in E]
s+=[f'word m{a}v{i} = enact(w{a},w{i})' for a in E for i in V]
v=run('Products',s)
sign={}
for a in E:
    for i in V:
        m=v[f'm{a}v{i}']
        r=v[f'w{a^i}']
        assert (m['x'],m['z'])==(r['x'],r['z'])
        sign[a,i]=((m['phase']-r['phase'])%4)//2
        assert (m['phase']-r['phase'])%4==2*eta(a,i)
src=base[:]
goals=[]
for n,a in enumerate(E):
    b=next(z for z in E if B(a,z))
    c=[0,a,b,a^b]*2
    src+=[f'case p{a} = '+names(c),f'read h{a} = compare(g{a},p{a})',
          f'read u{a} = compare(g{ROWS[n]},p{a})',f'read s{a} = '+str([0]*4+[1]*4),
          f'read r{a} = '+str([sign[a,i] for i in c]),f'read z{a} = other(s{a},change(h{a},r{a}))',
          f'read t{a} = other(z{a},change(h{a},'+('h'+str(a) if eta(a,b) else f'other(h{a},h{a})')+'))',
          f'read q{a} = other(s{a},change(u{a},h{a}))']
    goals+=[f'prove force(other(t{a},q{a}),0,h{a},"free")',f'prove covers([u{a},h{a},s{a}],t{a})',
        f'refute covers([u{a},h{a}],t{a})',f'prove force(h{a},0,other(t{a},s{a}),0)']
# Tie equality directly to a constant on the entire case.
src+=['read zero = '+str([0]*8)]
goals+=[f'prove force(zero,0,other(t{a},q{a}),0)' for a in E]
v=both('Square',src,goals)
for a in E:assert v[f't{a}']==[0,0,0,1,1,1,1,0]
# Minimal repair for distinguishing the two odd weight classes.
rows=[x for x in range(16) if parity(x)]
src=base[:4]+[f'read r{i} = '+str([(x>>i)&1 for x in rows]) for i in range(4)]
src+=['read xx = other(r0,r2)','read yy = other(r1,r2)',
      'read grade = other(r2,change(xx,yy))','read three = '+str([int(x.bit_count()==3) for x in rows]),
      'read zero = '+str([0]*8)]
v=both('Factory',src,['prove force(zero,0,other(grade,three),0)','refute covers([xx,yy],three)',
    'prove covers([xx,yy,r2],three)','prove force([xx,yy],0,three,"free")'])
assert v['grade']==v['three']
