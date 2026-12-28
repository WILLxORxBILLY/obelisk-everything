from scans import *
import tarfile,io
f,w=rows('work/Pack'+sys.argv[1],'repository path blob valid count textclaims matched_members')
g,v=rows('work/Titles'+sys.argv[1],'blob path sha256 title')
for r in [r for r in table('AdjacentLeads.csv') if r['path'].endswith('.tar.gz') and (r['branch'].startswith('product/') or r['branch'].startswith('backup/') and r['path'].endswith('source.tar.gz'))][int(sys.argv[1])::3]:
 if not r['path'].endswith('.tar.gz'):continue
 try:
  data=subprocess.check_output(['gh','api','repos/'+r['repo']+'/git/blobs/'+r['sha'],'-H','Accept: application/vnd.github.raw+json'],timeout=78)
  assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==r['sha']
  z=tarfile.open(fileobj=io.BytesIO(data),mode='r:gz');hits=[];count=0
  for info in z:
   if not info.isfile() or skip.search(info.name):continue
   if re.search('OPEN-ITEMS|REMAINING-SCOPE|reconciliation.*20261013',info.name,re.I):hits.append(info.name)
   if info.size>3000000 or not re.search(r'\.(md|tex|lean|txt|typ)$',info.name):continue
   b=z.extractfile(info).read();t=b.decode(errors='ignore')
   if excluded.search(t) or not strong.search(t):continue
   count+=1;v.writerow([r['sha'],info.name,digest(b),next((l[:150] for l in t.splitlines() if re.search('^# |^theorem ',l)), '')])
  w.writerow([r['repo'],r['path'],r['sha'],1,len(z.getmembers()),count,' '.join(hits)[:300]])
 except Exception as e:w.writerow([r['repo'],r['path'],r['sha'],0,0,0,type(e).__name__])
 f.flush();g.flush();time.sleep(.4)
