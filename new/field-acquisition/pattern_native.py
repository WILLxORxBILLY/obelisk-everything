"""Closed schedules with frozen actor words and stale-mask refutations."""
from field_replay import replay,Program,add
from live_pattern import execute
from fork import fork
from bridge import OLD,P
import causal,json
from pathlib import Path
from check_order import verify

replay.OUTPUT=Path('pattern-native')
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
            for j,(u,v) in enumerate(plan['blocks'][i-1]):
                t=f'{i}m{j}'
                p.lines.extend([f'p{t} = '+prof(u,0),f'q{t} = '+prof(u,v)])
                for k,old in enumerate(states):
                    y=f'x{t}n{k}'
                    p.lines.append(f'{y} = turn(q{t},turn(p{t},{old}))')
                    states[k]=y
        p.lines.append(f'case r{i} = ['+','.join(states)+']')
        now=[p.put(f'compare({x},r{i})',0) for x in ports]
        if not i:base=now[:n]
        if plan.get('fail')==i-1 and i:
            dirty=p.tree(p.either,now[n:],p.z)
            p.lines.append('refute force('+p.z+',0,'+dirty+',0)')
            break
        for x in now[n:]:p.assert0(x)
        got=p.parity([x for j,x in enumerate(now[:n]) if b>>j&1])
        want=p.parity([x for j,x in enumerate(base) if r>>j&1])
        p.assert0(p.xor(got,want))
        if i:
            stale=p.parity([x for j,x in enumerate(base) if plan['masks'][i-1]>>j&1])
            p.lines.append('refute force('+p.z+',0,'+p.xor(got,stale)+',0)')
    if 'fail' not in plan:
        for x,y in zip(now,base):p.assert0(p.xor(x,y))
    p.save(name)
    st=replay.stats[name]
    st['Boolean_depth_after_compare']=st.pop('depth')
    st['literal_turns']=len(states)*2*sum(map(len,plan['blocks']))
    st['other_occurrences']=st.pop('others')

def integer_check(p):
    b=p['sensor']
    for s in range(64):
        y=s
        for a,block in zip(p['masks'],p['blocks']):
            D=1
            for i,label in enumerate(P):
                if y>>i&1:D*=label
            obs=(D%313 not in {z*z%313 for z in range(313)}) if b==2 else D%8 in (3,5)
            assert obs==(s&a).bit_count()%2
            for u,v in block:
                if (u&y).bit_count()%2:y^=v
        assert y==s
plans={'KnownA':fork(3,1,2,4,0,True),'KnownB':fork(3,1,2,4,1,True),
       'HiddenB':fork(3,1,2,4,1),'Collision':fork(3,1,2,4,1,broken=True),
       'Pattern313':execute(2,OLD),'PatternDyadic':execute(63,OLD)}
for name,p in plans.items():
    if 'fail' not in p:verify(p)
    if p['n']==6:integer_check(p)
    clean(p,name)
Path('pattern-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
Path('pattern.json').write_text(json.dumps(plans,indent=2)+'\n')
