from pathlib import Path
import json,sys
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel,subprocess
assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
def run(p):
 b=subprocess.check_output([kernel.EXE,'run',p.resolve()])
 r=json.loads(b)['payload']['result']
 assert r['all_satisfied']
 return r['values'],kernel.sha(b)
d=Path('../obl-reconciliation-20261220/live')
h=json.load(open(d/'history.json'))
assert len(h['events'])==11
for e in h['events']:
 p=d/'owners'/(e['source']+'.obl')
 assert kernel.sha(p.read_bytes())==e['source']
 v,r=run(p)
 idx=str(p.read_text().count('read state')-1)
 assert [i for i,b in enumerate(v['state'+idx])if b]==e['occupied'] and v['qx'+idx]==e['X'] and v['qy'+idx]==e['Y']
 assert r==e['runDigest']
 print(e['seq'],e['actor'],e['occupied'],r)
assert run(d/'Continue.obl')[1]==h['tail']
print('tail',h['tail'])
