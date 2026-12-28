# Agent-written, 2026-12-23. Reads every loose .obl file in the repo (text only, nothing is run), drops exact copies,
# strips comments and strings, and counts which files use which word. Run from the repo root: python3 -I obl-20261223/checks/obl_census.py
import os,re,hashlib,collections
W='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
OLD='state action allow keep wire let probe type assume apply seq par return by cert recover least checkpoint protocol interface observe relation'.split()
seen={}; total=0
for d,ds,fs in os.walk('.'):
    if d.startswith('./.git'): ds[:]=[]; continue
    for f in fs:
        if f.endswith('.obl'):
            total+=1; b=open(os.path.join(d,f),'rb').read(); seen.setdefault(hashlib.sha256(b).hexdigest(),(os.path.join(d,f),b))
use=collections.Counter(); old=collections.Counter(); core=0; nomodel=[]; sets=collections.Counter(); oldfiles=[]
core8=set('case read other change covers force prove refute'.split())
for p,b in seen.values():
    t=b.decode('utf8','replace'); t=re.sub(r'/\*.*?\*/',' ',t,flags=re.S); t=re.sub(r'(#|//)[^\n]*',' ',t); t=re.sub(r'"[^"\n]*"',' ',t)
    head=set(re.findall(r'(?:^|[;{}\n])\s*([A-Za-z_]+)',t)); call=set(re.findall(r'\b([A-Za-z_]+)\s*\(',t)); names=head|call
    ws={w for w in W if w in names or (w in('compare','case','port') and re.search(r'\b%s\b'%w,t))}
    os_={w for w in OLD if w in head or w=='recover' and w in call}
    for w in ws: use[w]+=1
    for w in os_: old[w]+=1
    if os_: oldfiles.append((p,sorted(os_)))
    if 'model' not in ws: nomodel.append(p)
    if ws<=core8|{'model'}: core+=1
print('loose .obl files',total,'| distinct',len(seen))
print('distinct files that open with model:',use['model'],'| without:',len(nomodel))
print('distinct files that use only model + the eight finite-1 words:',core)
for i,w in enumerate(W,1): print(f'{i:2d} {w:11s}{use[w]:5d}')
print('older words in statement position:',dict(old)); 
for p,o in oldfiles[:12]: print('  ',p,o)
for p in nomodel[:15]: print('  no model:',p)
