from carry import *
from field_replay import Program, replay, add
from pathlib import Path
replay.OUTPUT=Path("carry-native")
replay.OUTPUT.mkdir(exist_ok=True)

def clean(plan):
    b=plan['sensor']
    ports=[f'{side}{i}' for side in 'ab' for i in range(6)]
    matrix=[[int(abs(i-j)==6) for j in range(12)] for i in range(12)]
    p=Program(64)
    p.lines[0]='model Carry {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def prof(u,v):return add([x for j,x in enumerate(ports) if (u|(v<<6))>>j&1])
    def case(label,seq):p.lines.append('case '+label+' = ['+','.join(seq)+']')
    states=[prof(0,s) for s in range(64)]
    case('start',states)
    base=[p.put('compare('+x+',start)',0) for x in ports[:6]]
    outputs={}
    for i,r in enumerate(plan['masks']):
        if i:
            u,v=plan['ops'][i-1]
            p.lines.extend([f'p{i} = '+prof(u,0),f'q{i} = '+prof(u,v)])
            for s,old in enumerate(states):
                y=f'x{i}n{s}'
                p.lines.append(f'{y} = turn(q{i},turn(p{i},{old}))')
                states[s]=y
        case(f'r{i}',states)
        now=[p.put(f'compare({x},r{i})',0) for x in ports]
        for x in now[6:]:p.assert0(x)
        got=p.parity([x for j,x in enumerate(now[:6]) if b>>j&1])
        want=p.parity([x for j,x in enumerate(base) if r>>j&1])
        p.assert0(p.xor(got,want))
        if i<len(plan['ops']) and r in OLD:outputs[r]=got
    for x,y in zip(now,base):p.assert0(p.xor(x,y))
    p.lines.append('prove covers(['+','.join(outputs[r] for r in OLD)+'],['+','.join(base)+'])')
    p.save('Carry'+str(b))

def fix(plan):
    b=plan['sensor']
    E=plan["effects"]
    cases=list(product(range(64),range(-1,plan['turns'])))
    p=Program(len(cases))
    def lin(xs,r):return p.parity([x for i,x in enumerate(xs) if r>>i&1])
    state=p.inputs([s for s,j in cases],6)
    x=[p.z]*6+state
    answers=[]
    for i,(u,v) in enumerate(actors(plan)):
        if i%2==0:answers.append(lin(x[6:],b))
        active=p.read([int(j!=i) for s,j in cases])
        c=p.mul(lin(x,v|(u<<6)),active)
        x=[p.xor(w,c) if (u|(v<<6))>>j&1 else w for j,w in enumerate(x)]
    code=[lin(x,r) for r in plan["rows"]]
    pair=[p.eq(code,project(plan["rows"],u)) for u,v in E[1::2]]
    last=p.parity([p.mul(sel,ans) for sel,ans in zip(pair,answers)])
    # Multiplex the prepared comparison mask using the four dual checks.
    maskbits=[p.parity([sel for sel,a in zip(pair,plan["masks"]) if a>>i&1]) for i in range(6)]
    split=p.xor(last,p.parity([p.mul(w,t) for w,t in zip(x[6:],maskbits)]))
    select=[p.z]
    for k,(u,v) in enumerate(E[1:]):
        a=plan["masks"][k//2]
        select.append(p.mul(pair[k//2],split if dot(a,v) else p.xor(split,p.o)))
    actor=[p.parity([sel for sel,(u,v) in zip(select,E) if (u|(v<<6))>>i&1])
           for i in range(12)]
    for j,a in enumerate(OLD):
        patch=p.parity([sel for sel,t in zip(select,plan["patches"]) if t>>j&1])
        p.assert0(p.xor(p.xor(answers[plan["masks"].index(a)],patch),lin(state,a)))
    c=p.parity([p.mul(x[i],actor[(i+6)%12]) for i in range(12)])
    for i in range(12):
        fixed=p.xor(x[i],p.mul(c,actor[i]))
        p.assert0(p.xor(fixed,p.z if i<6 else state[i-6]))
    p.lines.append('refute force('+p.z+',0,'+p.parity([x[0]])+',0)')
    p.save('Repair'+str(b))

for b in CHECKS:
    plan=certify(b)
    clean(plan)
    fix(plan)
for name,st in replay.stats.items():
    if name.startswith('Carry'):
        st['Boolean_depth_after_compare']=st.pop('depth')
        st['other_occurrences']=st.pop('others')
Path('carry-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
