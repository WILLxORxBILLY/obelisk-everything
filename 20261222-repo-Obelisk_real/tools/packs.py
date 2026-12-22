"""Build/restore immutable release packs; SHA-256 every pack and raw object."""
import pathlib,hashlib,json,zipfile,gzip,re,argparse
from record import entries,digest

def sha_file(p):
 h=hashlib.sha256()
 with open(p,'rb') as f:
  for block in iter(lambda:f.read(1024*1024),b''):h.update(block)
 return h.hexdigest()

def build(root,out,limit=500_000_000):
 root=pathlib.Path(root);out=pathlib.Path(out);out.mkdir(parents=True,exist_ok=True)
 paths=sorted({x['object'] for x in entries(root)});groups=[];current=[];size=0
 for rel in paths:
  n=(root/rel).stat().st_size
  if current and size+n>limit:groups.append(current);current=[];size=0
  current.append(rel);size+=n
 if current:groups.append(current)
 assets=[]
 for i,group in enumerate(groups,1):
  name=f'objects-{i:04d}.zip';p=out/name
  if p.exists():raise FileExistsError(p)
  with zipfile.ZipFile(p,'w',compression=zipfile.ZIP_STORED,allowZip64=True) as z:
   for rel in group:z.write(root/rel,rel)
  assets.append(dict(name=name,sha256=sha_file(p),bytes=p.stat().st_size,objects=len(group)))
  print('packed',name,p.stat().st_size,flush=True)
 return dict(format='obelisk-real-packs-v1',release='raw-20261029',repository='WILLxORxBILLY/Obelisk_real',assets=assets)

def restore(root,packs,manifest):
 root=pathlib.Path(root);packs=pathlib.Path(packs);n=0
 for asset in manifest['assets']:
  name=asset['name']
  if not re.fullmatch(r'objects-\d{4}\.zip',name):raise ValueError('unsafe pack name')
  p=packs/name
  if p.stat().st_size!=asset['bytes'] or sha_file(p)!=asset['sha256']:raise ValueError('pack checksum mismatch: '+name)
  with zipfile.ZipFile(p) as z:
   if len(z.infolist())!=asset['objects']:raise ValueError('pack count mismatch')
   for member in z.infolist():
    m=re.fullmatch(r'objects/([0-9a-f]{2})/([0-9a-f]{64})\.gz',member.filename)
    if not m or m[1]!=m[2][:2]:raise ValueError('unsafe object member')
    dest=root/member.filename
    if dest.is_symlink() or any(p.is_symlink() for p in dest.parents):raise ValueError('symlink destination')
    data=z.read(member);raw=gzip.decompress(data)
    if digest(raw)!=m[2]:raise ValueError('raw object digest mismatch')
    if dest.exists():
     if gzip.decompress(dest.read_bytes())!=raw:raise ValueError('existing object mismatch')
    else:
     dest.parent.mkdir(parents=True,exist_ok=True)
     with dest.open('xb') as f:f.write(data)
    n+=1
  print('restored',name,flush=True)
 return n

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('action',choices=['build','restore']);p.add_argument('packs');p.add_argument('--root',default=str(pathlib.Path(__file__).resolve().parents[1]));p.add_argument('--manifest',default='coverage/packs.json');a=p.parse_args();root=pathlib.Path(a.root);manifest=root/a.manifest
 if a.action=='build':
  if manifest.exists():raise FileExistsError(manifest)
  result=build(root,a.packs);manifest.parent.mkdir(exist_ok=True);manifest.write_text(json.dumps(result,indent=2)+'\n')
 else:print('objects restored:',restore(root,a.packs,json.loads(manifest.read_text())))
