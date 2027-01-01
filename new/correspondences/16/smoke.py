"""Exercise the upstream methods, check the collision order and both slots of composition."""
from pathlib import Path
import json
import subprocess
import sys

if not __debug__:
    raise RuntimeError('Run with Python assertions enabled.')
exe = str(Path(sys.argv[1]).resolve(strict=True))

def run(items):
    inp = ''.join(json.dumps(dict(op=op, input=obj)) + '\n' for op, obj in items)
    replies = []
    for _ in range(2):
        replies.append(subprocess.check_output([exe], input=inp.encode()))
    assert replies[0] == replies[1]
    results = list(map(json.loads, replies[0].splitlines()))
    assert len(results) == len(items)
    return results

base = dict(records=[0,1,1,0], targets=[0,1,2,3])
a = [0,2,2,1]
b = [1,0,3,2]
row = dict(records=[0,0,1], targets=[0,1,2])
left = [[0,0,0],[2,2,2],[1,1,1]]
right = list(map(list,zip(*left)))
raw, unavailable, one, both, p, q, co, frame, signed = run([
    ('finite', dict(**base, probes=[[0,0,1,1],[1,1,0,0]])),
    ('finite', dict(**base, probes=[[0,1,1,0]])),
    ('finite', dict(**base, actions=[a])),
    ('finite', dict(**base, actions=[a,b])),
    ('finite', dict(**row, table=left)),
    ('finite', dict(**row, table=right)),
    ('comparison', dict(comparison=['01','10'],terms=[0,1,[0,1]])),
    ('frame', {}),
    ('word', dict(words=['X','Z','X','Z'])),
])
# The first completed conflict (1,2) precedes the lexicographically first conflict (0,3).
assert raw['current'] == {'collision':[1,2]}
assert not unavailable['repair']['sufficient']
r = raw['repair']
assert r['sufficient'] and r['minimum'] == 1 and r['optimal_count'] == 2
assert r['probes'] == [0]
print('Core first conflict 1,2. One of two optimal probes. Insufficient menu rejected.')
assert one['memory']['states']==3 and one['memory']['target']==dict(collision=[1,2])
assert both['memory']['ids']==[0,1,2,3]
assert p['memory']['ids']==q['memory']['ids']==[0,1,2]
assert co['rank']==2 and co['records']==['011','101','110']
assert frame['crossings']==[0,0,0,1] and signed['word']==dict(x='0',z='0',p=2)
print('Refinement with one action gives three states and with two gives four. Both composition slots separate initially equal cases.')
print('Comparison rank 2. Exchange crossing is conjunction. XZXZ has negative sign.')
progs = [('applyDecision',dict(program=r['decoder'],ids=r['record_ids']))]
expect = [raw['target_ids']]
for t,action in zip(both['memory']['actions'],[a,b]):
    progs.append(('apply',dict(program=t, ids=[0,1,2,3])))
    expect.append(action)
for task,table in [(p,left),(q,right)]:
    progs.append(('apply',dict(program=task['memory']['compose'],
                               ids=[0,0,0,1,1,1,2,2,2],right=[0,1,2]*3)))
    expect.append(sum(table,[]))
assert [r['outputs'] for r in run(progs)] == expect
bad = subprocess.run([exe],input=b'{"op":"finite","input":{"records":[0],"targets":[1],"actions":[[1]]}}\n',capture_output=True)
assert bad.returncode == 2 and not bad.stdout and b'Core frame rejected' in bad.stderr
print('Decision.run reproduced all 30 answers. Out-of-domain action rejected. Both runs agree byte for byte.')
