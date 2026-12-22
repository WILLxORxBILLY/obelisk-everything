from itertools import product
from pathlib import Path
import json,subprocess,math
if not __debug__: raise RuntimeError('Assertions required')
root=Path(__file__).resolve().parent
def B(x,y):
    return bin((((x&85)<<1)|((x&170)>>1))&y).count('1')%2
steps=[]
expect=[]
for d in (2,4,6,8):
    V=range(1,2**d)
    support={r:sum(1<<y for y in V if B(y,r)) for r in V}
    assert all(bin(s).count('1')==2**(d-1) for s in support.values())
    assert all(s&t and (s==t or s&~t) for s in support.values() for t in support.values())
    assert len(set(support.values()))==len(V)
    print(d,'bits, required stop codes',len(V),'if current visible to encoder',2**(d-1))
    if d>4: continue
    edges=[(y,r) for y in V for r in V if B(y,r)]
    transitions=[edges.index((r,r^y)) for y,r in edges]
    assert all(transitions[transitions[transitions[i]]]==i for i in range(len(edges)))
    def test(tag,obs,target,n,actions=[]):
        steps.append(dict(op='finite',input=dict(records=obs,targets=target,actions=actions or [list(range(len(obs)))])))
        expect.append((d,tag,n))
    current=[y for y,r in edges]
    report=[r for y,r in edges]
    edge=list(range(len(edges)))
    test('archived pair',edge,edge,len(edges))
    test('report frozen',report,report,len(V))
    test('report followed by another report',report,report,len(edges),[transitions])
    test('blank stop with current retained',current,edge,len(V))
    test('one privileged stop',[(r if r!=1 else 0)*2**d+y for y,r in edges],edge,len(edges))
    if d==2:
        for k in range(5):
            legal=keep=anon=0
            for outs in product(range(-k,4),repeat=3):
                if any(o==0 or (o>0 and not B(y,o)) for y,r in edges for o in [outs[r-1]]):continue
                legal+=1
                if len({(y,outs[r-1]) for y,r in edges})!=6:continue
                keep+=1
                if len({o>0 for o in outs})==1:anon+=1
            assert keep==sum(math.comb(3,h)*math.perm(k,h) for h in range(min(k,3)+1))
            assert anon==1+math.perm(k,3)
            print('stop capacity',k,'legal / exact / exact with symmetric status',legal,keep,anon)
data=json.dumps(dict(steps=steps,outputs=list(range(len(steps)))))
(root/'cases.json').write_text(data)
result=subprocess.run([str(root.parent/'obelisk-core/obelisk'),'run'],input=data,text=True,capture_output=True,check=True)
(root/'core.json').write_text(result.stdout)
res=json.loads(result.stdout)
assert len(res['results'])==len(expect)
for (d,tag,n),row in zip(expect,res['results']):
    val=row['value']
    assert val['memory']['states']==n
    assert ("collision" in val["current"]) == tag.startswith("blank")
    print("Core",d,tag,n,'states',list(val['current']))
