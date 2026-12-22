"""Read-only check of all five inventory slices. Supply the sibling volumes'
workspace directory as an optional argument. No message text is printed or saved.
"""
import collections,csv,hashlib,json,sys
from pathlib import Path
if not __debug__:raise RuntimeError("Run without -O")
here=Path(__file__).resolve().parent
ws=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else here.parent.parent
third=ws/'Otherness-Foundations-2036/sessions'
sources=[ws/'Obeliskal-Theory/sources',ws/'Otherness-Discoveries-2006/sessions',third,third/'addendum',here]
def rows(d,n):
    with (d/(n+'.tsv')).open(newline='') as f:
        return list(csv.DictReader(f,delimiter='\t'))
def sha(text):return hashlib.sha256(text.encode()).hexdigest()
def stamp(line):
    if line.startswith(b'{"timestamp":"'):
        return line[14:38].decode('ascii')
    return json.loads(line)['timestamp']
manifest=rows(here,'cumulative')
messages={};turns={};segments=collections.defaultdict(list)
threads=set();total=0;slices=0;ids=set();hashes=set()
for i,d in enumerate(sources):
    prev=set(hashes)
    for r in rows(d,'segments'):
        path=r.get('segment') or Path(r['path']).name
        first=r.get('first_utc') or r['first']
        last=r.get('last_utc') or r['last']
        if i==4:
            assert '2026-12-13T03:00:00.001Z'<=first<=last<='2026-12-13T03:48:29.000Z'
        n=int(r['records'])
        segments[path].append([first,last,r['thread'],n,r['sha256_in_window_after_header'],0,hashlib.sha256()])
        total+=n;slices+=1;threads.add(r['thread'])
    for r in rows(d,'messages'):
        k=(r['segment'],int(r['line']))
        assert k not in messages
        messages[k]=r
        hashes.add(r['sha256'])
        if i==4:assert int(r['prior_hash'])==int(r['sha256'] in prev)
    for r in rows(d,'turns'):
        k=(r['segment'],int(r['line']))
        assert k not in turns
        turns[k]=r
        ids.add(r.get('id') or r['turn'])
    agg=[len(threads),len(segments),slices,total,len(turns),len(ids),len(messages),len(hashes)]
    assert agg==list(map(int,list(manifest[i].values())[1:]))
    print(manifest[i]['period'],agg)
files=collections.defaultdict(list)
for base in ('sessions','archived_sessions'):
    for p in (Path.home()/'.codex'/base).rglob('*.jsonl'):
        if p.name in segments:files[p.name].append(p)
m=t=0
for name,parts in segments.items():
    assert len(files[name])==1,'rollout unavailable or duplicated'
    with files[name][0].open('rb') as f:
        uid=json.loads(next(f))['payload']['id']
        assert all(s[2]==uid for s in parts)
        for n,raw in enumerate(f,2):
            timestamp=stamp(raw)
            hit=False
            for s in parts:
                if s[0]<=timestamp<=s[1]:
                    assert not hit,'overlapping event windows'
                    hit=True
                    s[5]+=1;s[6].update(raw)
            k=(name,n)
            if k in messages:
                r=messages[k]
                item=json.loads(raw)
                content=item['payload']['content']
                text='\n'.join(e.get('text','') for e in content if e.get('type') in ('input_text','output_text'))
                assert hit and r['sha256'] in (sha(text),sha(text.strip())) and item['timestamp']==r['utc']
                m+=1
            if k in turns:
                r=turns[k]
                item=json.loads(raw)
                assert hit and item['payload'].get('turn_id')==(r.get('id') or r['turn']) and item['timestamp']==r['utc']
                t+=1
    assert all(s[3]==s[5] and s[4]==s[6].hexdigest() for s in parts),'event digest or count mismatch'
assert m==len(messages) and t==len(turns)
finals=rows(here,'finals')
assert len(finals)==sum(r['role']=='final_answer' for r in rows(here,'messages'))
for r in finals:
    src=messages[r['segment'],int(r['line'])]
    assert src['role']=='final_answer' and r['sha256']==src['sha256'] and r['thread']==src['thread']
print('PASS all event digests, public-message hashes, turn locators, latest final-answer index and cumulative counts')
