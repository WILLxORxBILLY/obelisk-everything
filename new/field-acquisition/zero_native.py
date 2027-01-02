"""Literal clean tours and F11 circuits with a controller fed only sensor answers."""
from sensor_only import *
from zero import compile_tour
from field_replay import replay, Program, add
from pathlib import Path

replay.OUTPUT=Path('zero-native')
replay.OUTPUT.mkdir(exist_ok=True)
def clean(plan,name):
    n=plan['n']
    b=plan['sensor']
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    p=Program(1<<n)
    p.lines[0]='model Tour {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def prof(u,v):return add([x for j,x in enumerate(ports) if (u|(v<<n))>>j&1])
    states=[prof(0,s) for s in range(1<<n)]
    for i,r in enumerate(plan['masks']):
        if i:
            u,v=plan['ops'][i-1]
            p.lines.extend([f'p{i} = '+prof(u,0),f'q{i} = '+prof(u,v)])
            for s,old in enumerate(states):
                y=f'x{i}n{s}'
                p.lines.append(f'{y} = turn(q{i},turn(p{i},{old}))')
                states[s]=y
        p.lines.append(f'case r{i} = ['+','.join(states)+']')
        now=[p.put(f'compare({x},r{i})',0) for x in ports]
        if not i:base=now[:n]
        for x in now[n:]:p.assert0(x)
        got=p.parity([x for j,x in enumerate(now[:n]) if b>>j&1])
        want=p.parity([x for j,x in enumerate(base) if r>>j&1])
        p.assert0(p.xor(got,want))
    for x,y in zip(now,base):p.assert0(p.xor(x,y))
    p.save(name)
    st=replay.stats[name]
    st['Boolean_depth_after_compare']=st.pop('depth')
    st['literal_turns']=len(states)*plan['turns']
    st['other_occurrences']=st.pop('others')

def monitor(b):
    plan=certify(b)
    base=actors(plan)
    q=len(base)//2
    ops=base+[(0,v) for v in shifts(b)]
    L=len(ops)
    cases=list(product(range(64),range(-1,L+q+len(PROBES[b]))))
    p=Program(len(cases))
    state=p.inputs([s for s,j in cases],6)
    def lin(xs,r):return p.parity([x for i,x in enumerate(xs) if r>>i&1])
    def readout(z,k):
        return p.xor(lin(z[6:],b),p.read([int(j==L+k) for _,j in cases]))
    def dynamic(g,z):
        c=p.parity([p.mul(x,g[(j+6)%12]) for j,x in enumerate(z)])
        return [p.xor(x,p.mul(c,y)) for x,y in zip(z,g)]
    def select(keys,patterns,n):
        return [p.parity([s for s,w in zip(keys,patterns) if w>>j&1]) for j in range(n)]
    z=[p.z]*6+state
    seen=[]
    for i,(u,v) in enumerate(ops):
        if i>=len(base) or i%2==0:seen.append(readout(z,len(seen)))
        enable=p.read([int(i!=j) for _,j in cases])
        c=p.mul(lin(z,v|(u<<6)),enable)
        z=[p.xor(x,c) if (u|(v<<6))>>k&1 else x for k,x in enumerate(z)]
    seen.append(readout(z,len(seen)))
    # Controller knows the public schedule and observations. Fault wires end above.
    code=[p.xor(w,seen[q]) for w in seen[q:]]
    tags=table(plan)
    pair=[p.eq(code,k) for k in tags]
    v=b&-b
    pre=plan['masks'][:-1]
    split=select(pair,[(a^b)|(v<<6) for a in pre],12)
    z=dynamic(split,z)
    measured=lin(z[6:],b)
    z=dynamic(split,z)
    before=p.parity([p.mul(x,y) for x,y in zip(pair,seen[:q])])
    bit=p.xor(measured,before)
    keys=[]
    gs=[]
    for j,(d,w) in enumerate(plan['effects'][1:]):
        w^=offset(b,d)
        gs.append(d|(w<<6))
        residual=dot(v,d)^dot(pre[j//2],w)
        keys.append(p.mul(pair[j//2],bit if residual else p.xor(bit,p.o)))
    z=dynamic(select(keys,gs,12),z)
    patch=select(keys,plan['patches'][1:],10)
    raw=[p.xor(seen[pre.index(a)],w) for w,a in zip(patch,OLD)]
    columns=[pack(a>>i&1 for a in OLD[6:]) for i in range(6)]+[1,2,4,8]
    syndrome=[p.parity([x for x,c in zip(raw,columns) if c>>i&1]) for i in range(4)]
    recovered=[p.xor(x,p.eq(syndrome,c)) for x,c in zip(raw,columns[:6])]
    for x,y in zip(z+recovered,[p.z]*6+state+state):p.assert0(p.xor(x,y))
    p.lines.append('refute force('+p.z+',0,'+p.parity(pair)+',0)')
    p.save('Sensor'+str(b))

samples={'RankTwo':(2,1,[1,2,3]),'Plane':(3,1,list(range(1,8))),
         'Dense':(4,1,list(range(1,16))),'Historical':(6,2,OLD),'Dyadic':(6,63,OLD)}
plans={k:compile_tour(*v) for k,v in samples.items()}
Path('zero.json').write_text(json.dumps(plans,indent=2)+'\n')
for k,v in plans.items():clean(v,'Zero'+k)
for b in PROBES:monitor(b)
Path('zero-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
