"""tracker #95 review probe (starscream): RESULTS.md §8's numbers against the committed records. No call, no write.
Gate anchors only (no essay was read by R2)."""
import json, os, statistics as st
HERE = os.path.dirname(os.path.abspath(__file__)); R1D = os.path.join(os.path.dirname(HERE), '20261028-direction-check-run')
jl = lambda p: [json.loads(l) for l in open(p) if l.strip()]
plan = json.load(open(os.path.join(R1D, 'plan_gate.json')))['anchors']
key = {d['oid']: d for d in jl(os.path.join(R1D, 'gate_key.jsonl')) if 'oid' in d}
blinded = {d['oid']: d for d in jl(os.path.join(R1D, 'blinded.jsonl')) if 'oid' in d}
r1 = {r['item'][8:]: r for r in jl(os.path.join(R1D, 'gate_log.jsonl')) if r['item'].startswith('gate:v1:')}
r2 = {r['item'][8:]: r for r in jl(os.path.join(HERE, 'gate_log.jsonl'))}
st1 = jl(os.path.join(HERE, 'gate_log-run1-stopped.jsonl'))[0]
cap = jl(os.path.join(HERE, 'capture_sonnet_calls.jsonl'))[0]
inp = lambda r: sum(r['result_meta']['usage'].get(k, 0) for k in ('input_tokens', 'cache_creation_input_tokens', 'cache_read_input_tokens'))
th = lambda r: ((r['result_meta']['usage'].get('output_tokens_details') or {}).get('thinking_tokens'))
print('first R2 call', r2['x0630']['item'], 'input', inp(r2['x0630']), '; R1 same item', inp(r1['x0630']), '; stopped', inp(st1))
for n, d in (('R2', r2), ('R1', r1)):
    lat = [d[o]['latency_s'] for o in plan]; out = [d[o]['result_meta']['usage']['output_tokens'] for o in plan]
    cost = sum(d[o]['result_meta']['total_cost_usd'] for o in plan); thk = [th(d[o]) for o in plan]
    h = [d[o]['parsed']['height'] for o in plan]
    print(f'{n}: latency median {st.median(lat):.2f} range {min(lat):.2f}-{max(lat):.2f} sum {sum(lat):.2f}; output {min(out)}-{max(out)} '
          f'median {st.median(out)} sum {sum(out)}; thinking {thk}; reply-only {sorted(o - (t or 0) for o, t in zip(out, thk))[:1]}..'
          f'{sorted(o - (t or 0) for o, t in zip(out, thk))[-1:]}; cost {cost:.5f}; heights median {st.median(h)} mean {st.mean(h):.2f}')
c2 = sum(r2[o]['result_meta']['total_cost_usd'] for o in plan); c1 = sum(r1[o]['result_meta']['total_cost_usd'] for o in plan)
print('ratio', round(c2 / c1, 1), '; replicate so far', round(c2 + cap['total_cost_usd'] + st1['result_meta']['total_cost_usd'], 5),
      '; capture', cap['total_cost_usd'], '; stopped', st1['result_meta']['total_cost_usd'])
for o in plan:
    a, b = r1[o]['parsed'], r2[o]['parsed']
    f = lambda p: '/'.join(str(p[k]) for k in ('kind', 'height', 'departure', 'stance'))
    print(f"{key[o]['unit_id']:11} {o} exp {key[o]['expected_option_2']:4} R1 {f(a):22} R2 {f(b):22} LG R1 {a['lg']:+d} R2 {b['lg']:+d} "
          f"units {blinded.get(o, {}).get('provision_units')}")
for o in ('x0277', 'x0689'):
    print(key[o]['unit_id'], 'R2 note:', r2[o]['parsed']['note'])
print('R1 x0630 note:', r1['x0630']['parsed']['note'])
