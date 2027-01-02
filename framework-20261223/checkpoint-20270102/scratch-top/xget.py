import json,html,hashlib,sys
src=open('/tmp/claude-0/s/264500764425/scratchpad/relay.py').read()
exec(src[src.index('def conv'):src.index('for name,mark,op,cl,h in want:')])
p='/root/.claude/projects/-home-user-obelisk-everything/04fddef5-4a21-52df-9f18-fea18c440a32.jsonl'
key=sys.argv[1]
s=None
for line in open(p,encoding='utf-8'):
    if key not in line: continue
    d=json.loads(line); st=[d]
    while st:
        o=st.pop()
        if isinstance(o,str) and key in o and '```' in o: s=o;break
        elif isinstance(o,dict): st+=o.values()
        elif isinstance(o,list): st+=o
    if s: break
for l in open('want.txt'):
    name,mark,op,cl,h=l.rstrip('\n').split('|'); op=op.replace('\\n','\n'); cl=cl.replace('\\n','\n')
    i=s.find(mark); a=s.rfind(op,0,i)+len(op); b=s.find(cl,a)
    raw=s[a:b]
    if cl.startswith('\n    '): raw='\n'.join(x[4:] for x in raw.split('\n'))
    raw+='\n'
    u=html.unescape(raw); c=conv(u).replace("⟨:+","<:+")
    ok=False
    for t in (u,c,c.replace("⟨⟨'LEAN'","<<'LEAN'")):
        if hashlib.sha256(t.encode()).hexdigest().startswith(h): open(name,'w').write(t); print(name,'MATCH'); ok=True; break
    if not ok: print(name,'NO MATCH')
