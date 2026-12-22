import json, sys, collections
f = sys.argv[1]
uses = {}; results = {}
order = []
for line in open(f):
    try: o = json.loads(line)
    except Exception: continue
    msg = o.get('message') or {}
    c = msg.get('content')
    if not isinstance(c, list): continue
    for b in c:
        if b.get('type') == 'tool_use':
            uses[b['id']] = (b['name'], b.get('input')); order.append(b['id'])
        elif b.get('type') == 'tool_result':
            cc = b.get('content')
            if isinstance(cc, list):
                cc = '\n'.join(x.get('text','') for x in cc if isinstance(x, dict))
            results[b['tool_use_id']] = cc
cnt = collections.Counter(uses[i][0] for i in order)
print(cnt)
out = []
for i in order:
    n, inp = uses[i]
    if 'founding' in n:
        out.append({'id': i, 'name': n.split('__')[-1], 'input': inp, 'result': results.get(i)})
json.dump(out, open(sys.argv[2], 'w'))
print(len(out))
