import hashlib,zipfile,pathlib,re,collections
H=pathlib.Path.home()
rx=re.compile(rb'(?i)\.obl\b|obelisk (?:language|compiler|runtime)|qntm-oblsk|32[- ]word|checked.forgetting|recover\(record, ?query\)')
r=collections.Counter();seen=set()
with open('zip-matches.tsv','w') as out:
 for p in sorted((H/'Downloads').rglob('*.zip')):
  r['enumerated']+=1
  if not re.search(r'obelisk|codex|session|arke[n]|gemini|compiler|language|antigrav',p.name,re.I):continue
  try:
   with zipfile.ZipFile(p) as z:
    r['selected']+=1
    for m in z.infolist():
     if not m.filename.lower().endswith(('.md','.lean','.txt','.json','.jsonl','.rs','.py','.obl','.swift','.tex','.ts','.html')):continue
     if m.file_size>10_000_000:r['oversize']+=1;continue
     k=(m.filename,m.file_size,m.CRC)
     if k in seen:r['same_name_size_crc']+=1;continue
     seen.add(k);b=z.read(m);r['text_members']+=1
     if rx.search(b):
      print(p.name,m.filename,hashlib.sha256(b).hexdigest(),sep='\t',file=out);r['matching_members']+=1
  except Exception as ex:r['errors']+=1
print(dict(r))
