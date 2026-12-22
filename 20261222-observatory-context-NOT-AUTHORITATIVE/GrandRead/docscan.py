from sweep import *
import pypdf,logging,xml.etree.ElementTree as ET
logging.disable(logging.CRITICAL)
extra={sha(p.read_bytes()):p.name for p in H.iterdir() if p.suffix.lower()in ('.pdf','.docx') and not p.is_symlink() and not re.search('P vs|pnp|computational com|credentials|crypto|hash attack|hardness',p.name,re.I)}
allfiles={**extra,**{h:p for h,p in d.items()if p.lower().endswith(('.pdf','.docx'))}}
out=[]
def extract(p,b):
 if p.lower().endswith('.pdf'):
  for pg in pypdf.PdfReader(io.BytesIO(b)).pages:yield pg.extract_text()
 else:
  yield ' '.join(ET.fromstring(zipfile.ZipFile(io.BytesIO(b)).read('word/document.xml')).itertext())
for i,(h,p)in enumerate(allfiles.items()):
 if re.search('P vs|pnp|computational com|credentials|crypto|hash attack|hardness',p,re.I):continue
 r=dict(h=h,path=p,index=i,extra=h not in d)
 try:
  b=fetch(p);assert sha(b)==h
  pages=list(extract(p,b))
  s='\n'.join(pages)
  if special.search(s) or sensitive.search(s):
   r['status']='excluded'
  else:
   r.update(status='screened'if s.strip()else'empty',p=len(pages),n=len(s),tags=[k for k,v in rules.items()if v.search(s.encode())],mentions=len(re.findall('obelisk',s,re.I)))
 except Exception as e:r.update(status=type(e).__name__)
 out.append(r)
 if i%10==0:print(i,flush=True)
P('downloads/docs.json').write_text(json.dumps(out,indent=1))
print(len(out),collections.Counter(x['status']for x in out))
