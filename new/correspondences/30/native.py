"""Generate two circuits from the pinned finite target. The only case inputs are profiles."""
from pathlib import Path
import runpy,sys,os,subprocess as sp,json,tempfile
from itertools import combinations
globals().update({k:v for k,v in runpy.run_path('frame.py').items()if not k.startswith('_')})
out=[]
def emit(s):out.append(s)
def start():
    out.clear()
    emit('model Frame { port [x,y,z,a,b,c] compare = [8,16,32,1,2,4] }')
    for i in range(1,64):
        ps=[p for k,p in enumerate('xyzabc')if i>>k&1]
        s=ps[0]
        for p in ps[1:]:s='other('+s+','+p+')'
        emit(f'q{i} = '+s)
def arr(v):return '['+','.join(map(str,v))+']'
def ref(name,v):emit('read '+name+' = '+arr(v))
def write(f):
    data='\n'.join(out)+'\n'
    if '--write' in sys.argv:Path(f).write_text(data)
    else:assert Path(f).read_text()==data
def step(w,more=False):
    x='q13'
    for p in w*(2 if more else 1):x=f'turn(q{p},{x})'
    return x
start()
for case,code in [('outward',[step(p) for p,_,_ in rows]),('back',[step(p,True) for p,_,_ in rows]),('plain',['q13']*168)]:
    emit('case '+case+' = '+arr(code))
emit('read first = compare(q13,outward)')
emit('read second = compare(q51,outward)')
emit('read answer = change(first,second)')
ref('gold',[T[j] for _,j,_ in rows])
ref('zero',[0]*168)
emit('refute covers([first],gold)')
emit('refute covers([second],gold)')
emit('prove covers([first,second],gold)')
emit('read error = other(answer,gold)')
emit('prove force(zero,0,error,0)')
for k in [1,2,4,8,16,32]:
    emit(f'read check{k} = other(compare(q{k},back),compare(q{k},plain))')
    emit(f'prove force(zero,0,check{k},0)')
write('Echo.obl')

# Fixed bank of three comparisons for each anonymous slot. Interpolate all six
# answer bits and the literal tag over the attained 9-bit signatures only.
def code(p):return sum(dot(m,x)<<(3*i+j)for i,x in enumerate(p)for j,m in enumerate([2,5,41]))
keys=[code(p)for p,_,_ in rows]
assert len(set(keys))==168
start()
for i in range(3):
    emit('case slot'+str(i)+' = '+arr(['q'+str(p[i])for p,_,_ in rows]))
    for j,m in enumerate([2,5,41]):
        emit(f'read r{3*i+j} = compare(q{dual(m)},slot{i})')
ref('one',[1]*168)
ref('zero',[0]*168)
basis={}
for k in range(10):
    for sel in combinations(range(9),k):
        m=sum(1<<j for j in sel)
        v=sum(int(x&m==m)<<i for i,x in enumerate(keys))
        rep=1<<m
        while v:
            i=v.bit_length()-1
            if i not in basis:
                basis[i]=v,rep;break
            b0,c0=basis[i];v^=b0;rep^=c0
    if len(basis)==168:break
names={0:'one',**{1<<i:'r'+str(i) for i in range(9)}}
def mon(m):
    if m not in names:
        h=m&-m
        emit(f'read t{m} = change({mon(h)},{mon(m^h)})')
        names[m]='t'+str(m)
    return names[m]
xors=0
for j in range(7):
    goal=[T[z] if j==6 else (c[j//2]>>(j%2))&1 for _,z,c in rows]
    v=sum(a<<i for i,a in enumerate(goal));rep=0
    while v:
        b0,c0=basis[v.bit_length()-1];v^=b0;rep^=c0
    terms=[mon(m)for m in range(512) if rep>>m&1]
    while len(terms)>1:
        f=terms.pop();g=terms.pop()
        emit(f'read h{xors} = other({f},{g})')
        terms.insert(0,'h'+str(xors));xors+=1
    ref('gold'+str(j),goal)
    emit(f'read error{j} = other({terms[0]},gold{j})')
    emit(f'prove force(zero,0,error{j},0)')
emit('refute covers([r0,r1,r2],gold0)')
emit('prove covers([r0,r1,r2,r3,r4,r5,r6,r7,r8],gold0)')
print('bank comparisons 9, shared changes',len(names)-10,'xor gates',xors,'excluding test harness')
write('Receive.obl')
s=Path('Echo.lean').read_text()
assert s.split('theorem checked : (\n')[1].split(') = true')[0]==' &&\n'.join('    test '+' '.join(str(L[i])for i in e)+' '+('true' if T[j] else 'false')for j,e in enumerate(E))
if '--native' in sys.argv:
    def run(path,exitcode):
        r=sp.run([os.environ['OBELISK'],'run',str(path)],capture_output=True)
        assert r.returncode==exitcode,r.stderr[:240]
        return json.loads(r.stdout)['payload']['result']
    for f,x,y in [('Echo.obl','change(first,second)','change(first,first)'),('Receive.obl','compare(q16,slot0)','compare(q40,slot0)')]:
        p=Path(f)
        data=run(p,0)
        assert data['all_satisfied']
        with tempfile.TemporaryDirectory()as t:
            b=Path(t,'bad.obl')
            b.write_text(p.read_text().replace(x,y))
            bad=run(b,2)
            assert not bad['all_satisfied']
        print(f,len(data['judgments']),'passed, mutation rejected at',[j['index']for j in bad['judgments']if not j['satisfied']])
