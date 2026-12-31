"""Generate and run the controlled binary comparison. Pass an obelisk-lang path."""
from pathlib import Path
from itertools import combinations
import json,sys,subprocess,tempfile,hashlib
assert __debug__
E=tuple(1<<i for i in range(8))
U=(14,13,11,7,*E[4:])
def bits(x):
    return [i for i in range(8) if x>>i&1]
def B(x,y):
    return sum((i^j).bit_count()==1 for i in bits(x) for j in bits(y))%2
def xor(xs):
    s=0
    for x in xs:s^=x
    return s
def op(F,x):
    return xor(v for v in F if B(v,x))
def z(F,x,y,w):
    return sum(B(v,x)*B(v,y)*B(v,w) for v in F)%2
def vec(xs):
    return '['+','.join(map(str,xs))+']'
def plus(xs):
    if len(xs)==1:return xs[0]
    m=len(xs)//2
    return 'other('+plus(xs[:m])+','+plus(xs[m:])+')'
def generate():
    basis=['p'+str(i) for i in range(8)]
    extra=['q'+str(i) for i in range(4)]
    names=basis+extra
    vals=E+U[:4]
    lines=['model Third {',' port '+vec(names),' compare = '+vec(vec(B(x,y) for y in vals) for x in vals),'}']
    out={}
    def test(key,expr,truth):
        lines.append('read '+key+' = '+expr)
        out[key]=truth
    triples=list(combinations(range(8),3))
    for key,F,actors in [('cube',E,basis),('face',U,extra+basis[4:])]:
        targets=[]
        for x in basis:
            var=key+x
            lines.append(var+' = '+plus([f'other(turn({v},{x}),{x})' for v in actors]))
            targets.append(var)
        lines.append('case '+key+'Op = '+vec(targets))
        for j,p in enumerate(basis):
            test(key+'R'+str(j),f'compare({p},{key}Op)',[B(E[j],op(F,x)) for x in E])
        for i in range(3):
            lines.append('case '+key+'Slot'+str(i)+' = '+vec(basis[t[i]] for t in triples))
        lanes=[]
        for j,v in enumerate(actors):
            terms=[f'compare({v},{key}Slot{i})' for i in range(3)]
            lane=key+'Lane'+str(j)
            lines.append(f'read {lane} = change({terms[0]},change({terms[1]},{terms[2]}))')
            lanes.append(lane)
        test(key+'Same',plus(lanes),[z(F,E[i],E[j],E[k]) for i,j,k in triples])
    for k,v in out.items():
        lines.append(f'prove force({vec([0]*len(v))},0,other({k},{vec(v)}),0)')
    return '\n'.join(lines)+'\n',out,triples.index((4,5,6))
def main():
    program,out,j=generate()
    path=Path('Third.obl')
    if '--write' in sys.argv:path.write_text(program)
    assert path.read_text()==program
    for h in range(8):assert out['cubeR'+str(h)]==out['faceR'+str(h)]
    assert [out[k+'Same'][j] for k in ('cube','face')]==[0,1]
    print('native source regenerated, aggregate equal, shared 16/32/64 triple 0 vs 1')
    if len(sys.argv)==1:return
    r=subprocess.run([sys.argv[1],'run',str(path)],capture_output=True,text=True)
    assert not r.returncode,r.stderr[:800]+r.stdout[:300]
    a=json.loads(r.stdout)['payload']
    assert a['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
    v=a['result']
    assert v['all_satisfied'] and len(v['judgments'])==len(out)
    for k,w in out.items():assert v['values'][k]==w,k
    print('native PASS',len(out),'judgments',sum(map(len,out.values())),'positions',a['input']['source_sha256'])
    with tempfile.TemporaryDirectory() as d:
        bad=Path(d)/'Reverse.obl'
        bad.write_text(program.replace('prove force','refute force',1))
        r=subprocess.run([sys.argv[1],'run',str(bad)],capture_output=True,text=True)
        assert not json.loads(r.stdout)['payload']['result']['all_satisfied']
        print('reversed demand rejected')
if __name__=='__main__':main()
