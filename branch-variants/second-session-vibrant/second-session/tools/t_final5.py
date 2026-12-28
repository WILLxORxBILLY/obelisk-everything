#!/usr/bin/env python3
"""Last step of the apply chain of version 5. Run after t_apply5.py and t_b67.py.
1. the corrections of the last check (v5/final-check.json: part, old, new or DROP), on all parts, the two new steps included;
2. the changes of the packages that were written after the last check began (HOLD in t_apply5.py), with their checkers' corrections.
Writes v5/final-check-applied.json."""
import json, os, sys
S='/tmp/claude-0/s/359679107335/scratchpad'; V=S+'/bw/t/v5'; O=S+'/bw/dr/out'
PARTS=['A1','A2a','A2b','A2c','B1','B2','B3','B4','B5','B6','B7','C1','C2','C2b','C3','C4']
text={p: open(f'{V}/{p}.md',encoding='utf8').read() for p in PARTS}
ok=[]; bad=[]
def part_of(p):
    p=(p or '').strip().replace('.md','')
    return p if p in text else None
fc=f'{V}/final-check.json'
if os.path.exists(fc):
    for i,f in enumerate(json.load(open(fc,encoding='utf8'))):
        if f.get('skip'): bad.append(dict(kind='last check', index=i, share=f.get('share'), part=f.get('part'), why='left out by hand: '+f.get('skip'), old=f.get('old','')[:160])); continue
        part=part_of(f.get('part')); old=f.get('old',''); new=f.get('new','')
        n=text[part].count(old) if part and old.strip() else 0
        if n!=1: bad.append(dict(kind='last check', index=i, share=f.get('share'), part=f.get('part'), severity=f.get('severity'), why=f'old text occurs {n} times', old=old[:240], new=new, reason=f.get('reason','')[:300])); continue
        if new.strip()=='DROP': new=''
        text[part]=text[part].replace(old,new); ok.append(dict(kind='last check', index=i, share=f.get('share'), part=part, severity=f.get('severity'), reason=f.get('reason','')[:300], new=new[:160]))
OV={}
if os.path.exists(f'{V}/overrides.json'):
    for o in json.load(open(f'{V}/overrides.json',encoding='utf8')): OV[(o['package'], o['index'])]=o
for key in ('MULTI','ROUT','PUB','REG','PGLA','PGCO','PGLB','PGOA','PGOB','PGOC','PGOU','PGRE'):
    wf=f'{O}/{key}.changes.json'; vf=f'{O}/{key}.verify.json'
    if not (os.path.exists(wf) and os.path.exists(vf)): print('not in yet (no checked changes):', key); continue
    w=json.load(open(wf,encoding='utf8')); v=json.load(open(vf,encoding='utf8'))
    F={f['index']:f for f in v.get('faults',[]) if f.get('entry_kind')=='replacement'}
    for phase in ('correction','addition'):
        for i,r in enumerate(w.get('replacements',[])):
            if r.get('kind')!=phase: continue
            part=part_of(r.get('part')); old=r.get('old',''); new=r.get('new',''); f=F.get(i); o=OV.get((key,i))
            if f and f.get('verdict')=='drop': bad.append(dict(kind=key, index=i, part=r.get('part'), why='dropped by the checker')); continue
            if f and f.get('new_text'): new=f['new_text']
            if o and o.get('skip'): bad.append(dict(kind=key, index=i, part=r.get('part'), why='left out by hand: '+o.get('why',''))); continue
            if o: old=o.get('old',old); new=o.get('new',new)
            if part in ('B6','B7'): bad.append(dict(kind=key, index=i, part=part, why='the two new steps are built by script; no replacement is taken for them', new=new[:300])); continue
            n=text[part].count(old) if part and old.strip() else 0
            if n!=1: bad.append(dict(kind=key, index=i, part=r.get('part'), why=f'old text occurs {n} times', old=old[:240], new=new)); continue
            text[part]=text[part].replace(old,new); ok.append(dict(kind=key, index=i, part=part, phase=phase, new=new[:160]))
# the same sentences stand in PROGRAMS.md (its opening, the paragraph of part 1, its rows): they get the same corrections
import subprocess
R='/home/user/obelisk-everything/deep-pass-20261222/second-session'
pb=S+'/bw/t/PROGRAMS-body.md'; npg=0
if os.path.exists(pb) and os.path.exists(fc):
    body=open(pb,encoding='utf8').read()
    for f in json.load(open(fc,encoding='utf8')):
        if f.get('skip') or f.get('part') not in ('B7','C1'): continue
        old=f.get('old',''); new=f.get('new','')
        if old.strip() and body.count(old)==1:
            body=body.replace(old, '' if new.strip()=='DROP' else new); npg+=1
    if '--dry' not in sys.argv:
        open(pb,'w',encoding='utf8').write(body)
        r=subprocess.run(['python3','-I',S+'/tools/e_check_doc.py',pb,'--sources',S+'/bw/t/PROGRAMS-sources.md'],capture_output=True,text=True)
        src=open(S+'/bw/t/PROGRAMS-sources.md',encoding='utf8').read()
        open(R+'/PROGRAMS.md','w',encoding='utf8').write(body.rstrip()+'\n\n'+src)
        print('PROGRAMS.md:', r.stdout.strip().split('\n')[0][:200])
print('corrections of the last check that also went into PROGRAMS.md:', npg)
json.dump(dict(applied=ok, not_applied=bad), open(f'{V}/final-check-applied.json','w'), indent=1, ensure_ascii=False)
import collections
print('applied', len(ok), dict(collections.Counter(a['kind'] for a in ok)), '| not applied', len(bad), dict(collections.Counter((b['kind'], b['why'][:26]) for b in bad)))
if '--dry' not in sys.argv:
    for p in PARTS: open(f'{V}/{p}.md','w',encoding='utf8').write(text[p])
