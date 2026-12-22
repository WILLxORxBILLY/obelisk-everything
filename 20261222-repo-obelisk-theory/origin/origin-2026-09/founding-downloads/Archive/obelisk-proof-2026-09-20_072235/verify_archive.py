#!/usr/bin/env python3
"""Verify exact archive membership and payload bytes; optionally compare live files."""
from pathlib import Path,PurePosixPath
import sys,json,hashlib,zipfile,stat

def verify(path,live=None):
 with zipfile.ZipFile(path) as z:
  names=z.namelist()
  if len(names)!=len(set(names)):raise ValueError('Duplicate archive entries')
  for i in z.infolist():
   p=PurePosixPath(i.filename)
   if p.is_absolute() or '..' in p.parts or stat.S_ISLNK(i.external_attr>>16):raise ValueError('Unsafe entry: '+i.filename)
  if sum(i.file_size for i in z.infolist())>512*1024*1024:raise ValueError('Unexpected payload size')
  m=json.loads(z.read('manifest.json'));files=m['files']
  if set(names)!=set(files)|{'manifest.json'}:raise ValueError('Membership differs from manifest')
  for name,expected in files.items():
   b=z.read(name)
   if len(b)!=expected['bytes'] or hashlib.sha256(b).hexdigest()!=expected['sha256']:raise ValueError('Changed payload: '+name)
   if live is not None and (live/name).read_bytes()!=b:raise ValueError('Live/archive mismatch: '+name)
  return {'status':'passed','payload_files':len(files),'archive_entries':len(names),'compared_live':live is not None}
if __name__=='__main__':
 if len(sys.argv)<2:raise SystemExit('Usage: python verify_archive.py PACKAGE.zip [--compare-live]')
 print(json.dumps(verify(Path(sys.argv[1]),Path(__file__).resolve().parent if '--compare-live' in sys.argv else None)))
