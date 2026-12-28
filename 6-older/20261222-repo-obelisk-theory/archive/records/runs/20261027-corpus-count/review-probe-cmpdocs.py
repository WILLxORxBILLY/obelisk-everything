import json,sys,collections
u=json.load(open(sys.argv[1])); M=json.load(open(sys.argv[2]))
J={d['document_id']:d for d in M['documents']}
raw={}
sv=collections.Counter()
for x in u:
    if x['name']=='get_founding_source' and x['input']:
        j=json.loads(x['result']); sv[j.get('source_version')]+=1
        raw[j['document']['document_id']]=j
print('source versions', sv, 'raw docs', len(raw), 'json docs', len(J), 'same set', set(raw)==set(J))
mis=[]
notes=collections.Counter()
for k,j in raw.items():
    d=j['document']; m=J[k]
    if d['attribution']!=m['attribution']: mis.append((k,'attr',d['attribution'],m['attribution']))
    rd={kk:v for kk,v in d.get('dates',{}).items() if kk!='label'}
    pub=rd.get('published')
    if m['collection']!='foundational':
        if pub!=m['date_used']: mis.append((k,'date',rd,m['date_used']))
    if sorted(x if isinstance(x,str) else x.get("debate_id") for x in j.get("appears_in_debates",[]))!=sorted(m['appears_in_debates']): mis.append((k,'deb',j.get('appears_in_debates'),m['appears_in_debates']))
    if j.get('connection_count')!=m.get('connection_count'): mis.append((k,'cc',j.get('connection_count'),m.get('connection_count')))
    an=d.get('attribution_note')
    dispraw = an is not None and 'disput' in an.lower()
    if dispraw != ('disputed' in m['flags']): mis.append((k,'disp',an,m['flags']))
    for kk in d:
        notes[kk]+=1
print('fields', notes)
for x in mis: print(x)
print('n mismatches', len(mis))
