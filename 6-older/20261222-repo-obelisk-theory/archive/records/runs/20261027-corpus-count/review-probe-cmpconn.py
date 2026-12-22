import json,sys,collections
c=json.load(open(sys.argv[1])); M=json.load(open(sys.argv[2]))
whole={}; sect=collections.defaultdict(dict); secunits={}
for p in c:
    inp=p['input']; j=p['j']
    for r in j.get('connections',[]):
        if r['type']!='addresses-provision': print('OTHER TYPE', r['type'])
        t=r['to']
        rec=(r['from']['document_id'], tuple(sorted(x['unit_id'] for x in t.get('passages',[]))), tuple(sorted(t.get('omitted_unit_ids',[]))), t.get('scope'))
        if inp.get('reference')=='constitution-1787':
            whole[r['relationship_id']]=rec
        else:
            sect[inp.get('reference') or inp.get('unit_id')][r['relationship_id']]=rec
    if 'unit_ids' in j and inp.get('reference')!='constitution-1787':
        secunits[inp.get('reference') or inp.get('unit_id')]=j['unit_ids']
print('whole unique', len(whole))
J={x['relationship_id']:x for x in M['provision_connections']}
print('json', len(J), 'same ids', set(J)==set(whole))
mis=0
for rid,(fr,shown,om,scope) in whole.items():
    m=J[rid]
    if (fr, tuple(sorted(m['anchored_units_shown'])), tuple(sorted(m['anchored_units_omitted_from_display']))) != (fr if m['from']==fr else None, shown, om):
        mis+=1; print('MIS', rid, fr, shown, om, m)
    if m['whole_document_only'] != (len(shown)==0 and len(om)==0): print('WDO mismatch', rid)
print('connection mismatches', mis)
# section map check
SM=M['constitution_unit_to_section']
bad=[]
for ref, units in secunits.items():
    for uu in units:
        uid = uu if isinstance(uu,str) else uu.get('unit_id')
        lab = ref.replace('Constitution ','')
        if uid in SM and SM[uid]!=lab: bad.append((uid, SM[uid], lab))
print('section map entries', len(SM), 'bad', bad[:10], len(bad))
print(sorted(set(SM.values())))
print(list(secunits.items())[0])
# section-pull vs whole: are section-pulled ids subset of whole
allsec=set(r for d in sect.values() for r in d)
print('section ids', len(allsec), 'subset', allsec<=set(whole), 'anchored whole', sum(1 for v in whole.values() if v[1] or v[2]))
print('anchored whole not in section', [r for r,v in whole.items() if (v[1] or v[2]) and r not in allsec])
