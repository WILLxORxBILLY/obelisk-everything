# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 1: order, provenance, per-call hashes (no reader call)
import json, hashlib, sys, collections, os
R = sys.argv[1]
J = lambda f: [json.loads(l) for l in open(os.path.join(R, f))]
sha = lambda s: hashlib.sha256(s.encode('utf-8')).hexdigest()
reads = J('reads_log.jsonl')
plan = json.load(open(os.path.join(R, 'plan_reads.json')))
blinded = {b['oid']: b for b in J('blinded.jsonl')[1:]}
prov = {p['unit_id']: p for p in J('provisions.jsonl') if 'unit_id' in p}
# frozen template from the reader protocol, re-extracted independently
RP = os.path.join(os.path.dirname(R), '20261022-ratification-reader', 'PROTOCOL.md')
raw = open(RP, 'rb').read(); print('RP sha', hashlib.sha256(raw).hexdigest()[:12])
sec = raw.decode().split('### 6.1 ', 1)[1].split('### 6.2 ', 1)[0]
default = sec.split('**Default text (D7 option 2).**', 1)[1].split('**Option-1 text.**', 1)[0]
tpl = '\n'.join(l[2:] for l in default.splitlines() if l.startswith('> '))
gr = json.load(open(os.path.join(R, 'gate_result.json')))
print('template sha matches gate prompt_sha256:', sha(tpl) == gr.get('prompt_sha256'), gr.get('version'), gr.get('passed'))
expected = [f'{o}#r{r}' for r in range(1, 6) for o in plan['jitter_order']] + list(plan['single_order'])
got = [x['item'] for x in reads]
print('n expected', len(expected), 'n got', len(got), 'set equal', set(expected) == set(got), 'dupes', len(got) - len(set(got)))
# dispatch order: sort by start time
by_start = [x['item'] for x in sorted(reads, key=lambda x: x['start_utc'])]
print('log order == plan order:', got == expected, '; start-time order == plan order:', by_start == expected)
# all jitter before singles?
lastj = max(x['start_utc'] for x in reads if '#' in x['item']); firsts = min(x['start_utc'] for x in reads if '#' not in x['item'])
print('last jitter start', lastj, 'first single start', firsts, lastj <= firsts)
bad_u = bad_s = 0
for x in reads:
    o = x['item'].split('#')[0]; b = blinded[o]
    if x['user_text_sha256'] != sha(b['shown']) or b['shown_sha256'] != sha(b['shown']): bad_u += 1
    sp = tpl.replace('{provision text(s), verbatim}', ' '.join(prov[u]['text'] for u in b['provision_units']))
    if x['system_prompt_sha256'] != sha(sp): bad_s += 1
print('user-text hash mismatches', bad_u, 'system-prompt hash mismatches', bad_s)
# continuity of time / concurrency
ivs = sorted((x['start_utc'], x['end_utc']) for x in reads)
import datetime as dt
P = lambda s: dt.datetime.fromisoformat(s.replace('Z', '+00:00'))
ev = sorted([(P(a), 1) for a, b in ivs] + [(P(b), -1) for a, b in ivs], key=lambda e: (e[0], e[1]))
cur = mx = 0
for t, d in ev:
    cur += d; mx = max(mx, cur)
print('max in flight', mx)
gaps = [(P(ivs[i+1][0]) - P(ivs[i][0])).total_seconds() for i in range(len(ivs)-1)]
print('largest gap between starts (s)', max(gaps))
# raw reply vs parsed
mism = sum(1 for x in reads if json.loads(x['raw_reply'].strip().strip('`').replace('json\n','',1)) != x['parsed']) if False else None
cnt = 0
for x in reads:
    try:
        if json.loads(x['raw_reply']) != x['parsed']: cnt += 1
    except Exception: cnt += 1000
print('raw_reply != parsed (or unparsable)', cnt)
print('outside-range scores', sum(1 for x in reads if not (0 <= x['parsed']['height'] <= 9 and 0 <= x['parsed']['departure'] <= 4)))
# gate log
g = J('gate_log.jsonl')
print('gate log n', len(g), collections.Counter(x.get('final') for x in g), collections.Counter(x.get('attempt') for x in g),
      collections.Counter(x['init']['model'] for x in g), collections.Counter(x['request_check']['n_requests'] for x in g),
      sum(1 for x in g if x['request_check']['reasons']), sum(1 for x in g if not x['conditions_ok']))
print('gate window', min(x['start_utc'] for x in g), max(x['end_utc'] for x in g))
s = sorted(g, key=lambda x: x['start_utc']); print('first gate call', s[0]['item'], s[0]['start_utc'], s[0]['end_utc'], '| second start', s[1]['start_utc'])
print('gate before reads:', max(x['end_utc'] for x in g) < min(x['start_utc'] for x in reads))
v = J('verify_calls.jsonl'); e = J('explore_calls.jsonl'); v1 = J('verify_calls-run1-stopped.jsonl')
print('verify', len(v), 'explore', len(e), 'verify run1', len(v1))
print('all request shas distinct across gate+reads', len({h for x in g + reads for h in x['request_check']['request_sha256']}))
