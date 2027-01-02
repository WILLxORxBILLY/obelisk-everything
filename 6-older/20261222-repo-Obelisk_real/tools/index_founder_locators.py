"""Build a locator-only index for stored user rows; not an attribution/meaning audit."""
import pathlib,sys,json,gzip,collections
ROOT=pathlib.Path('/Users/founder/Developer/Obelisk_real');sys.path.insert(0,str(ROOT/'tools'))
from record import entries
out=ROOT/'index';out.mkdir(exist_ok=True);counts=collections.Counter();seen=set()
with (out/'founder-message-locators.jsonl').open('w') as target:
 for row in entries(ROOT):
  if row['kind'] not in ('hermes-visible-dialogue','discord-visible-messages'):continue
  for line_number,line in enumerate(gzip.decompress((ROOT/row['object']).read_bytes()).split(b'\n'),1):
   if not line:continue
   message=json.loads(line)
   if row['kind']=='discord-visible-messages':
    if message.get('author',{}).get('id')!='689777260302958623':continue
    mid=message['id'];classification='verified_discord_founder_account';identity='discord:'+mid
    timestamp=message.get('timestamp');preview=message.get('content','')
   else:
    if message.get('role')!='user':continue
    mid=message.get('platform_message_id') or message.get('id');classification='stored_user_role_not_individually_verified_human';identity=row['source']+':'+str(message.get('id'))
    timestamp=message.get('timestamp');preview=message.get('content','')
   if identity in seen:continue
   seen.add(identity);counts[classification]+=1
   target.write(json.dumps(dict(identity=identity,classification=classification,message_id=mid,timestamp=timestamp,source=row['source'],object=row['object'],sha256=row['sha256'],physical_line=line_number,preview=preview[:180] if isinstance(preview,str) else ''),ensure_ascii=False)+'\n')
(ROOT/'coverage/founder-index-counts.json').write_text(json.dumps(dict(counts),indent=2)+'\n')
print(json.dumps(dict(counts),indent=2))
