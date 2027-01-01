"""Compile the public broad signed quotient on its exact 425 prospective queries."""
from pathlib import Path
from collections import Counter,defaultdict
from fractions import Fraction as F
import sys,subprocess,json,os,runpy,tempfile
os.chdir(Path(__file__).resolve().parent)
assert __debug__
R=json.loads(subprocess.check_output(['node'],input=Path('peer.js').read_bytes()+b'\nconsole.log(JSON.stringify(build()))\n'))
S=R['broad']['signed']['states'];assert len(S)==85
grade=Counter();idc=[]
for s in S:
    x=s['g'];idc.append(grade[x]);grade[x]+=1
assert max(grade.values())==15
cost=dict()
H=[36,96,67,99,100]
B=runpy.run_path('../../gate/audit.py')['B']
def bits(n,k):return tuple(n>>j&1 for j in range(k))
def enc(i):return bits(S[i]['g'],8)+bits(idc[i],4)
assert len({enc(i)for i in range(85)})==85
edges=[]
for i,s in enumerate(S):
    for a in range(5):
        ok=int(str(a)in s['next']);j=s['next'].get(str(a),i)
        t=S[j]
        if ok:
            assert t['prev'][str(a)]==i
            assert B(H[a],s['g'])==(a!=4)
            assert t['g']==s['g']^(H[a] if a!=4 else 0)
        edges.append((enc(i),bits(a,3),(ok,),enc(j),i,j))
assert len(set((a,b,c)for x,a,b,c,i,j in edges))==425
assert len(set((a,c)for x,a,b,c,i,j in edges))<425
print('States, queries, edges, E transitions',len(S),len(edges),sum(b[0]for _,_,b,*_ in edges),sum(b[0]for _,a,b,*_ in edges if a==bits(4,3)))
src=Path('../native/Service.obl').read_text().split('word minusI')[0].replace('model Return','model Monitor')
lines=[src.rstrip()]
def add(k,v):lines.append('read '+k+' = '+v);return k
def literal(k,w):return add(k,json.dumps(list(w),separators=(',',':')))
def columns(name,t):return [literal(name+str(j),c)for j,c in enumerate(zip(*t))]
X=columns('old',[x for x,*_ in edges]);A=columns('act',[a for _,a,*_ in edges])
Z=literal('off',[0]*425);O=literal('on',[1]*425);unique={}
def synth(inputs,symbols,outputs):
    assert len(set(inputs))==len(edges)
    def go(ids,j):
        choices={outputs[i]for i in ids}
        if len(choices)==1:return O if choices.pop() else Z
        kids=[go(xs,j+1) if (xs:=[i for i in ids if inputs[i][j]==b])else None for b in [0,1]]
        if not all(kids) or kids[0]==kids[1]:return kids[0] or kids[1]
        expr=f'branch({symbols[j]},{kids[1]},{kids[0]})'
        if expr not in unique:unique[expr]=add('g'+str(len(unique)),expr)
        return unique[expr]
    return go(list(range(len(edges))),0)
fwd=[synth([x+a for x,a,*_ in edges],X+A,y)for y in zip(*(b+c for x,a,b,c,i,j in edges))]
inv=[synth([c+a+b for x,a,b,c,i,j in edges],fwd[1:]+A+fwd[:1],y)for y in zip(*(x for x,*_ in edges))]
ref=columns('want',[b+c for x,a,b,c,i,j in edges])
for j,(x,y)in enumerate(zip(fwd+inv,ref+X)):
    add('err'+str(j),f'other({x},{y})')
for j in range(25):lines.append(f'prove force(off,0,err{j},0)')
source='\n'.join(lines)+'\n';Path('Monitor.obl').write_text(source)
print('Branch nodes, forward and backward claims',len(unique),len(fwd),len(inv))
L=json.load(open('../phase.json'))['laws'];L.update(json.load(open('../orbit.json')))
C=json.load(open('../../gate/centre.json'))
def trace(x):return ''.join(str(ord(c)-65) for c in C['words'][x][:4]+'E'+C['words'][x][4:])
for law,obj in L.items():
    c=Counter(obj['routes']);d=cost[law]={}
    for lang in ['strict','broad']:
        for mode in ['legal','signed','history']:
            mid={p:s['id'] for s in R[lang][mode]['states']for p in s['prefixes']}
            result=[]
            for h in range(10):
                basis={
                  'legal':[[],[1],[1,2],[2],[],[],[8],[4,8],[4],[]],
                  'signed':[[],[1],[1,2],[1,2],[3],[3],[3,8],[3,4,8],[4,11],[15]],
                  'history':[[],[1],[1,2],[1,2],[1,2],[1,2],[1,2,8]]+[[1,2,4,8]]*3
                }[mode][h]
                for x in range(16):
                    for y in range(16):
                        assert (mid[trace(x)[:h]]==mid[trace(y)[:h]])==all(((x^y)&a).bit_count()%2==0 for a in basis)
                signs=defaultdict(lambda:[0,0])
                for x,n in sorted(c.items()):signs[mid[trace(x)[:h]]][x.bit_count()%2]+=n
                U=sum(F(a*b,128*(a+b))for a,b in signs.values())
                result.append(dict(U=str(U),cells=sorted(signs.values()),basis=[(a&3)+4*(a&12)for a in basis]))
            d[lang+mode]=result
            if lang=='strict' and mode=='history':assert result[4]['U']==obj['row']['U']
            if lang=='broad':assert result==d['strict'+mode]
        if lang=='strict' and law in ['raw','safe','rotor','best']:
            for mode in ['legal','signed','history']:print(law,mode,' '.join(v['U']for v in d[lang+mode]))
Path('cuts.json').write_text(json.dumps(cost,separators=(',',':'))+'\n')
if '--full' in sys.argv:
    with tempfile.TemporaryDirectory()as tmp:
        p=Path(tmp)
        f=p/'Monitor.obl'
        v=p/'eval.py';v.write_bytes(subprocess.check_output(['git','show','20cfac69:algorithm-20261223/checks/obl_eval2.py']))
        eval2=runpy.run_path(str(v))['Prog']
        for error in (False,True):
            ss=source.replace('prove force(off,0,err0,0)','refute force(off,0,err0,0)') if error else source
            f.write_text(ss)
            r=subprocess.run([Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang','run',f],cwd=p,capture_output=True)
            assert r.returncode==2*error,r.stderr
            dec=json.loads(r.stdout)['payload']['result']
            z=eval2(ss);ans=z.run()
            assert len(ans)==len(dec['judgments'])==25
            assert [j['index']for j in dec['judgments']if not j['satisfied']]==[i for i,t in enumerate(ans) if not t[2]]==([0] if error else [])
            for key in X+A+inv+fwd+list(unique.values()):
                assert z.env[key][1]==dec['values'][key]
            print('Two-engine agreement, failed judgments',int(error))
