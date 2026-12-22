import tarfile,hashlib,csv,re,gzip,os
from pathlib import Path as P
ledger=list(csv.DictReader(open('../frontier-second-pass-20261220/HistoricalPackets.csv')))
regex=re.compile(rb'(?i)(?:obelisk-reconciliation-20261013|REMAINING-SCOPE\.(?:json|md)|build_remaining_research_scope|obelisk-reconciliation-handoff|OPEN-ITEMS\.md|548a48488369dd3a929c9d42f3df7f9a3f34175038ae5cdeaeefef7cc8587a88)')
seen=set()
with open('PacketReceipt.csv','w') as f,open('PacketMatches.csv','w') as mf:
 w=csv.writer(f);w.writerow(['repo','blob','status','members','bytes','sha256','regularFiles','targetReferences'])
 m=csv.writer(mf);m.writerow(['blob','path','size','hits'])
 for x in ledger:
  h=x['blob'];p=P('packets')/h
  if x['valid']=='1':
   w.writerow([x['repository'],h,'previously checked',x['count']]);continue
  b=p.read_bytes()
  assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==h
  count=hits=reg=0
  with gzip.open(p) as g,tarfile.open(fileobj=g,mode='r|') as arc,open(str(p)+'.tsv','w') as out:
   for rec in arc:
    count+=1
    block=arc.extractfile(rec).read() if rec.isfile() else b''
    reg+=int(rec.isfile())
    d=hashlib.sha256(block).hexdigest() if rec.isfile() else '-'
    print(rec.name,rec.size,d,sep='\t',file=out)
    terms=regex.findall(rec.name.encode())+regex.findall(block)
    if terms:
     hits+=1;m.writerow([h,rec.name,rec.size,' '.join(t.decode() for t in sorted(set(terms)))])
    if rec.isfile():seen.add(d)
   while g.read(1<<20):pass
  w.writerow([x['repository'],h,'recovered, verified',count,len(b),hashlib.sha256(b).hexdigest(),reg,hits])
  print(h,count,reg,hits,flush=True)
print('unique file digests',len(seen))
