"""tracker #94 review probe (starscream): call metadata of the first reader's committed logs only.
Prints aggregates of latency, tokens, notional cost and rate-limit fields. Opens no key, prints no score,
no place and no step size. No reader call."""
import json, statistics as st, sys, os
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '20261028-direction-check-run')
def jl(p): return [json.loads(l) for l in open(os.path.join(D, p)) if l.strip()]
for name in ('gate_log.jsonl', 'reads_log.jsonl'):
    R = jl(name)
    lat = [r['latency_s'] for r in R]
    cost = sum((r.get('result_meta') or {}).get('total_cost_usd', 0) for r in R)
    u = [(r.get('result_meta') or {}).get('usage', {}) for r in R]
    inp = [x.get('input_tokens', 0) + x.get('cache_creation_input_tokens', 0) + x.get('cache_read_input_tokens', 0) for x in u]
    out = [x.get('output_tokens', 0) for x in u]
    util, over, status = [], set(), set()
    for r in R:
        for e in r.get('rate_limit_events') or []:
            i = e.get('rate_limit_info', {})
            status.add((i.get('status'), i.get('rateLimitType')))
            over.add((i.get('isUsingOverage'), i.get('overageStatus'), i.get('overageDisabledReason')))
            w = (i.get('unifiedWindows') or {})
            for k, v in w.items():
                util.append((k, v.get('utilization')))
    print(f'== {name}: n={len(R)}')
    print(f'  latency median {st.median(lat):.2f} s, p90 {sorted(lat)[int(.9*len(lat))]:.2f}, max {max(lat):.2f}, mean {st.mean(lat):.2f}')
    print(f'  notional total_cost_usd sum {cost:.4f}')
    print(f'  input tokens/call median {st.median(inp):.0f}, output tokens/call median {st.median(out):.0f}, mean out {st.mean(out):.0f}')
    print(f'  rate-limit statuses {sorted(status, key=str)}; overage fields {sorted(over, key=str)}')
    ks = sorted(set(k for k, _ in util))
    for k in ks:
        vs = [v for kk, v in util if kk == k and v is not None]
        print(f'  window {k}: utilization min {min(vs)} max {max(vs)}')
    s = min(r['start_utc'] for r in R); e = max(r['end_utc'] for r in R)
    print(f'  first start {s}, last end {e}')
    print(f'  date lines {sorted(set(r.get("date_line") for r in R))}; versions {sorted(set(r["init"].get("claude_code_version") for r in R if r.get("init")))}')
