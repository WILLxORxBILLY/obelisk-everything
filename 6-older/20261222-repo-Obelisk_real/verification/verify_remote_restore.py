"""Download every private release pack into a fresh clone and verify all raw objects."""
import pathlib,subprocess,json,sys,hashlib,datetime
BASE=pathlib.Path('/Users/founder/.hermes/cache/scratch/obelisk-rebuild-1565234820181786665')
ROOT=BASE/'cold-private-restore';sys.path.insert(0,str(ROOT/'tools'))
from packs import restore,sha_file
from record import verify
REPO='WILLxORxBILLY/Obelisk_real'
def gh(*args):return json.loads(subprocess.check_output(['gh',*args]))
visibility=gh('repo','view',REPO,'--json','visibility')['visibility']
assert visibility=='PRIVATE'
receipt={'repository':REPO,'visibility':visibility,'cloned_commit':subprocess.check_output(['git','-C',str(ROOT),'rev-parse','HEAD']).decode().strip(),'full_network_download':True,'releases':[]}
for name in ('packs.json','packs-binary.json'):
 manifest_path=ROOT/'coverage'/name;manifest=json.loads(manifest_path.read_text());tag=manifest['release']
 remote=gh('api',f'repos/{REPO}/releases/tags/{tag}');actual={a['name']:a for a in remote['assets']};expected={a['name']:a for a in manifest['assets']}
 assert set(actual)==set(expected),(tag,'asset name set differs')
 release={'tag':tag,'release_id':remote['id'],'manifest_sha256':sha_file(manifest_path),'assets':[]}
 cache=BASE/'cold-network-packs'/tag;cache.mkdir(parents=True,exist_ok=True)
 for name,asset in expected.items():
  observed=actual[name]
  assert observed['state']=='uploaded' and observed['size']==asset['bytes']
  assert observed['digest']=='sha256:'+asset['sha256'],(tag,name,'remote digest mismatch')
  pack=cache/name
  if pack.exists() and sha_file(pack)!=asset['sha256']:pack.unlink()
  if not pack.exists():subprocess.run(['gh','release','download',tag,'--repo',REPO,'--pattern',name,'--dir',str(cache)],check=True)
  n=restore(ROOT,cache,{**manifest,'assets':[asset]})
  assert n==asset['objects']
  release['assets'].append({'name':name,'remote_asset_id':observed['id'],'bytes':pack.stat().st_size,'sha256':sha_file(pack),'raw_objects_restored_and_checked':n})
  pack.unlink() # discard this owned download after checked restoration; preserve all restored objects
  print('REMOTE_RESTORED',tag,name,n,flush=True)
 receipt['releases'].append(release)
result=verify(ROOT);expected=json.loads((ROOT/'coverage/CURRENT-INTEGRITY.json').read_text())
for key in ('entries','unique_objects','unique_uncompressed_bytes'):assert result[key]==expected[key],(key,result[key],expected[key])
receipt['full_catalog_verification']=result
receipt['assets_downloaded_and_restored']=sum(len(r['assets']) for r in receipt['releases'])
receipt['completed_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat()
receipt['all_expected_counts_match']=True
(BASE/'REMOTE-RESTORE-RECEIPT.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({k:v for k,v in receipt.items() if k!='releases'},indent=2),flush=True)
