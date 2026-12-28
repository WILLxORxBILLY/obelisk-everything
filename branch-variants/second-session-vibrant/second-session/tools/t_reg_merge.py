#!/usr/bin/env python3
"""Join the results of the two checkers of the register package into one file that the apply chain reads.
Checker A gives whole corrected texts for the short changes. Checker B gives corrections row by row for the two tables
(replacements 7 and 8): they are put into the text of each table here.
usage: python3 -I t_reg_merge.py   -> bw/dr/out/REG.verify.json"""
import json, os, sys
S='/tmp/claude-0/s/359679107335/scratchpad'; O=S+'/bw/dr/out'
w=json.load(open(O+'/REG.changes.json',encoding='utf8'))
a=json.load(open(O+'/REG.verify-a.json',encoding='utf8')) if os.path.exists(O+'/REG.verify-a.json') else None
b=json.load(open(O+'/REG.verify-b.json',encoding='utf8')) if os.path.exists(O+'/REG.verify-b.json') else None
if a is None or b is None: print('a checker has not returned:', 'A' if a is None else '', 'B' if b is None else ''); sys.exit(1)
faults=[f for f in a.get('faults',[]) if not (f.get('entry_kind')=='replacement' and f.get('index') in (7,8))]
miss=[]; n=0
for idx in (7,8):
    text=w['replacements'][idx]['new']; changed=0
    for f in b.get('faults',[]):
        if f.get('replacement_index')!=idx: continue
        old=f.get('old',''); new=f.get('new_text','')
        if text.count(old)!=1 or not old.strip(): miss.append((idx, 'fault', old[:70], text.count(old))); continue
        if new.strip()=='DROP': text=text.replace(old+'\n','') if text.count(old+'\n')==1 else text.replace(old,'')
        else: text=text.replace(old,new)
        changed+=1
    for r in b.get('rows_to_add',[]):
        if r.get('replacement_index')!=idx: continue
        aft=r.get('after','')
        if text.count(aft)!=1 or not aft.strip(): miss.append((idx, 'row to add', aft[:70], text.count(aft))); continue
        text=text.replace(aft, aft+'\n'+r['row'].strip()); changed+=1
    n+=changed
    if changed: faults.append(dict(entry_kind='replacement', index=idx, severity='see the second checker', verdict='fix', new_text=text, reason=f'{changed} corrections of the checker of the tables, row by row (REG.verify-b.json)'))
out=dict(package='REG', entries_checked=(a.get('entries_checked') or 0)+(b.get('rows_checked') or 0), faults=faults,
         bearing_verdict=a.get('bearing_verdict',''), missed_by_the_writer=a.get('missed_by_the_writer',''),
         verdict='Checker of the short changes: '+a.get('verdict','')+' Checker of the tables: '+b.get('verdict',''))
json.dump(out, open(O+'/REG.verify.json','w',encoding='utf8'), indent=1, ensure_ascii=False)
import collections
print('faults of checker A:', len(a.get('faults',[])), dict(collections.Counter((f.get('entry_kind'), f.get('severity'), f.get('verdict')) for f in a.get('faults',[]))))
print('faults of checker B:', len(b.get('faults',[])), dict(collections.Counter((f.get('replacement_index'), f.get('severity')) for f in b.get('faults',[]))), '| rows to add:', len(b.get('rows_to_add',[])), '| put into the tables:', n, '| found no place:', miss)
