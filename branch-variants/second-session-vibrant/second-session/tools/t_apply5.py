#!/usr/bin/env python3
"""Apply the changes of the Drive round to the parts of version 5.
Each run starts from the snapshot v5/pre-apply/ (the final parts of version 4).
Order: corrections of every package -> additions (newest package first, so the text keeps the order of time)
       -> v5/manual-patches.json (changes by hand) -> writes B6.md (step 3.17) and B7.md (step 3.18).
usage: t_apply5.py [--dry]"""
import json, os, sys, shutil, re
S='/tmp/claude-0/s/359679107335/scratchpad'; V=S+'/bw/t/v5'; O=S+'/bw/dr/out'
dry='--dry' in sys.argv
ORDER=['MAP','SPINE','EXEC','TRAJ','BANK','WITN','CROSS','GAMMA','FIVE','OVER','RECUR','MULTI','ROUT','PUB','REG','PGLA','PGCO','PGLB','PGOA','PGOB','PGOC','PGOU','PGRE']
HOLD=['MULTI','ROUT','PUB','REG','PGLA','PGCO','PGLB','PGOA','PGOB','PGOC','PGOU','PGRE']                    # written against the text after the last check began: t_final5.py puts their changes in
PARTS=['A1','A2a','A2b','A2c','B1','B2','B3','B4','B5','C1','C2','C2b','C3','C4']
text={p: open(f'{V}/pre-apply/{p}.md',encoding='utf8').read() for p in PARTS}
applied=[]; notapplied=[]
def load(key):
    wf=f'{O}/{key}.changes.json'
    if not os.path.exists(wf): wf=f'{O}/{key}.writer.json'
    if not os.path.exists(wf): return None, None
    w=json.load(open(wf,encoding='utf8'))
    v=json.load(open(f'{O}/{key}.verify.json',encoding='utf8')) if os.path.exists(f'{O}/{key}.verify.json') else None
    return w, v
def faults_of(v, kind):
    d={}
    for f in (v or {}).get('faults',[]):
        if f.get('entry_kind')==kind: d[f['index']]=f
    return d
packs={}
for key in ORDER:
    w,v=load(key)
    if w is None: continue
    if v is None: print('not applied yet, its checker has not returned:', key); continue      # only checked packages go in
    packs[key]=(w,v)
def norm_part(p):
    p=p.strip().replace('.md','')
    return p if p in text else None
OV={}
if os.path.exists(f'{V}/overrides.json'):
    for o in json.load(open(f'{V}/overrides.json',encoding='utf8')): OV[(o['package'], o['index'])]=o      # merges by hand, where two changes met on one sentence
def do(key, i, r, f, phase):
    part=norm_part(r.get('part',''))
    old=r.get('old',''); new=r.get('new','')
    rec=dict(package=key, index=i, part=r.get('part'), kind=r.get('kind'), reason=r.get('reason','')[:300])
    if f:
        rec['checker']=f.get('verdict'); rec['checker_reason']=f.get('reason','')[:400]
        if f.get('verdict')=='drop': rec['why']='dropped by the checker'; notapplied.append(rec); return
        if f.get('new_text'): new=f['new_text']
    o=OV.get((key,i))
    if o and o.get('late'): return
    if o:
        rec['merged_by_hand']=o.get('why','')
        if o.get('skip'): rec['why']='left out by hand: '+o.get('why',''); notapplied.append(rec); return
        old=o.get('old',old); new=o.get('new',new)
    if not part: rec['why']='no such part'; notapplied.append(rec); return
    n=text[part].count(old)
    if n!=1 or not old.strip():
        rec['why']=f'old text occurs {n} times'; rec['old']=old[:200]; rec['new']=new; notapplied.append(rec); return
    if old==new: rec['why']='no change'; notapplied.append(rec); return
    text[part]=text[part].replace(old,new); rec['new']=new[:160]; applied.append(rec)
LATE_PACKS=['RECUR']                     # written against the parts after the other packages were applied: these go in last
for phase in ('correction','addition'):
    keys=[k for k in packs if k not in LATE_PACKS and k not in HOLD]
    if phase=='addition': keys=list(reversed(keys))
    for key in keys:
        w,v=packs[key]; F=faults_of(v,'replacement')
        for i,r in enumerate(w.get('replacements',[])):
            if r.get('kind')!=phase: continue
            do(key,i,r,F.get(i),phase)
def late_packages():
    for key in LATE_PACKS:
        if key not in packs: continue
        w,v=packs[key]; F=faults_of(v,'replacement')
        for phase in ('correction','addition'):
            for i,r in enumerate(w.get('replacements',[])):
                if r.get('kind')==phase: do(key,i,r,F.get(i),phase)
# merges by hand that must come after the other changes (their old text is the result of another change)
for (key,i),o in OV.items():
    if o.get('late') and key in packs:
        r=packs[key][0]['replacements'][i]; part=norm_part(r.get('part',''))
        n=text[part].count(o['old']) if part else 0
        rec=dict(package=key, index=i, part=r.get('part'), kind=r.get('kind'), merged_by_hand=o.get('why',''))
        if n==1: text[part]=text[part].replace(o['old'],o['new']); rec['new']=o['new'][:160]; applied.append(rec)
        else: rec['why']=f'late merge: old text occurs {n} times'; notapplied.append(rec)
late_packages()
# changes by hand
mp=f'{V}/manual-patches.json'; hand=0; handmiss=[]
if os.path.exists(mp):
    for i,r in enumerate(json.load(open(mp,encoding='utf8'))):
        part=norm_part(r['part']); n=text[part].count(r['old']) if part else 0
        if n==1: text[part]=text[part].replace(r['old'],r['new']); hand+=1
        else: handmiss.append((i, r['part'], n, r['old'][:90]))
# step 3.17: the notes one by one
dig=[]
for key,(w,v) in packs.items():
    F=faults_of(v,'digest')
    for i,d in enumerate(w.get('digests',[])):
        f=F.get(i); t=d.get('text','')
        if f and f.get('verdict')=='drop': continue
        if f and f.get('new_text'): t=f['new_text']
        dig.append((d.get('drive_time_utc',''), d.get('note',''), key, ' '.join(t.split())))
hp=f'{V}/digests-by-hand.json'
if os.path.exists(hp):
    for d in json.load(open(hp,encoding='utf8')): dig.append((d['drive_time_utc'], d['note'], 'HAND', ' '.join(d['text'].split())))
dig.sort()
rows=[]
ROWFIX={}; rowfixed=[]; rowmiss=[]            # fixes by hand to single rows, where a checker named a row and gave no corrected row
if os.path.exists(f'{V}/row-fixes.json'):
    for x in json.load(open(f'{V}/row-fixes.json',encoding='utf8')): ROWFIX.setdefault((x['package'],x['index']),[]).append(x)
for key,(w,v) in packs.items():
    F=faults_of(v,'row')
    for i,r in enumerate(w.get('obl_rows',[])):
        f=F.get(i)
        if f and f.get('verdict')=='drop': continue
        if f and f.get('new_text'): r=f['new_text']
        r=' '.join(r.split())
        for x in ROWFIX.get((key,i),[]):
            if r.count(x['old'])==1: r=r.replace(x['old'],x['new']); rowfixed.append((key,i))
            else: rowmiss.append((key,i,x['old'][:60]))
        if r.count('|')>=8: rows.append((key, r))
audit=[]                                       # rows of programs against reports from the packages of the other program files
for key,(w,v) in packs.items():
    F=faults_of(v,'audit')
    for i,r in enumerate(w.get('audit_rows',[])):
        f=F.get(i)
        if f and f.get('verdict')=='drop': continue
        if f and f.get('new_text'): r=f['new_text']
        r=' '.join(r.split())
        if r.count('|')>=6: audit.append((key, r))
json.dump(dict(digests=dig, rows=rows, audit=audit), open(f'{V}/drive-digests-rows.json','w'), indent=1)
json.dump(applied, open(f'{V}/drive-applied.json','w'), indent=1); json.dump(notapplied, open(f'{V}/drive-not-applied.json','w'), indent=1)
import collections
print('packages:', list(packs)); print('applied', len(applied), dict(collections.Counter((a['package'],a['kind']) for a in applied)))
print('not applied', len(notapplied), dict(collections.Counter(a['why'][:28] for a in notapplied)))
print('by hand applied', hand, '| by hand not found:', handmiss)
print('digests', len(dig), '| rows', len(rows), '| rows fixed by hand', len(rowfixed), '| row fixes that found no place:', rowmiss)
if not dry:
    for p in PARTS: open(f'{V}/{p}.md','w',encoding='utf8').write(text[p])
