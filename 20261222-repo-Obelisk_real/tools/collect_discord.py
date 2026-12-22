"""Read-only Discord collection. The credential is read in memory and never emitted."""
import os,sys,json,time,urllib.request,urllib.error,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).parent))
from ingest import ROOT,TOPIC,safe_add,note,encode
from record import Store
GUILD='1544765860248555600'
CHANNELS=['1544765940355567696','1561236752344031232','1560221129350582282','1560222317404094582','1560579176757731328','1560220104065552394','1555426001654251591','1555427775442190336','1560410731894014093','1560761715639975966','1562189480247566488','1560219626099576884','1560242741408047144']
def token():
    v=os.environ.get('DISCORD_BOT_TOKEN')
    if v:return v
    for line in pathlib.Path('/Users/founder/.hermes/.env').read_text().splitlines():
        if line.startswith('DISCORD_BOT_TOKEN='):return line.split('=',1)[1].strip().strip('"\'')
    raise RuntimeError('Discord credential unavailable')
TOKEN=token();STORE=Store(ROOT,'discord')
def get(route):
    for attempt in range(6):
        try:
            req=urllib.request.Request('https://discord.com/api/v10/'+route,headers={'Authorization':'Bot '+TOKEN,'User-Agent':'Obelisk-private-archive/1.0'})
            with urllib.request.urlopen(req,timeout=45) as r:return json.load(r)
        except urllib.error.HTTPError as e:
            if e.code==429:
                d=json.loads(e.read());time.sleep(float(d.get('retry_after',2))+0.2);continue
            note('discord',{'route':route,'status':'inaccessible','http_status':e.code});return None
        except Exception as e:
            if attempt==5:note('discord',{'route':route,'status':'error','error':type(e).__name__});return None
            time.sleep(2)
    return None
threads={}
a=get(f'guilds/{GUILD}/threads/active')
if a:
 for t in a.get('threads',[]):threads[t['id']]=t
for c in CHANNELS:
 before=''
 while True:
    suffix='?limit=100'+('&before='+before if before else '')
    data=get(f'channels/{c}/threads/archived/public'+suffix)
    if not data:break
    for t in data.get('threads',[]):threads[t['id']]=t
    if not data.get('has_more') or not data.get('threads'):break
    before=data['threads'][-1]['thread_metadata']['archive_timestamp']
safe_add(STORE,encode(list(threads.values())),f'discord://{GUILD}/discovered-threads','discord-thread-index')
for c in CHANNELS+sorted(threads):
    before='';rows=[];complete=False
    while True:
        data=get(f'channels/{c}/messages?limit=100'+('&before='+before if before else ''))
        if data is None:break
        if not data:complete=True;break
        rows.extend(data);before=data[-1]['id']
        if len(data)<100:complete=True;break
        time.sleep(.15)
    rows.sort(key=lambda r:int(r['id']))
    selected=(c in CHANNELS[:4]) or TOPIC.search((threads.get(c) or {}).get('name','')) or any(TOPIC.search(r.get('content','')) for r in rows)
    if selected:
        safe_add(STORE,b''.join(encode(r) for r in rows),f'discord://{GUILD}/{c}','discord-visible-messages',messages=len(rows),oldest=rows[0]['id'] if rows else None,newest=rows[-1]['id'] if rows else None,paginated_to_beginning=complete,selection='whole history of topic-hit channel/thread; context retained')
    note('discord',{'channel_id':c,'retrieved':len(rows),'selected':bool(selected),'paginated_to_beginning':complete})
    print(c,len(rows),'retained' if selected else 'not-topic-hit','complete' if complete else 'incomplete',flush=True)
