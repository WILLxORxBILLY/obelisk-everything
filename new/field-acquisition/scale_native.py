"""Closed schedules with frozen actor words and stale-mask refutations."""
from field_replay import replay,Program,add
from return_paths import compile_path,product_calendar,binary
from bridge import P
import json
from pathlib import Path
from check_order import verify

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
        for x in now[n:]:p.assert0(x)
        got=p.parity([x for j,x in enumerate(now[:n]) if b>>j&1])
        want=p.parity([x for j,x in enumerate(base) if r>>j&1])
        p.assert0(p.xor(got,want))
        if i and plan['masks'][i-1]!=r:
            stale=p.parity([x for j,x in enumerate(base) if plan['masks'][i-1]>>j&1])
            p.lines.append('refute force('+p.z+',0,'+p.xor(got,stale)+',0)')
    for x,y in zip(now,base):p.assert0(p.xor(x,y))
    p.save(name)
    st=replay.stats[name]
    st['Boolean_depth_after_compare']=st.pop('depth')
    st['literal_turns']=len(states)*plan['turns']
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
if __name__=='__main__':
    replay.OUTPUT=Path('scale-native')
    replay.OUTPUT.mkdir(exist_ok=True)
    plans={}
    for sensor,label in [(2,'Prime'),(63,'Dyadic')]:
        for mode in ['Public','Hidden']:
            for name,word in [('A','00'),('B','11')]:
                R=binary(word)
                H=R if mode=='Public' else binary('10')
                p=compile_path(6,sensor,[1,4,8,16,32],product_calendar([2,2]),H,R)
                verify(p)
                integer_check(p)
                key=mode+label+name
                plans[key]=p
                clean(p,key)
        assert plans['Hidden'+label+'A']['blocks'][:5]==plans['Hidden'+label+'B']['blocks'][:5]
    Path('scale-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
    Path('scale.json').write_text(json.dumps(plans,indent=2)+'\n')
