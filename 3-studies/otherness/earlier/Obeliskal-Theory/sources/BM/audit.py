#!/usr/bin/env python3
"""Index a frozen BM archive without execution, extraction or transcript reading."""
from pathlib import Path
import argparse,zipfile,hashlib,collections,csv,re,json,zlib
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('archive',type=Path)
p=ap.parse_args().archive
D=Path(__file__).parent
def save(name,header,rows):
 with (D/name).open('w',newline='') as f:
  w=csv.writer(f,delimiter='\t',lineterminator='\n')
  w.writerow(header.split());w.writerows(rows)
def stream(source):
 d=hashlib.sha256();crc=n=0
 for raw in iter(lambda:source.read(1<<20),b''):
  d.update(raw);n+=len(raw);crc=zlib.crc32(raw,crc)
 return d.hexdigest(),n,crc
with p.open('rb') as ar:digest,byteszip,_=stream(ar)
z=zipfile.ZipFile(p)
items=[i for i in z.infolist() if not i.is_dir()]
root=items[0].filename.split('/')[0]+'/'
assert len(set(i.filename for i in items))==len(items)
assert all(i.filename.startswith(root) and not re.search(r'(?i)(?:hold[-_]?out|held[-_]?out|(?:^|/)blind[-_./]|/\.?\./|credentials?|password|secret[-_.]|@)',i.filename) for i in items)
def read(n):return z.read(root+n).decode('utf-8-sig')
def sums(n):
 k=n[:-len('SHA256SUMS.txt')];out={}
 for l in read(n).splitlines():
  if not l.strip() or l.startswith('#'):continue
  m=re.fullmatch(r'([0-9a-f]{64})\s+\*?(.+)',l)
  assert m
  path=k+m[2].removeprefix('./')
  assert path not in out
  out[path]=m[1]
 return out
seal=json.loads(read('SEAL.json'));sealed={f['path']:(f['sha256'],f['bytes']) for f in seal['files']}
checks=sums('SHA256SUMS.txt')
earlier=sums(next(i.filename[len(root):] for i in items if i.filename.endswith('/SHA256SUMS.txt') and i.filename!=root+'SHA256SUMS.txt'))
reports={path:num for num,path in re.findall(r'\| (BM-\d{3}) \| \[.*?\]\((.*?)\)',read('CHECKPOINT-MAP.md'))}
assert len(reports)==19
phases={str(Path(p).parent):num for p,num in reports.items()}
tex=re.compile(r'(?s)\\\[(.{1,2400}?)\\\]|\$\$(.{1,2400}?)\$\$|\\\((.{1,850}?)\\\)|(?<![\\$])\$([^\n$]{1,512})\$(?!\$)|\\begin\{(?:equation|align|gather)\*?\}(.{1,2500}?)\\end\{(?:equation|align|gather)\*?\}')
mathline=re.compile(r'(?:<=|>=|:=|≠|≤|≥|⇒|⇔|∈|≈|∝|≡|=(?!=)|[a-zA-Z)]\s*[<>]\s*[-.a-zA-Z0-9])')
op=re.compile(r'^\s*(?:#{1,6}\s+)?(?:\d+(?:\.\d+)*[. )-]*\s*)?(?:[-*] )?(?:\*{1,2}|_+)?(?:(?:main|exact|sharp|conditional|structural|general|formal|auxiliary|reconstruction|new|global|local|central|key)\s+)?(theorem|lemma|corollary|claim|proposition|proof|counterexample|definition|conjecture|obstruction)\b',re.I)
def kind(n):
 if not n.endswith(('.md','.txt')):return 'metadata'
 if n.endswith(('stdout.txt','stderr.txt','reproduction-commands.txt','SHA256SUMS.txt','transition-replay-launch-001.txt')):return 'run or inventory metadata'
 if re.search('(?i)(?:^session/|/session/|^SESSION-RECORD|transcript|commerce|commercial|prompt|^source-inputs/|^replay-evidence/|verification/|/raw/|/trace/)',n):return 'context metadata'
 return 'research note'
a=[];forms=[];stmts=[];seen={};notes=collections.Counter();reportrows=[]
for i in items:
 n=i.filename[len(root):]
 phase=phases.get('/'.join(n.split('/')[:2]),'')
 with z.open(i) as src:h,b,c=stream(src)
 assert c==i.CRC and b==i.file_size
 seen[n]=h
 if n in sealed:assert sealed[n]==(h,b)
 if n in checks:assert checks[n]==h
 if n in earlier:assert earlier[n]==h
 cls=kind(n);notes[cls]+=1
 nf=len(forms);ns=len(stmts)
 if cls=='research note':
  s=read(n);spans=set()
  for m in tex.finditer(s):
   x=next(x for x in m.groups() if x)
   first=1+s.count('\n',0,m.start());last=first+m[0].count('\n')
   spans.update(range(first,last+1))
   if len(' '.join(x.split()))>1:forms.append([phase,n,first,last,m.start()-s.rfind('\n',0,m.start()),'TeX occurrence',h])
  for num,line in enumerate(s.split('\n'),1):
   match=op.match(line)
   if match:stmts.append([phase,n,num,match[1].lower(),h])
   if num not in spans and mathline.search(line) and len(line)<600 and (line.startswith(('    ','\t','\x60')) or re.search(r'\w\s*=\s*[-.0-9(+]|\b(?:sqrt|det|rank|tr|min|max|exp)\(',line)):
    forms.append([phase,n,num,num,1,'candidate algebra line',h])
 if n in reports:reportrows.append([reports[n],n,h,len(forms)-nf,len(stmts)-ns])
 a.append([phase,n,b,'%08x'%c,h,'verified' if n in sealed else 'outside seal','verified' if n in checks else 'outside manifest','verified' if n in earlier else '',cls,len(forms)-nf,len(stmts)-ns])
assert not (sealed.keys()-seen.keys() or checks.keys()-seen.keys() or earlier.keys()-seen.keys())
assert len(reportrows)==19
save('members.tsv','phase member bytes crc32 sha256 SEAL_JSON SHA256SUMS prior_SHA256SUMS scope formula_hits statement_hits',a)
save('formulas.tsv','phase member line_start line_end column kind member_sha256',sorted(forms,key=lambda r:(r[1],r[2],r[4])))
save('statements.tsv','phase member line kind member_sha256',stmts)
save('reports.tsv','phase member sha256 formula_hits statement_hits',sorted(reportrows))
summary={'archive':p.name,'root':root,'sha256':digest,'bytes':byteszip,'frozen_at':seal['sealed_at'],'direct_members':len(items),'uncompressed_bytes':sum(i.file_size for i in items),'distinct_direct_hashes':len(set(seen.values())),'crc_matches':len(items),'seal_matches':len(sealed),'sha256sums_matches':len(checks),'earlier_sha256sums_matches':len(earlier),'outside_seal':sorted(set(seen)-set(sealed)),'checkpoint_manifest_matches':[n for n,h in seen.items() if h==seal['current_checkpoint_sha256']],'classes':dict(notes),'formula_locators':len(forms),'formula_kinds':dict(collections.Counter(r[5] for r in forms)),'opening_locators':len(stmts),'opening_kinds':dict(collections.Counter(r[3] for r in stmts))}
print(json.dumps(summary,indent=2))
(D/'audit.json').write_text(json.dumps(summary,indent=2)+'\n')
