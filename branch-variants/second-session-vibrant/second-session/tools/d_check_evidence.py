"""Check every evidence quote inside a JSON file word for word against its source file.
usage: python3 -I d_check_evidence.py FILE.json   (any object with keys file + quote, anywhere in the JSON, is checked)"""
import json, sys, subprocess, tempfile, os
S = '/tmp/claude-0/s/359679107335/scratchpad'
ev = []
def walk(o):
    if isinstance(o, dict):
        if isinstance(o.get('file'), str) and isinstance(o.get('quote'), str): ev.append(o)
        for v in o.values(): walk(v)
    elif isinstance(o, list):
        for v in o: walk(v)
walk(json.load(open(sys.argv[1], encoding='utf8')))
t = tempfile.NamedTemporaryFile('w', suffix='.jsonl', delete=False, dir=S + '/bw/scripts', encoding='utf8')
for i, e in enumerate(ev): t.write(json.dumps({'id': f'ev{i+1:03d}', 'quote': e['quote'], 'file': e['file']}, ensure_ascii=False) + '\n')
t.close()
print('evidence quotes found:', len(ev))
r = subprocess.run([sys.executable, '-I', S + '/tools/bw_check.py', t.name, '--field', 'quote', '--show', '40'])
os.unlink(t.name); sys.exit(r.returncode)
