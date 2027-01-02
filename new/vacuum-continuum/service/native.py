"""Original interpreter, J8 rooted hits, two-ended insertion tests and a rewind counterexample."""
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
prefix=prior[:next(i for i,s in enumerate(prior) if s.startswith('case all'))]
def comp(mask,x):
    probe=mask^(255 if mask.bit_count()%2 else 0)
    return f'compare(s{probe},s{x})'
def xor(a,b):return f'other({a},{b})'
def arr(a):return '['+','.join(map(str,a))+']'
def right(i,a):return comp(256-(2<<i),a)
def left(i,a):return comp((1<<i)-1,a)
ws=list(itertools.permutations(range(8),3))
r=[];l=[];truth=[]
for i,j,k in ws:
    r.append(xor(right(j,1<<i),right(k,(1<<i)+(1<<j))))
    l.append(xor(right(k,1<<j),left(i,(1<<k)+(1<<j))))
    truth.append(((i>j)+(j>k)+(i>k))%2)
code=prefix+['read r = '+arr(r),'read l = '+arr(l),'read parity = '+arr(truth),
    'prove force(other(l,r),0,other(l,parity),0)','prove covers(l,parity)','prove covers(r,parity)',
    'prove covers(parity,l)','prove covers(parity,r)']
v,js=run('Ends',code)
assert v['r']==v['l']==truth
# 85 -- edge 1 or 2 -- return. Current records identical. Read x_1 at the middle.
a,b=G[85][:2]
assert (a,b)==(86,83)
code=prefix+['case before = [turn(p3,s85),turn(p7,s85)]',
 'case after = [turn(p3,turn(p3,s85)),turn(p7,turn(p7,s85))]',
 'read seen = compare(s254,before)','read endbit = compare(s254,after)',
 'read actor = [0,1]','refute covers(endbit,seen)','prove force(endbit,1,seen,"free")',
 'prove covers([endbit,actor],seen)']
v,js=run('Undo',code)
assert v['seen']==[0,1] and v['endbit']==[1,1]
run('Lost',code+['prove covers(endbit,seen)'],[3])
print('Two ends agree on all 336 triples. All 896 directed hits matched. Forgotten actor collision 86 vs 83.')
# Sixteen individual triple-equality deletions. Challenger j violates just row j.
words='312 213 214 215 216 217 218 182 281 381 481 581 681 781 321 832'.split()
rows=[]
for w in words:
    a,b,c=map(int,w)
    rows.append(([c-1] if a>b else [])+([a+7] if b>c else []))
# 14 direct pins and two equalities as specified by the chosen witness triples.
witness=[0]
for j in range(16):
    d=[0]*16
    for k,row in enumerate(rows):
        if len(row)==1:d[row[0]]=int(k==j)
    d[0]=d[10]^int(j==14)
    d[15]=d[1]^int(j==15)
    witness.append(sum(b<<i for i,b in enumerate(d)))
reads=['u'+str(i) for i in range(16)]
tests=['t'+w for w in words]
code=['model Slopes { case 17 }']
for i,x in enumerate(reads):code+=['read '+x+' = '+arr((z>>i)&1 for z in witness)]
for t,row in zip(tests,rows):
    code+=['read '+t+' = '+(reads[row[0]] if len(row)==1 else xor(*[reads[i] for i in row]))]
for i,t in enumerate(tests):
    code+=['prove covers('+arr(tests)+','+reads[i]+')',
           'refute covers('+arr(tests[:i]+tests[i+1:])+','+t+')']
v,js=run('Slopes',code)
for i,t in enumerate(tests):
    assert js[2*i+1]['evidence']['collision']==[0,i+1]
    assert v[t]==[int(x==i+1) for x in range(17)]
print('16 essential triple comparisons. All 16 deletion collisions verified.')
