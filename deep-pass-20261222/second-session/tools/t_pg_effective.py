#!/usr/bin/env python3
"""The changes of the eight packages of program cards as they stand after their own checkers: one file for the check across packages.
usage: python3 -I t_pg_effective.py  -> bw/dr/out/PG-effective.json"""
import json, os
S='/tmp/claude-0/s/359679107335/scratchpad'; O=S+'/bw/dr/out'
K=['PGLA','PGCO','PGLB','PGOA','PGOB','PGOC','PGOU','PGRE']
out=dict(replacements=[], rows=[], audit=[]); n=dict(fix=0, drop=0); missing=[]
for k in K:
    if not os.path.exists(f'{O}/{k}.verify.json'): missing.append(k); continue
    w=json.load(open(f'{O}/{k}.changes.json',encoding='utf8')); v=json.load(open(f'{O}/{k}.verify.json',encoding='utf8'))
    F={(f.get('entry_kind'), f.get('index')): f for f in v.get('faults',[])}
    def eff(kind, i, text):
        f=F.get((kind,i))
        if f and f.get('verdict')=='drop': n['drop']+=1; return None, 'dropped by its checker: '+f.get('reason','')[:200]
        if f and f.get('new_text'): n['fix']+=1; return f['new_text'], 'corrected by its checker ('+str(f.get('severity'))+')'
        return text, 'as written'
    for i,r in enumerate(w['replacements']):
        t,s=eff('replacement', i, r['new'])
        out['replacements'].append(dict(package=k, index=i, part=r['part'].replace('.md',''), kind=r['kind'], old=r['old'], new=t, state=s))
    for i,r in enumerate(w.get('obl_rows',[])):
        t,s=eff('row', i, r); out['rows'].append(dict(package=k, index=i, row=t, state=s))
    for i,r in enumerate(w.get('audit_rows',[])):
        t,s=eff('audit', i, r); out['audit'].append(dict(package=k, index=i, row=t, state=s))
json.dump(out, open(O+'/PG-effective.json','w',encoding='utf8'), indent=1, ensure_ascii=False)
print('packages without a checker yet:', missing, '| replacements', len(out['replacements']), 'rows', len(out['rows']), 'audit', len(out['audit']), '| corrected', n['fix'], 'dropped', n['drop'])
