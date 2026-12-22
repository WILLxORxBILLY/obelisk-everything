"""Check sweep rows: every row must point to a real claim id of the first session. usage: python3 -I d_check_rows.py ROWS.jsonl"""
import json, sys, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
ALL = json.load(open(S + '/bw/d/all_claims.json'))
c = collections.Counter(); k = collections.Counter()
for n, l in enumerate(open(sys.argv[1], encoding='utf8'), 1):
    if not l.strip(): continue
    try: e = json.loads(l)
    except Exception: c['bad-json'] += 1; continue
    if e.get('claim') in ALL: c['ok'] += 1; k[e.get('kind')] += 1
    else: c['no-such-claim'] += 1; print('  no such claim:', n, e.get('claim'))
print(dict(c), dict(k)); sys.exit(0 if set(c) <= {'ok'} else 1)
