aude-0/s/264500764425/scratchpad/trace22 && python3 - <<'E'
import json,hashlib,html
p='/root/.claude/projects/-home-user-obelisk-everything/04fddef5-4a21-52df-9f18-fea18c440a32.jsonl'
body=None
for line in open(p,encoding='utf-8'):
if '# Audit of ENACT.md' in line:
    d=json.loads(line)
    stack=[d]
    while stack:
        o=stack.pop()
        if isinstance(o,str):
            if '# Audit of ENACT.md' in o: body=o
        elif isinstance(o,dict): stack+=o.values()
        elif isinstance(o,list): stack+=o
s=body
a=s.find('\n    =====\n'); b=s.find('\n    =====',a+10)
seg=s[a+11:b]
lines=seg.split('\n'); out='\n'.join(l[4:] if l.startswith('    ') else l for l in lines)
for c in (out, out+'\n', html.unescape(out), html.unescape(out)+'\n'):
print(len(c.encode()), hashlib.sha256(c.encode()).hexdigest()[:16])
open('AUDIT5.md','w').write(html.unescape(out)+'\n')

