"""Synthesize a 28-frame native test with no new primitive words."""
import runpy,sys,subprocess as sp,os,tempfile,json
from pathlib import Path
d=runpy.run_path("split.py");globals().update({k:v for k,v in d.items()if not k.startswith('_')})
old=runpy.run_path("prior30.py")
P=[tuple(old['L'][i]for i in e)for e in old['E']]
rows=[(f,swap(add(dual(f,i)for i in range(3)),3))for f in P]
src=['model Delivery { port [x,y,z,a,b,c] compare = [8,16,32,1,2,4] }']
def chain(f,xs):
    v,*rest=xs
    for u in rest:v=f'{f}({v},{u})'
    return v
def arr(x):return '['+','.join(map(str,x))+']'
for i in range(1,64):
    src.append(f'q{i} = '+chain('other',[v for k,v in enumerate('xyzabc')if i>>k&1]))
src+=['read one = '+arr([1]*28),'read zero = other(one,one)']
def case(k,X):src.append('case '+k+' = '+arr(X))
def read(k,x):src.append('read '+k+' = '+x)
def check(k,x,t='zero'):
    read(k,f'other({x},{t})')
    src.append(f'prove force(one,1,{k},0)')
case('initial',[f'q{q}'for f,q in rows])
for i in range(6):read(f'mask{i}',arr([(q>>i)&1 for f,q in rows]))
patterns={'single':[[0],[1],[2]],'extra':[[0],[1],[0,2]],'triple':[[0,0,0],[1],[2]],'empty':[[0],[],[2]],'reroute':[[1],[1],[2]]}
for k,w in patterns.items():
    for j,word in enumerate(w):
        def run(f,q):
            s=f'q{q}'
            for i in word:s=f'turn(q{f[i]},{s})'
            return s
        case(k+str(j),[run(f,q) for f,q in rows])
        for i in range(6):
            name=f'v{k}{j}i{i}'
            read(name,f'other(compare(q{1<<i},{k}{j}),compare(q{1<<i},initial))')
            if k=='triple':check(f'same{j}i{i}',name,f'vsingle{j}i{i}')
        read(f'h{k}{j}',chain('other',[f'change(mask{i},v{k}{j}i{i})'for i in range(6)]))
    # determinant of the primal displacements over F2
    expr=chain('other',[chain('change',[f'v{k}{j}i{3+i}'for j,i in enumerate(perm)])for perm in permutations(range(3))])
    read('rank'+k,expr)
    read('par'+k,chain('other',[f'h{k}{j}' for j in range(3)]))
    check('testR'+k,'rank'+k,'one'if k not in ('empty','reroute')else'zero')
    check('testP'+k,'par'+k,'one'if k in ('single','triple','reroute')else'zero')
    check('testA'+k,f'change(rank{k},par{k})','one'if k in ('single','triple')else'zero')
# Rank and parity alone need not reveal a particular coordinate.
src.append('refute covers([ranksingle,parsingle],'+('v'+'single0i3')+')')
text='\n'.join(src)+'\n'
if '--write'in sys.argv:Path('Window.obl').write_text(text)
else:assert Path('Window.obl').read_text()==text
print('28 paired frames, five hidden histories, projected determinant and total parity')
if '--run'in sys.argv:
    def runfile(f,code):
        t=sp.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert t.returncode==code,(t.returncode,t.stdout[:320],t.stderr[:320])
        return json.loads(t.stdout)['payload']['result']
    v=runfile('Window.obl',0)
    assert v['all_satisfied']and len(v['judgments'])==34
    print('PASS',len(v['judgments']),'judgments')
    with tempfile.TemporaryDirectory()as t:
        for x,y in [('change(rankextra,parextra)','rankextra'),('turn(q9,turn(q9,turn(q9,q7)))','turn(q9,turn(q9,q7))')]:
            f=Path(t,'broken.obl')
            assert x in text
            f.write_text(text.replace(x,y,1))
            u=runfile(f,2)
            print('rejected mutation at',[i['index']for i in u['judgments']if not i['satisfied']])
