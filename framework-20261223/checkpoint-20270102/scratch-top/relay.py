# usage: relay.py KEY  (reads want.txt: name|mark|open|close|hashprefix per line); restores files relayed by another session
import json,html,hashlib,sys
p='/root/.claude/projects/-home-user-obelisk-everything/04fddef5-4a21-52df-9f18-fea18c440a32.jsonl'
key=sys.argv[1]
want=[l.rstrip('\n').split('|') for l in open('want.txt') if l.strip()]
msgs=set()
for line in open(p,encoding='utf-8'):
    if key not in line: continue
    d=json.loads(line); st=[d]
    while st:
        o=st.pop()
        if isinstance(o,str) and any(w[1] in o for w in want): msgs.add(o)
        elif isinstance(o,dict): st+=o.values()
        elif isinstance(o,list): st+=o
def conv(t):
    t=t.replace('<-, ','\x10')
    P={'<;>':'\x01','|>':'\x02',' >>> ':'\x03',' <<< ':'\x04','>=':'\x05','<=':'\x06','=>':'\x07','->':'\x08','<-':'\x0b',' < ':'\x0c',' > ':'\x0e'}
    for k,v in P.items(): t=t.replace(k,v)
    t=t.replace('<','⟨').replace('>','⟩')
    for k,v in P.items(): t=t.replace(v,k)
    return t.replace('\x10','⟨-, ')
for name,mark,op,cl,h in want:
    op=op.replace('\\n','\n'); cl=cl.replace('\\n','\n'); ok=False
    for s in msgs:
        i=s.find(mark)
        if i<0: continue
        a=s.rfind(op,0,i)+len(op); b=s.find(cl,a)
        lines=s[a:b].split('\n')
        if any(l and not l.startswith('    ') for l in lines): continue
        raw='\n'.join(l[4:] for l in lines)+'\n'
        for t in (html.unescape(raw),conv(html.unescape(raw))):
            if hashlib.sha256(t.encode()).hexdigest().startswith(h): open(name,'w').write(t); ok=True; break
        if ok: break
    print(name,'MATCH' if ok else 'NO MATCH')
