from source import *
from zipfile import ZipFile
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
out={}
for k in ['H1','H2','H3','H4']:
 p=P(re.findall('/Users/will/[^\n ]*?\\.zip',whole(k)[-1][-1])[0]);z=ZipFile(p)
 assert z.testzip()is None
 mf=min([x for x in z.namelist()if re.search('SHA256SUMS|MANIFEST.sha256',x,re.I)],key=lambda x:x.count('/'))
 prefix=mf[:-len(P(mf).name)]
 rows=z.read(mf).decode().splitlines()
 files=[]
 for row in rows:
  h,f=row.split(None,1);path=prefix+f.lstrip('*')
  if path not in z.namelist()and f.startswith('./'):path=prefix+f[2:]
  assert sha(z.read(path))==h,(k,path)
  files.append(path)
 assert set(files)==set(z.namelist())-{mf}
 print(k,len(files),'verified',flush=True)
 records=[]
 for x in sorted(files):
  if not x.endswith('.obl'):continue
  b=z.read(x);s=b.decode()
  if special.search(s)or sensitive.search(s):raise ValueError(k,x)
  tests=len(re.findall(r'(?m)^\s*(?:prove|refute)\b',s))
  try:
   _,receipt=kernel.run(s,'.');result='pass'
  except Exception as e:
   receipt=None;result=str(e)[:120];print(x,result,flush=True)
  records.append(dict(file=x,digest=sha(b),receipt=receipt,tests=tests,result=result))
 out[k]=dict(path=str(p),archive=sha(p.read_bytes()),members=len(files)+1,records=records)
 P('packages.json').write_text(json.dumps(out,indent=1))
 print(k,len(records),sum(x['tests']for x in records),collections.Counter(x['result']for x in records),flush=True)
