# Add checked evidence records (JSONL files given as arguments) to the evidence index.
import json, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json')); n = 0
for p in sys.argv[1:]:
    src = 'second-session second check' if 'K-evidence' in p else 'second-session reader (files new in the live Drive, 2026-12-22 22:53 UTC)'
    for l in open(p, encoding='utf8'):
        if not l.strip(): continue
        e = json.loads(l); i = e.get('id')
        if not i: continue
        E[i] = dict(src=src, quote=e.get('quote'), file=e.get('file'), line=e.get('line'), date=e.get('date'), speaker=e.get('speaker'), claim=e.get('claim'), topic=e.get('topic')); n += 1
import os
tmp = S + '/bw/d/evidence.json.tmp'
json.dump(E, open(tmp, 'w'), ensure_ascii=False)
os.replace(tmp, S + '/bw/d/evidence.json')
print('added or replaced', n, '| index size', len(E))
