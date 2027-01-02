"""Replay the production graph, echoes and integrated charge rows. Word literals inherited from III."""
from pathlib import Path
from itertools import product
import subprocess,hashlib,sys,json
assert __debug__
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
def run(name,lines,fail=()):
    src=out/(name+'.obl')
    src.write_text('\n'.join(lines)+'\n')
    def evaluate():
        r=subprocess.run([exe,'run',src],capture_output=True)
        assert r.returncode==(2 if fail else 0),(name,r.stderr[:400],r.stdout[:280])
        return r.stdout
    raw=evaluate()
    assert evaluate()==raw
    (out/(name+'.json')).write_bytes(raw)
    obj=json.loads(raw)['payload']
    assert obj['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    res=obj['result']
    js=res['judgments']
    bad=[j['index'] for j in js if not j['satisfied']]
    assert bad==list(fail),(name,bad)
    print(name,len(js),'judgments, rejected',bad)
    return res['values'],js
def arr(xs):return '['+','.join(map(str,xs))+']'
import itertools
prior=Path('../closure/data/Transitions.obl').read_text().splitlines()
v,js=run('Hits',prior)
frame=[1,2,5,34,63,69,185,209]
def label(s):
    x=0
    for i,a in enumerate(frame):
        if s>>i&1:x^=a
    return x
idx={label(s):s for s in range(256)}
G=[]
for j in range(256):
    nbrs=[idx[v[f'u{i}a{j}']['coord']] for i in range(7)]
    G.append([k for k in nbrs if k!=j])
assert G==json.loads(Path('../closure/data/bank.json').read_text())['G']
(out/'graph.json').write_text(json.dumps(G)+'\n')
names=[s for s in Path('../selection/data/Witness.obl').read_text().splitlines() if s.startswith('word ')]
header=[prior[0],'read z = [0]']+names
def letter_product(w):
    it=iter(w)
    a='g'+str(int(next(it))-1)
    for i in it:a='enact('+a+',g'+str(int(i)-1)+')'
    return a
def charge(a):return f'enact(enact({a},{a}),"sign")'
code=header.copy()
basis=Path('basis.tsv').read_text().splitlines()[1:]
assert len(basis)==1793
for row in basis:
    w,_,b=row.split()
    code.append(f'prove force(z,0,[{charge(letter_product(w))}],{b})')
v,js=run('Echo',code)
assert len(js)==1793
# Source rows are m=4 pure hit returns from 85. One charge response per probe path.
def walks(m):
    p=[(85,)]
    for _ in range(m):p=[w+(y,) for w in p for y in G[w[-1]]]
    return [w[1:-1] for w in p if w[-1]==85]
words=walks(4)
print('four-step returns',len(words))
# Choose a small separating menu on the full four-step fibre. Replay actual squared word values.
def q(x):return int(x.bit_count()%4 in (1,2))
def response(w,y):return sum(q(a^b) for a,b in zip(w,y))%2
menu=[words[j] for j in [10,43,27,55,35,42,96,49]]
def wm(x):
    if x==0:return 'enact(g0,enact(g0,"inv"))'
    return letter_product([j+1 for j in range(8) if x>>j&1])
code=header.copy()
diffs=sorted({a^b for w in words for y in menu for a,b in zip(w,y)})
for x in diffs:code.append(f'word u{x} = {wm(x)}')
def Q(x):return charge('u'+str(x))
def reading(v):
    a,b,c=v
    return 'other('+Q(a)+',other('+Q(b)+','+Q(c)+'))'
cols=[]
for j,y in enumerate(menu):
    name='ans'+str(j);cols.append(name)
    code+=['read '+name+' = '+arr(reading([a^b for a,b in zip(w,y)]) for w in words)]
for j in range((len(words)-1).bit_length()):
    code+=['prove covers('+arr(cols)+','+arr((i>>j)&1 for i in range(len(words)))+')']
for c in cols:code+=['refute covers('+arr([a for a in cols if a!=c])+','+c+')']
v,js=run('Returns',code)
assert [[response(w,y) for w in words] for y in menu]==[v[k] for k in cols]
(out/'menu.json').write_text(json.dumps(dict(paths=words,menu=menu))+'\n')
print('separating comparison rows used',len(cols))
# A repeated time slot fuses cuts 1 and 3. Two histories differing on both are then identical.
w0=(86,85,86);w1=(89,85,89)
assert w0 in words and w1 in words
# Fuse cuts 1 and 3, then keep cut 2 separately. Compare against the identity wiring.
y=next(v for v in words if response(w0,v)!=response(w1,v))
diff=[[a^b for a,b in zip(w,y)] for w in [w0,w1]]
code=header+['word u'+str(x)+' = '+wm(x) for x in sorted({j for a,b,c in diff for j in [a,b,c,a^c]})]
code+=['read pooled = '+arr('other('+Q(a^c)+','+Q(b)+')' for a,b,c in diff),'read fine = '+arr(reading(u) for u in diff),
       'refute covers(pooled,fine)','prove covers(pooled,fine)']
v,js=run('Lost',code,[1])
assert js[0]['evidence']['collision']==[0,1]
print('Lost probe',y,'full',v['fine'],'pooled',v['pooled'])
