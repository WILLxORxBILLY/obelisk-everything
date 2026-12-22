from pathlib import Path as P
import hashlib as h, csv, zipfile, collections as c, urllib.parse as u, re
second=P('../frontier-second-pass-20261220')
def read(n,b=second):return list(csv.DictReader((b/(n+'.csv')).open(encoding='utf-8-sig')))
def blob(b):return h.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
d=read('Decisions')
for r in d:
 p=P(r['file'])
 assert h.sha256(p.read_bytes()).hexdigest()==r['current SHA-256'],p
print('Selected rows against previous audit',len(d),'historical source match status',c.Counter(r['vs register'] for r in d))
print('manuscripts,shortlist,selected union',*[sum(x[k]=='True' for x in d) for k in ['manuscript','shortlist']],len(d))
for r in read('BranchChecks',P('../frontier-audit-20261220')):
 p=P(u.unquote(u.urlparse(r['local branch source']).path))
 assert blob(p.read_bytes())==r['expected git blob'],p
print('Git blobs passed',len(read('BranchChecks',P('../frontier-audit-20261220'))))
pp=read('PacketReceipt',P('../frontier-closure-20261220'))
for r in pp:
 if not r['bytes']:continue
 b=(P('../frontier-closure-20261220/packets')/r['blob']).read_bytes()
 assert blob(b)==r['blob'] and h.sha256(b).hexdigest()==r['sha256']
print('Packet union',len(pp),'member occurrences',sum(int(row['members']) for row in pp),'binaries rehashed locally',sum(bool(row['bytes']) for row in pp))
z=P('/Users/will/Downloads/obelisk-eta3-full-pair-F4-equals-F3.zip')
with zipfile.ZipFile(z) as f:
 assert f.testzip() is None
 print('F4 archive CRC pass',len(f.namelist()),h.sha256(z.read_bytes()).hexdigest())
for r in read('CertificateResolution'):
 if r['status']=='zip member only':continue
 assert h.sha256(P(r['resolved_at']).read_bytes()).hexdigest()==r['hash']
print('Manifest',c.Counter(x['status'] for x in read('CertificateResolution')))
n=read('Nine')
print('Nine',len(n),{k:sum(int(row[k]) for row in n) for k in n[0] if 'fail' in k})
print('Expanded',len(read('Expanded')),c.Counter(x['collection'] for x in read('Expanded')))
print('PASS')
