"""Bind an illustrative edition and perform fault injection. No authority or network effects."""
from pathlib import Path as P
from resume import resume,step
import hashlib,json,sys,subprocess,itertools,copy
def wire(x):return (json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=True)+'\n').encode()
def sha(b):return hashlib.sha256(b).hexdigest()
rows=json.load(open('taps.json'))
contract={'name':'inquiry.85.right.raw57.v1','permission':'simulated only','formulation':{
 'X':{'worlds':[e['world'] for e in rows],'order':'01 02 03 04 12 13 14 23 24 34 low first'},
 'S':{'public':'ordered public requests and replies','custodian':'answer plus authorized private replies before loss','successor':['answer','private5','private7','new request'],'fixed':'independently pinned decoder and profile'},
 'T':{'answer':'initial B(0,3)','ready':'right','resume':'software at public checkpoint after device loss'},
 'A':{'zero':'stay','one':'(x+y,x)','public':[2,1],'diagnostics':[[2,2,1,0,1,3,2],[3,2,3,3,2,1,0]],'taps':[5,7],'tapBase':1,'requestBase':0},
 'C':{'publicRequests':2,'privateRequests':7,'privateBits':2,'unit':'guarded adjacent request','excluded':['physical undo','static decoder','identity','provenance','protection against corruption']},
 'E':{'private':'exact checkpoint and all four guarded actions','public':'transcript equals exactly the answer partition','requires':['hidden diagnostics','fixed granted access','no additional timing or cost disclosure']}},
 'artifacts':{f:sha(P(f).read_bytes())for f in ['TwoTap.obl','TwoTap.receipt.json','TwoTap.lean','resume.py','taps.json','check_taps.py','frames.py','custody.py','twotap.py']}}
P('Handoff.json').write_bytes(wire(contract));pin=sha(wire(contract))
packets=[{'profile':pin,'value':''.join(map(str,e['record']))}for e in rows]
# Run a fresh Python interpreter with only executable decoder text, a profile pin and records as application inputs.
out=json.loads(subprocess.check_output([sys.executable,'-I','-S','-c',P('resume.py').read_text()],input=wire([pin,packets])))
assert out==[[[e['checkpoint'],*j] for j in e['successors']] for e in rows]
print(pin,'clean process transitions',sum(map(len,out)))
p=packets[0];assert resume(pin,p,0)=='NoPermission'
for k in [4,-1,None,True]:assert resume(pin,p,k,True)=='BadRequest'
for w in ['10','12a','0100',None,2]:assert resume(pin,{**p,'value':w},0,True)=='BadRecord'
for key in ['public','diagnostics','taps','tapBase','one']:
 m=copy.deepcopy(contract);m['formulation']['A'][key]=None
 assert resume(pin,{**p,'profile':sha(wire(m))},0,True)=='WrongEdition'
for field in ['artifacts','permission','name']:
 m=copy.deepcopy(contract);m[field]='unbound'
 assert resume(pin,{**p,'profile':sha(wire(m))},0,True)=='WrongEdition'
print('denied missing permission, 4 invalid requests, 5 malformed records, 8 profile changes')
old=[e for e in json.load(open('successors.json')) if e['order']=='21']
def wrong(e,w):return resume(pin,{'profile':pin,'value':w},0,True)[0]!=e['checkpoint']
print('unversioned wrong decoder would misrestore',sum(wrong(e,''.join(map(str,e['record']))) for e in old),'of 8')
mutations=sum(wrong(e,format(int(p['value'],2)^(1<<i),'03b'))for e,p in zip(rows,packets)for i in range(3))
assert mutations==24;print('valid but wrong after one unprotected bit flip',mutations,'of 24')
# The pure guarded function is closed on successors. Compare all possible tables and contacts.
from custody import moves
assert all(step(w,j)==moves[w][j]for w in range(1024)for j in range(4))
print('guard transition comparisons',4096)
