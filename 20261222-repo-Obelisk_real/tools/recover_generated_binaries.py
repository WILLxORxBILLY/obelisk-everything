import pathlib,json,gzip,io,zipfile,sys,collections
ROOT=pathlib.Path('/Users/founder/Developer/Obelisk_real');sys.path.insert(0,str(ROOT/'tools'))
from record import Store,digest
from ingest import SECRET,note
store=Store(ROOT,'generated-viewer-binaries');sources=set();checked={};counts=collections.Counter()
for l in (ROOT/'coverage/documents.jsonl').open():
 row=json.loads(l);source=row.get('source','')
 if row.get('status')!='compressed_container_pending_safe_expansion' or not source.endswith('.zip.gz') or source in sources:continue
 sources.add(source);p=pathlib.Path(source)
 try:
  data=p.read_bytes();sha=digest(data)
  if sha not in checked:
   members=[]
   with gzip.GzipFile(fileobj=io.BytesIO(data)) as f:zipped=f.read(80_000_001)
   if len(zipped)>80_000_000:raise ValueError('expanded container size limit')
   with zipfile.ZipFile(io.BytesIO(zipped)) as z:
    for info in z.infolist():
     member=pathlib.PurePosixPath(info.filename)
     if member.is_absolute() or '..' in member.parts or member.suffix.lower() not in ('.obj','.mtl','.glb'):raise ValueError('non-model or unsafe member')
     body=z.read(info)
     if member.suffix.lower() in ('.obj','.mtl') and SECRET.search(body.decode('utf-8')):raise ValueError('credential marker')
     members.append(dict(name=info.filename,bytes=len(body),sha256=digest(body)))
   checked[sha]=members
  store.add(data,source,'generated-viewer-binary-export',source_sha256=sha,format='gzip-wrapped-zip',members=checked[sha]);counts['retained_source_locations']+=1
 except Exception as e:note('generated-viewer-binaries',dict(source=source,status='not_preserved',error=str(e)));counts['failed']+=1
counts['unique_containers']=len(checked)
print(json.dumps(dict(counts),indent=2),flush=True)
