"""Rust concordance replay and derivation of the minimum witness chart."""
import sys,json,subprocess as sp,hashlib,re,itertools,functools
from pathlib import Path
assert __debug__
exe=Path(sys.argv[1]).resolve()
dst=Path(sys.argv[2]).resolve()
dst.mkdir(exist_ok=True,parents=True)
pin='efc318ad6d3f026e9d13702740ee4f0e7700eb07:new/joint-acquisition-frontier/core-concordance-v1/'
def peer(name):return sp.check_output(['git','show',pin+name]).decode()
def sha(b):return hashlib.sha256(b).hexdigest()
def save(name,val):
    (dst/(name+'.json')).write_text(json.dumps(val,sort_keys=True,separators=(',',':'))+'\n')
def line(it):return '['+','.join(map(str,it))+']'
receipts={}
def test(name,src,negative=None):
    p=dst/(name+'.obl')
    p.write_text(src)
    def call():
        cmd=[exe,'run',p]
        r=sp.run(cmd,capture_output=True)
        s=sp.run(cmd,capture_output=True)
        assert (r.returncode,r.stdout,r.stderr)==(s.returncode,s.stdout,s.stderr)
        return r
    r=call()
    if negative:
        assert r.returncode==2 and negative in r.stderr.decode()
        print('as published' if name=='Concordance' else 'split only',name,sha(p.read_bytes()),r.stderr.decode().strip())
        return
    def check(run,inv):
        assert run.returncode==2*inv,(name,run.stderr[:400])
        z=json.loads(run.stdout)['payload']
        assert z['input']['source_sha256']==sha(p.read_bytes())
        result=z['result'];js=result['judgments']
        assert js and all(t['satisfied']!=inv for t in js)
        receipts[name+('-opposite' if inv else '')]=[len(js),run.returncode,sha(p.read_bytes()),sha(run.stdout)]
        return result
    v=check(r,False)
    p=dst/(name+'-opposite.obl')
    p.write_text(re.sub(r'^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',src,flags=re.M))
    check(call(),True)
    print(name,len(v['judgments']),'each direction twice, exit 0 and 2')
    return v['values']

def nest(m):
    args=re.split(r',(?=[gw]\d|enact)',m[1])
    return '= '+functools.reduce(lambda x,y:'enact('+x+','+y+')',args)
src=peer('Concordance.obl')
test('Concordance',src,'117:1')
f1,f2,f3,f4=re.split('(?=^model (?:Local_pair|Literal_words|Derived_bank))',src,flags=re.M)
W=test('Witness',f1)
test('ListArity',f2,'Bit(0)')
test('Local_pair',f2.replace('derive(lp,lq)','derive([lp],lq)').replace('perp(lp)','perp([lp])'))
test('WordArity',f3,'got 4')
L=test('Literal_words',re.sub(r'= enact\((.*)\)$',nest,f3,flags=re.M))
D=test('Derived_bank',f4)
test('PortConcordance',peer('PortConcordance.obl'))
assert sum(v[0] for v in receipts.values())==5918
S=[sum(W['r'+str(i)][j]<<i for i in range(8)) for j in range(10)]
def parity(x):return x.bit_count()%2
def val(x):return sum(parity(x&u)<<j for j,u in enumerate(S))
U=range(256);Y=[val(x) for x in U]
assert len(set(Y))==256 and not any(parity(y) for y in Y)
X={w:i for i,w in enumerate(Y)}
Q=[L['sq'+str(x)][0] for x in U]
assert Q==[(y.bit_count()//2)%2 for y in Y]
def b(x,y):return parity(Y[x]&Y[y])
B=[sum(b(1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
assert all(sum(W[f'p{i}_{j}'])%2==L[f'sig{i}{j}'][0]==(B[i]>>j&1) for i,j in itertools.combinations(range(8),2))
axes=[1<<i for i in range(8)]
actors=sorted(axes+[v['coord'] for k,v in D.items() if re.fullmatch(r'made\d+',k)])
assert actors==[x for x in U if Q[x]]
assert all([b(x,y) for y in U]==D['v'+str(i)] for i,x in enumerate(axes))
ann=[z for z in range(1024) if all(not parity(z&y) for y in Y)]
blocks=[[i for i in range(10) if (z>>i)&1] for z in ann[1:-1]]
assert len(blocks)==2 and all(len(c)==5 for c in blocks)
points=[next(x for x in U if all(b(x,y)==parity(t&y) for y in axes)) for t in S]
cells=[sorted(points[i] for i in c) for c in blocks]
assert all(not Q[x] and x for x in points)
assert all(b(x,y)==(i==j and x!=y) for i,c in enumerate(cells) for j,d in enumerate(cells) for x in c for y in d)
print('S',S,'dual',ann,'blocks',blocks,'singular points',cells,'rows',B)
intro='\n'.join(s for s in f4.splitlines() if s.startswith('model ') or re.match(r'^(p|made)\d+ = ',s))+'\n'
assert len(intro.splitlines())==369
def actor(x):return f'p{x}' if x in axes else f'made{x}'
rows=intro+'case pool = '+line(map(actor,actors))+'\nread f = compare(p1,pool)\nprove covers(f,f)\n'
rows+=''.join(f'u{x}y{y} = turn({actor(x)},{actor(y)})\n' for x in actors for y in actors)
T=test('Live',rows)
mat={a:[T[f'u{a}y{x}']['coord'] for x in actors] for a in actors}
assert mat=={a:[x^(a*b(a,x)) for x in actors] for a in actors}
save('bank',dict(S=S,B=B,Y=Y,blocks=blocks,cells=cells,Q=Q,points=points,actors=actors,T=mat))
save('receipts',receipts)
(dst/'intro.txt').write_text(intro)
