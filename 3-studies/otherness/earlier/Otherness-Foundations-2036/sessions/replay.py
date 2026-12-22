"""Rehash all external event slices and locators across the three saved inventories.
Read only the indexed files. Keep no raw messages in the report."""
import csv,hashlib,collections,os,json,sys
from pathlib import Path
if not __debug__:raise RuntimeError('Use assertions')
os.chdir(Path(__file__).resolve().parent.parent)
root=Path.home()/'.codex'
sources=[Path('../Obeliskal-Theory/sources'),Path('../Otherness-Discoveries-2006/sessions'),Path('sessions')]
more='--through-nine' in sys.argv
if more:sources.append(Path('sessions/addendum'))
locations=collections.defaultdict(list)
for d in ('sessions','archived_sessions'):
    for p in (root/d).rglob('*.jsonl'):locations[p.name].append(p)
segments=collections.defaultdict(list);msgs={};turns={};threads=set()
def rows(s,n):
    with (s/(n+'.tsv')).open(newline='') as f:return list(csv.DictReader(f,delimiter='\t'))
for i,s in enumerate(sources):
    for r in rows(s,'segments'):
        p=r.get('segment') or Path(r['path']).name
        segments[p].append((i,r.get('first_utc',r.get('first')),r.get('last_utc',r.get('last')),r['sha256_in_window_after_header'],int(r['records']),r['thread']))
        threads.add(r['thread'])
    for name,dest in [('messages',msgs),('turns',turns)]:
        for r in rows(s,name):
            k=(r['segment'],int(r['line']))
            assert k not in dest
            dest[k]=(i,r)
verdict=collections.Counter();ids=set();totals=collections.Counter()
for filename,parts in segments.items():
    loc=locations[filename]
    if len(loc)!=1:verdict['absent or duplicate path']+=1;continue
    slices=[[i,s,t,expected,n,uid,hashlib.sha256(),0] for i,s,t,expected,n,uid in parts]
    with loc[0].open('rb') as f:
        head=json.loads(next(f))['payload']['id']
        assert all(a[5]==head for a in slices)
        for line,raw in enumerate(f,2):
            ts=raw[14:38].decode('ascii','replace') if raw.startswith(b'{"timestamp":"') else json.loads(raw)['timestamp']
            hit=0
            for a in slices:
                if a[1]<=ts<=a[2]:
                    a[6].update(raw);a[7]+=1;hit+=1
            assert hit<=1
            key=(filename,line)
            if key in turns:
                i,r=turns[key]; j=json.loads(raw);expected=r.get('id',r.get('turn'))
                if j['payload'].get('turn_id')==expected and j['timestamp']==r['utc']:totals['turns']+=1;ids.add(expected)
                else:verdict['turn locator']+=1
            if key in msgs:
                i,r=msgs[key]; j=json.loads(raw);b=j['payload']
                s='\n'.join(o.get('text','') for o in b.get('content',[]) if o.get('type') in ('input_text','output_text'))
                if j['timestamp']!=r['utc'] or not any(hashlib.sha256(text.encode()).hexdigest()==r['sha256'] for text in (s,s.strip())):verdict['message hash '+str(i)] += 1
                else:totals['messages']+=1
    for i,s,t,h,n,uid,d,k in slices:
        if h!=d.hexdigest() or n!=k:verdict['event digest '+str(i)]+=1
        else:totals['events']+=k;totals['slices']+=1
print(len(threads),'threads',len(segments),'segments',len(ids),'distinct turn ids')
print(dict(totals))
print('discrepancies',dict(verdict))
assert not verdict and totals['messages']==len(msgs)==(4817 if more else 4655) and totals['turns']==len(turns)==(1350 if more else 1294)
assert totals['events']==(201441 if more else 194007) and totals['slices']==(323 if more else 290)
print('PASS')
