"""Audit all phase ledgers against source, including same-body and stopped controls."""
from checknative import *
from collections import Counter
rows={}
for tag in ('native','survey','terminal','bus'):
    for line in (root/'evidence'/(tag+'.jsonl')).read_text().splitlines():
        v=json.loads(line)
        name=v['name']
        assert name not in rows;rows[name]=v
        raw=(root/'native'/(name+'.obl')).read_bytes()
        assert v['source']==sha(raw) and len(raw)==v['bytes']
        src=raw.decode().splitlines(keepends=True)[4:-2]
        s=0
        for label,(cut,size,b,ops) in v['phases'].items():
            stage=''.join(src[s:cut]);assert cut-s==size and len(stage)==b,(name,label,cut,s,size,b,len(stage))
            assert Counter(re.findall(r'(\w+)\(',stage))==ops
            if label=='audit':assert s==v['assignments']
            s=cut
        assert len(src)==s
        body=''.join(src[:v['assignments']])
        assert sha(body.encode())==v['body'] and len(body)==v['bodyBytes']
        v['cmd']=body;v['ops']=Counter(re.findall(r'(\w+)\(',body))
        assert v['ops']['turn']+v['ops']['braid']==sum(t for t,h in v['turns'].values())
assert {p.stem for p in (root/'native').glob('*.obl')}==set(rows)
for n in [6,8]:
    for prefix,end in [('',str(n)+'Ok'),('Bus'+str(n),'ok'),('Last'+str(n),'ok')]:
        assert rows[prefix+'E'+end]['body']==rows[prefix+'U'+end]['body']
    for f in 'EU':
        for stem,suffix,stop,copy in [(f+str(n),'Ok','Stop','Both'),('Bus'+str(n)+f,'ok','stop','borrow')]:
            v=rows[stem+suffix]
            assert v['cmd'].startswith(rows[stem+stop]['cmd'])
            assert v['packet']==rows[stem+copy]['packet'] and v['samples']==rows[stem+copy]['samples']
            assert v['packet'][-1]==int(f=='U')
        for fault in ('Late','Skip','Clone','Move'):
            assert rows[f+str(n)+'Ok']['samples']==rows[f+str(n)+fault]['samples']
        for fault in ('gap','displace'):
            assert not rows['Bus'+str(n)+f+fault]['packet'][0]
        for key in ('query','again','diagonal'):
            v=rows['Bus'+str(n)+f+'ok']['samples'][key]
            ref=rows[f+str(n)+'Ok']['samples']['reuse' if key=='again' else key]
            assert v[:2]==ref[:2] and v[3:]==ref[3:]
for s in ('Short','Survey'):assert rows['E'+s]['body']==rows['U'+s]['body']
assert rows['Last2Eok']['totals']==rows['Last2EplaneSwap']['totals']
print('name ports statements assignment-bytes packed-sum last-use-peak kept turns effective turn braid read compare other change covers controls full-bytes')
for name in ['Plane','E6Ok','U6Ok','E8Ok','U8Ok','EShort','ESurvey','USurvey','Last6Eok','Last8Eok','Bus6Eok','Bus6Uok','Bus8Eok','Bus8Uok']:
    r=rows[name]; t,h=map(sum,zip(*r['turns'].values()))
    print(name,r['ports'],r['assignments'],r['bodyBytes'],*r['bits'],t,h,*(r['ops'][x] for x in ('turn','braid','read','compare','other','change','covers')),r['observed'],r['bytes'])
print('Emitted',len(rows),'programs,',sum(r['observed'] for r in rows.values()),'scored bits,',sum(r['flips'] for r in rows.values()),'individual inversions')

