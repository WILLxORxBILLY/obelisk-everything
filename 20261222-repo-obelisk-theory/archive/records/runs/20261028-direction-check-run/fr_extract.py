"""tracker #92: extract every Founding Reader tool call this agent made, byte for byte, from the agent's own
session transcript (the Claude Code JSONL the host writes), so no source text passes through the model's own
output. Writes:
  fetch_raw.jsonl  one record per call: tool name, input, tool_use id, timestamp, sha256 of the raw result
                   string, parsed status and source_version, and the raw result string itself;
  fetch_log.jsonl  the same without the raw result (the call log the brief asks for).
Stops (exit 1) if any call returned a source_version other than the pinned one, or the call count passes 2,000.
Run: python3 -I fr_extract.py <transcript.jsonl>
tracker #92
"""
import hashlib
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PIN = 'founding-source-1.4a74854da765'
CAP = 2000
PREFIX = 'mcp__plugin_the-founding-reader_the-founding-reader__'


def main(path):
    uses, results = {}, {}
    order = []
    for line in open(path, encoding='utf-8'):
        r = json.loads(line)
        c = (r.get('message') or {}).get('content')
        if not isinstance(c, list):
            continue
        for b in c:
            if b.get('type') == 'tool_use' and b.get('name', '').startswith(PREFIX):
                if b['id'] in uses:                       # the transcript can record one tool_use more than once
                    continue
                uses[b['id']] = {'tool': b['name'][len(PREFIX):], 'input': b['input'], 'tool_use_id': b['id'],
                                 'timestamp': r.get('timestamp')}
                order.append(b['id'])
            elif b.get('type') == 'tool_result' and b.get('tool_use_id') in uses and b['tool_use_id'] not in results:
                cc = b.get('content')
                if isinstance(cc, list):
                    cc = ''.join(x.get('text', '') for x in cc if x.get('type') == 'text')
                results[b['tool_use_id']] = cc
    bad, n = [], 0
    with open(os.path.join(HERE, 'fetch_raw.jsonl'), 'w', encoding='utf-8') as fr, \
            open(os.path.join(HERE, 'fetch_log.jsonl'), 'w', encoding='utf-8') as fl:
        for i, uid in enumerate(order, 1):
            u = dict(uses[uid])
            raw = results.get(uid)
            u['call_no'] = i
            u['result_sha256'] = hashlib.sha256(raw.encode('utf-8')).hexdigest() if raw is not None else None
            try:
                res = json.loads(raw)
                u['parsed_ok'] = True
                u['status'] = res.get('status')
                u['source_version'] = res.get('source_version')
                u['units'] = [x['unit_id'] for x in res.get('units', [])]
                u['next_offset'] = res.get('next_offset')
            except Exception as e:                            # noqa: BLE001
                u['parsed_ok'] = False
                u['status'] = f'unparsed: {e.__class__.__name__}'
                u['source_version'] = None
            if u['parsed_ok'] and u['source_version'] != PIN:
                bad.append((i, u['source_version']))
            fl.write(json.dumps(u, ensure_ascii=False) + '\n')
            u['result'] = raw
            fr.write(json.dumps(u, ensure_ascii=False) + '\n')
            n = i
    print(f'tracker #92 | Founding Reader calls extracted: {n}; source versions off the pin: {bad or "none"}')
    if bad or n > CAP:
        sys.exit(1)


if __name__ == '__main__':
    main(sys.argv[1])
