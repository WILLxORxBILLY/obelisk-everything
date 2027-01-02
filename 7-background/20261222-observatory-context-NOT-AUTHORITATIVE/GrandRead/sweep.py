from downloads.primary import d,a,H
from inventory import *
import zipfile,tarfile,io,os,functools
@functools.lru_cache(5)
def archive(p):
 b=io.BytesIO(fetch(p))if '::' in p else H/p
 if p.lower().endswith('.zip'):return zipfile.ZipFile(b)
 return tarfile.open(fileobj=b if isinstance(b,io.BytesIO)else None,name=None if isinstance(b,io.BytesIO)else b,mode='r:*')
def fetch(p):
 if '::'not in p:return (H/p).read_bytes()
 x,n=p.rsplit('::',1);z=archive(x)
 return z.read(n)if isinstance(z,zipfile.ZipFile)else z.extractfile(n).read()
rules={'input':b'axiom|setpoint|positive comparison|positivity exists|polarity','continuation':b'preserv|continuation|joint.record|recovery|observation|resum','evidence':b'falsif|counterexample|withdraw|corrected|failure|supersed|refut|failed|unproved|not established','agency':b'acquisition|apparatus|admission|permission|participant|intervention|contact','physical':b'cone|angle|light|gravity|geometry|curvature|lattice|stochastic','coherence':b'quantum|ising|qubit|unitary|majorana|clifford|duality','research':b'observatory|workshop|house|research system|archive|research population','proof':b'lemma|theorem|proof|hypothesis|computation|bound|certificate'}
rules={k:re.compile(p,re.I)for k,p in rules.items()}
if __name__=='__main__':
 res=[];skip=re.compile('cryptanaly|hash.attack|nist.recovery|ECDLP|ML-KEM|credential|password|private.key|exploit|p.vs.np|pvsnp',re.I)
 for j,(h,p)in enumerate(d.items()):
  ext=P(p).suffix.lower()
  r=dict(id=j,path=p,h=h);res.append(r)
  if skip.search(p):r['status']='excluded';continue
  try:
   b=fetch(p);assert sha(b)==h
  except Exception as e:r['status']=str(type(e));continue
  r['size']=len(b)
  if ext in ('.pdf','.docx'):r['status']='document';continue
  r['status']='screened'
  r['tags']=[k for k,t in rules.items()if t.search(b)]
  if j%2000==0:print(j,p[:56],flush=True)
 print(collections.Counter(x['status'] for x in res))
 P('downloads/screen.json').write_text(json.dumps(res))
