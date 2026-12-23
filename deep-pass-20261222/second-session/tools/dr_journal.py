#!/usr/bin/env python3
"""Save the results of the writers and checkers of the Drive round from the workflow journals.
usage: dr_journal.py <workflow transcript dir> [...]   -> bw/dr/out/KEY.writer.json, KEY.verify.json, readers.json"""
import sys, json, os, glob
S='/tmp/claude-0/s/359679107335/scratchpad'; O=S+'/bw/dr/out'
readers={}
if os.path.exists(O+'/readers.json'): readers=json.load(open(O+'/readers.json'))
nw=nv=0
for d in sys.argv[1:]:
    j=os.path.join(d,'journal.jsonl')
    if not os.path.exists(j): print('no journal', d); continue
    for line in open(j,encoding='utf8'):
        try: o=json.loads(line)
        except Exception: continue
        r=o.get('result') if isinstance(o,dict) else None
        if not isinstance(r,dict): continue
        if 'list_id' in r: readers[r['list_id']]=r
        elif 'replacements' in r and 'package' in r:
            json.dump(r, open(f"{O}/{r['package']}.writer.json",'w'), indent=1); nw+=1
        elif 'faults' in r and 'package' in r:
            json.dump(r, open(f"{O}/{r['package']}.verify.json",'w'), indent=1); nv+=1
json.dump(readers, open(O+'/readers.json','w'), indent=1)
print('readers', len(readers), '| writers saved', nw, '| checkers saved', nv)
