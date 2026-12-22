from downloads.primary import d,read
from inventory import *
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
known={r['digest']for p in json.load(open('packages.json')).values()for r in p['records']}
out=[]
for h,p in d.items():
 if not p.endswith('.obl') or h in known:continue
 s=read(p).decode();assert sha(s)==h
 if special.search(s) or sensitive.search(s):print('skip',p);continue
 try:
  _,r=kernel.run(s,'.');result='pass'
 except Exception as e:result=str(e)[:120];r=None
 out.append(dict(path=p,digest=h,result=result,receipt=r,tests=len(re.findall(r'(?m)^\s*(?:prove|refute)\b',s))))
P('downloads/native.json').write_text(json.dumps(out,indent=1))
print(len(known),len(out),collections.Counter(x['result']for x in out),sum(x['tests']for x in out if x['receipt']))
