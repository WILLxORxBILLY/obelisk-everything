"""tracker #95 review probe (starscream): the restarted gate's records, recounted independently. No call, no write.
G0 from gate_key.jsonl's own expected_option_2 ranges (not stepclass88), per-call conditions and provenance, the
stopped run's files by hash, calls_spent, the clock; and R1's gate anchors beside R2's (departure, height, output tokens).
Gate anchors only: no essay paragraph exists for R2, and nothing here is a step size."""
import hashlib, json, os, re, statistics as st, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.dont_write_bytecode = True
R1D = os.path.join(os.path.dirname(HERE), '20261028-direction-check-run')
jl = lambda p: [json.loads(l) for l in open(p) if l.strip()]
key = {k['oid']: k for k in jl(os.path.join(R1D, 'gate_key.jsonl')) if 'oid' in k}
def inrange(x, spec):
    spec = spec.replace(' ', '')
    if spec.startswith('<='): return x <= int(spec[2:])
    if spec.startswith('>='): return x >= int(spec[2:])
    if '-' in spec: a, b = spec.split('-'); return int(a) <= x <= int(b)
    return x == int(spec)
def anchors(log):
    out = {}
    for r in jl(log):
        oid = r['item'].split(':')[-1]
        k = key.get(oid)
        if k and k['role'] == 'gate_anchor' and r['item'].startswith('gate:v1:'):
            u = (r.get('result_meta') or {}).get('usage') or {}
            out[k['unit_id']] = dict(dep=r['parsed']['departure'] if r.get('parsed') else None,
                                    h=r['parsed']['height'] if r.get('parsed') else None,
                                    exp=k['expected_option_2'], out=u.get('output_tokens'), rec=r)
    return out
r2 = anchors(os.path.join(HERE, 'gate_log.jsonl')); r1 = anchors(os.path.join(R1D, 'gate_log.jsonl'))
recs = jl(os.path.join(HERE, 'gate_log.jsonl'))
print('R2 gate records', len(recs), '; anchors', len(r2), '; items', sorted({r['item'].split(':')[1] for r in recs}))
bad = [u for u, a in r2.items() if not inrange(a['dep'], a['exp'])]
print('G0 recomputed from gate_key ranges: ', 'FAIL' if bad else 'PASS', '; out of range:', [(u, r2[u]['dep'], r2[u]['exp']) for u in bad])
print('R1 G0 recomputed the same way:', 'FAIL' if [u for u, a in r1.items() if not inrange(a['dep'], a['exp'])] else 'PASS')
print(f"{'anchor':12} {'exp':5} {'R1 dep':6} {'R2 dep':6} {'R1 h':5} {'R2 h':5} {'R1 out':6} {'R2 out':6}")
for u in sorted(r2):
    a, b = r1.get(u, {}), r2[u]
    print(f"{u:12} {b['exp']:5} {str(a.get('dep')):6} {str(b['dep']):6} {str(a.get('h')):5} {str(b['h']):5} {str(a.get('out')):6} {str(b['out']):6}")
print('R2 heights', sorted(b['h'] for b in r2.values()), '; R1 heights', sorted(a['h'] for a in r1.values()))
print('R2 output tokens median', st.median(b['out'] for b in r2.values()), 'range', min(b['out'] for b in r2.values()), max(b['out'] for b in r2.values()),
      '; R1 anchors median', st.median(a['out'] for a in r1.values()))
conds = {k for r in recs for k, v in r['conditions'].items() if not v}
print('conditions false anywhere:', conds or 'none', '; conditions_ok all:', all(r['conditions_ok'] for r in recs),
      '; request_check reasons:', {tuple(r['request_check'].get('reasons') or []) for r in recs}, '; diffs kept:', any(r['request_check'].get('diffs') for r in recs))
print('outcomes', {r['outcome'] for r in recs}, '; attempts', {r['attempt'] for r in recs})
print('settings recorded:', {(r.get('total_tokens_reminder'), r.get('total_tokens_reminder_budget')) for r in recs})
print('date lines', {r['date_line'] for r in recs}, '; versions', {r['init']['claude_code_version'] for r in recs},
      '; init model', {r['init']['model'] for r in recs}, '; modelUsage', {tuple(r['models_returned']) for r in recs},
      '; apiKeySource', {r['init']['apiKeySource'] for r in recs})
rl = [e['rate_limit_info'] for r in recs for e in r['rate_limit_events']]
print('rate-limit status', {i['status'] for i in rl}, '; overage in use', {i.get('isUsingOverage') for i in rl},
      '; five-hour', sorted({i['unifiedWindows']['five_hour']['utilization'] for i in rl}), '; seven-day', sorted({i['unifiedWindows']['seven_day']['utilization'] for i in rl}))
print('notional cost', round(sum(r['result_meta']['total_cost_usd'] for r in recs), 6), '; input tokens per call',
      sorted({(r['result_meta']['usage'].get('input_tokens', 0) + r['result_meta']['usage'].get('cache_creation_input_tokens', 0) + r['result_meta']['usage'].get('cache_read_input_tokens', 0)) for r in recs})[:4])
print('first call alone: first end', recs[0]['end_utc'], '; second start', sorted(r['start_utc'] for r in recs)[1])
print('const-p025 R2 note:', r2['const-p025']['rec']['parsed'].get('note'))
pins = {'gate_log-run1-stopped.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
        'stops-run1-stopped.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee',
        'gate-stdout-run1-stopped.txt': '4bde065a', 'gate-run-start-run1-stopped.txt': '3dc4e894',
        'gate_report-run1-stopped.txt': '811686b6', 'gate_result-run1-stopped.json': '978fce14'}
print('stopped-run files unchanged:', all(hashlib.sha256(open(os.path.join(HERE, f), 'rb').read()).hexdigest().startswith(s) for f, s in pins.items()))
stopped = jl(os.path.join(HERE, 'gate_log-run1-stopped.jsonl'))
print('stopped call item', stopped[0]['item'], '; same session id reused in the new log:', stopped[0]['init']['session_id'] in {r['init']['session_id'] for r in recs})
import runloop as RL
print('calls_spent (capture + stopped)', RL.calls_spent(), '; + gate records', len(recs), '= total', RL.calls_spent() + len(recs))
clk = jl(os.path.join(HERE, 'clock.jsonl'))
print('clock counted s', round(sum(c['counted_s'] for c in clk), 3), '; run-2 batches', [(c['calls'], c['counted_s']) for c in clk if c.get('run') == 2])
print('stops.jsonl exists:', os.path.exists(os.path.join(HERE, 'stops.jsonl')))
