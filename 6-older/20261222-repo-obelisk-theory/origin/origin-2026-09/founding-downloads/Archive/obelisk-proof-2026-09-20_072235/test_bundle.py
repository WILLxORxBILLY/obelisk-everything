#!/usr/bin/env python3
"""Acceptance: readable offline proof plus byte-verified compact archive."""
from pathlib import Path
import json,subprocess,sys,tempfile,zipfile
from html.parser import HTMLParser
from urllib.parse import urlsplit,unquote
r=Path(__file__).resolve().parent
assert (r/'PROOF.html').is_file(),'Reader-facing proof HTML has not been generated'
class Reader(HTMLParser):
 def __init__(self):super().__init__();self.refs=[];self.math=0
 def handle_starttag(self,tag,attrs):
  d=dict(attrs)
  if tag=='math':self.math+=1
  for k in ('href','src'):
   if k in d:self.refs.append(d[k])
p=Reader();p.feed((r/'PROOF.html').read_text())
assert p.math>0,'Displayed equations must be retained as readable MathML'
for ref in p.refs:
 u=urlsplit(ref)
 if u.scheme or not u.path:continue
 assert (r/unquote(u.path)).exists(),f'Broken local reader link: {ref}'
t=json.loads((r/'TELEMETRY.json').read_text())
actual={x.parent.name for x in (r/'workstreams').glob('*/TELEMETRY.json')}
assert set(t['workers'])==actual and t['worker_count']==len(actual)
v=json.loads((r/'verification.json').read_text());assert v['status']=='passed'
by={j['id']:j for j in v['jobs']};assert by['legacy-core']['kind']=='kernel-compilation-legacy'
z=r.parent/(r.name+'.zip');assert z.is_file(),'Compact source archive is absent'
with zipfile.ZipFile(z) as packed:
 assert not any(set(Path(n).parts)&{'.venv','venv','toolchain','mathlib4','.lake','.git'} for n in packed.namelist()),'Compact proof archive contains a dependency tree'
subprocess.run([sys.executable,str(r/'verify_archive.py'),str(z),'--compare-live'],check=True)
with tempfile.TemporaryDirectory(prefix='obelisk-integrity-test-',dir=r.parent) as tmp:
 bad=Path(tmp)/'corrupted.zip'
 with zipfile.ZipFile(z) as src,zipfile.ZipFile(bad,'w',zipfile.ZIP_DEFLATED) as dst:
  for info in src.infolist():
   b=src.read(info.filename)
   if info.filename=='PROOF.md':b+=b'\nchanged after hashing\n'
   dst.writestr(info.filename,b)
 failed=subprocess.run([sys.executable,str(r/'verify_archive.py'),str(bad)],capture_output=True,text=True)
 assert failed.returncode!=0,'Archive verifier accepted changed proof bytes'
print(json.dumps({'status':'passed','workers':len(actual),'verification_jobs':v['job_count'],'mathml_blocks':p.math,'corrupted_archive_rejected':True}))
