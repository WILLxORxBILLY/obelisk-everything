#!/usr/bin/env python3
"""Put the result of the check across the eight packages of program cards into the files that the apply chain reads.
- actions on replacements go to bw/t/v5/overrides.json (skip, or another old and new text);
- actions on rows go into each package's verify.json as faults (the checker's own file is kept as <KEY>.verify.own.json).
usage: python3 -I t_pg_merge.py"""
import json, os, shutil, collections
S='/tmp/claude-0/s/359679107335/scratchpad'; O=S+'/bw/dr/out'; V=S+'/bw/t/v5'
K=['PGLA','PGCO','PGLB','PGOA','PGOB','PGOC','PGOU','PGRE']
m=json.load(open(O+'/PGX.merge.json',encoding='utf8'))
ov=[o for o in json.load(open(V+'/overrides.json',encoding='utf8')) if o.get('package') not in K]
W={k: json.load(open(f'{O}/{k}.changes.json',encoding='utf8')) for k in K}
c=collections.Counter(); bad=[]
for a in m.get('replacement_actions',[]):
    k=a['package']; i=a['index']; r=W[k]['replacements'][i]; act=a.get('action')
    part=r['part'].replace('.md','')
    if act=='drop': ov.append(dict(package=k, index=i, skip=True, why='the check across the packages: '+a.get('reason','')[:300]))
    elif act=='fix':
        nt=a.get('new_text','')
        if r['kind']=='addition' and not nt.startswith(r['old']): bad.append((k,i,'fix does not start with the old text')); continue
        ov.append(dict(package=k, index=i, old=r['old'], new=nt, why='the check across the packages: '+a.get('reason','')[:300]))
    elif act=='move':
        old=a.get('old',''); nt=a.get('new_text','')
        t=open(f'{V}/{part}.md',encoding='utf8').read()
        if not old.strip() or not nt.startswith(old): bad.append((k,i,'move: the new text does not start with its anchor')); continue      # the anchor may be text of a package that goes in earlier in the same step; t_final5.py reports an anchor that is not found
        ov.append(dict(package=k, index=i, old=old, new=nt, why='moved by the check across the packages: '+a.get('reason','')[:300]))
    else: bad.append((k,i,'unknown action')); continue
    c['replacement '+str(act)]+=1
# Where several additions follow one old sentence, the check across the packages gives their order. They are joined into one change.
GROUPS=[[('PGOB',2),('PGOB',3),('PGOA',5),('PGLA',9)], [('PGCO',8),('PGLB',8)], [('PGOC',4),('PGOA',1)], [('PGOA',3),('PGRE',2)], [('PGLB',4),('PGOB',8)], [('PGLA',12),('PGLA',13)], [('PGRE',5),('PGOU',4)]]
VF={k: {(f.get('entry_kind'), f.get('index')): f for f in json.load(open(f'{O}/{k}.verify.own.json' if os.path.exists(f'{O}/{k}.verify.own.json') else f'{O}/{k}.verify.json',encoding='utf8')).get('faults',[])} for k in K}
OVD={(o['package'],o['index']): o for o in ov}
def final(k,i):
    r=W[k]['replacements'][i]; old=r['old']; new=r['new']; f=VF[k].get(('replacement',i)); o=OVD.get((k,i))
    if f and f.get('verdict')=='drop': return None
    if f and f.get('new_text'): new=f['new_text']
    if o and o.get('skip'): return None
    if o: old=o.get('old',old); new=o.get('new',new)
    return old,new
for g in GROUPS:
    fs=[(x, final(*x)) for x in g]; fs=[(x,f) for x,f in fs if f]
    if len(fs)<2: continue
    olds=set(f[0] for x,f in fs)
    if len(olds)!=1: bad.append((g, 'the additions of this group do not share one old sentence')); continue
    old=fs[0][1][0]; joined=old+''.join(f[1][len(old):] for x,f in fs)
    first=fs[0][0]
    ov=[o for o in ov if (o['package'],o['index']) not in [x for x,f in fs]]
    ov.append(dict(package=first[0], index=first[1], old=old, new=joined, why='joined in the order of the check across the packages: '+', '.join(f'{k} {i}' for (k,i),f in fs)))
    for (k,i),f in fs[1:]: ov.append(dict(package=k, index=i, skip=True, why=f'joined with {first[0]} {first[1]} in the order that the check across the packages gives'))
    c['joined groups']+=1
# any other old sentence with more than one addition?
OVD={(o['package'],o['index']): o for o in ov}
seen=collections.defaultdict(list)
for k in K:
    for i,r in enumerate(W[k]['replacements']):
        f=final(k,i)
        if f: seen[(r['part'].replace('.md',''), f[0])].append((k,i))
for a,l in seen.items():
    if len(l)>1: bad.append(('shared old sentence not in a group', a[0], l, a[1][:80]))
# Section 1 is the main page: of the change to its bridge 10 it takes the first two sentences of the checked text; step 3.11 has the theorem in full (PGOB 5).
for o in ov:
    if o['package']=='PGOB' and o['index']==1 and o.get('new'):
        full=o['new']; cut="So row 17 does not reduce to row 8 in general. In one class it does (3.11; study `GrandRead`, folder `observatory-NOT-AUTHORITATIVE`)."
        if full.startswith(cut):
            o['full_text_of_the_check']=full
            o['new']=cut[:-1]+": under three conditions the test for a choice there has the form of row 8, by a Lean file that its report says was checked [DN-PGOB-27, DN-PGOB-29]."
            o['why']+=' | shortened for section 1 by the session; the full checked text is kept in this entry and stands, in substance, in step 3.11'
        else: bad.append(('PGOB',1,'the checked text of bridge 10 does not start as expected'))
json.dump(ov, open(V+'/overrides.json','w',encoding='utf8'), indent=1, ensure_ascii=False)
for k in K:
    own=f'{O}/{k}.verify.own.json'
    if not os.path.exists(own): shutil.copyfile(f'{O}/{k}.verify.json', own)
    v=json.load(open(own,encoding='utf8'))
    F={(f.get('entry_kind'), f.get('index')): f for f in v.get('faults',[])}
    for kind,key in (('row','row_actions'),('audit','audit_actions')):
        for a in m.get(key,[]):
            if a['package']!=k: continue
            F[(kind,a['index'])]=dict(entry_kind=kind, index=a['index'], severity='see the check across the packages', verdict=('drop' if a.get('action')=='drop' else 'fix'), new_text=a.get('new_text',''), reason='the check across the packages: '+a.get('reason','')[:400])
            c[kind+' '+str(a.get('action'))]+=1
    v['faults']=list(F.values())
    json.dump(v, open(f'{O}/{k}.verify.json','w',encoding='utf8'), indent=1, ensure_ascii=False)
print(dict(c), '| not taken:', bad)
for n in m.get('order_notes',[]): print('ORDER:', n[:300])
