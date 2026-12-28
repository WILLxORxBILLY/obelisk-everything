"""Write the evidence records that the thread cites to one file and check each stored quote word for word against its source file.
usage: python3 -I t_cited.py"""
import json, re, subprocess, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
body = open(S + '/bw/t/THREAD-body.md', encoding='utf8').read()
IDRX = r'[A-Za-z0-9][A-Za-z0-9._-]*-[A-Za-z0-9._-]*\d[A-Za-z0-9._-]*'
ids = sorted(set(i for c in re.findall(r'\[((?:' + IDRX + r')(?:\s*,\s*(?:' + IDRX + r'))*)\]', body) for i in re.split(r'\s*,\s*', c)))
ids = [i for i in ids if i in E]
out = S + '/bw/t/THREAD-cited.jsonl'
with open(out, 'w', encoding='utf8') as fh:
    for i in ids:
        e = dict(E[i]); e['id'] = i; fh.write(json.dumps(e, ensure_ascii=False) + '\n')
print('cited records:', len(ids))
r = subprocess.run([sys.executable, '-I', S + '/tools/bw_check.py', out, '--field', 'quote', '--show', '12'], capture_output=True, text=True)
print(r.stdout[-2500:])
