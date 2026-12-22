import sys,pathlib,json,gzip,urllib.request,urllib.error,collections,concurrent.futures
ROOT=pathlib.Path('/Users/founder/Developer/Obelisk_real');sys.path.insert(0,str(ROOT/'tools'))
from record import Store
from ingest import safe_add,note
items={}
for line in (ROOT/'catalog/discord.jsonl').open():
 row=json.loads(line)
 if row['kind']!='discord-visible-messages':continue
 for ln in gzip.decompress((ROOT/row['object']).read_bytes()).split(b'\n'):
  if not ln:continue
  m=json.loads(ln)
  if m.get('author',{}).get('id')!='689777260302958623':continue
  for a in m.get('attachments',[]):items[a['id']]=(a,m['id'],row['source'])
def fetch(item):
 a,mid,source=item
 try:
  with urllib.request.urlopen(urllib.request.Request(a['url'],headers={'User-Agent':'Obelisk-private-source-recovery/1.0'}),timeout=60) as response:data=response.read()
  return item,data,None
 except Exception as e:return item,None,type(e).__name__
store=Store(ROOT,'founder-attachments');counts=collections.Counter()
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
 for item,data,error in pool.map(fetch,items.values()):
  a,mid,source=item;loc=source+'/messages/'+mid+'/attachments/'+a['id']+'/'+a['filename']
  if error:note('founder-attachments',dict(source=loc,status='download_failed',error=error));counts['failed']+=1
  else:
   safe_add(store,data,loc,'founder-discord-attachment',filename=a['filename'],message_id=mid,attachment_id=a['id'],content_type=a.get('content_type'),declared_bytes=a.get('size'),download_matches_declared_size=len(data)==a.get('size'));counts['downloaded']+=1;counts['bytes']+=len(data)
   if len(data)!=a.get('size'):note('founder-attachments',dict(source=loc,status='downloaded_variant_size_differs_from_discord_metadata',declared_bytes=a.get('size'),downloaded_bytes=len(data)))
print(json.dumps(dict(counts),indent=2),flush=True)
