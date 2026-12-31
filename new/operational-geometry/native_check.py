"""Same detector source body on a cube and on the pin-indistinguishable noncube."""
from core import *
import re,subprocess,sys,tempfile,hashlib
assert __debug__
def vec(x):return '['+','.join(map(str,x))+']'
def xor(x,y):return f'other({x},{y})'
def tr(x,y):return f'turn({x},{y})'
def mul(x,y):return f'change({x},{y})'
def expr(j,positive=False):
    ins=[names[i] for i in ones(j)]
    return reduce(lambda a,b:f'produce({a},{b})' if positive else xor(a,b),ins)
names=list('abcde')+['r']
occupants=names[:5]+list('uvw')
def build(F):
    basis=F+(30,)
    matrix=[[polar(A,x,y) for y in basis] for x in basis]
    src=['model Local {',' port '+vec(occupants+['r']),' compare = '+json.dumps(matrix),'}']
    checks=[]; reads={}
    def check(name,row):
        reads[name]=row
        checks.append(f'prove force({vec([0]*len(row))},0,other({name},{vec(row)}),0)')
    for h in sorted(set(panels['unique']+panels['majority'])):
        assert h in interval
        src.append(f'v{h} = {expr(h,True)}')
    for name,readers in [('unique',[0,2]),('majority',[1,3])]:
        panel=panels[name]
        src.append('# Three physical test ports. Only the final symmetric bit is used.')
        for j,x in enumerate('uvw'):
            starts=[]
            for k,h in enumerate(panel):
                a='v'+str(h)
                r=next(names[i] for i in readers if polar(A,P[i],D[h]))
                label=name+x+str(k)
                src.extend([f'case {label} = [{x}]', f'case {label}m = [{tr(a,x)}]',
                            f'case {label}b = [{tr(a,tr(a,x))}]'])
                src.extend([f'read {label}h = other(compare({r},{label}),compare({r},{label}m))',
                            f'read {label}z = other(compare({tr(a,r)},{label}m),compare({r},{label}))',
                            f'read {label}t = other(compare({r},{label}b),compare({r},{label}))'])
                for suf in 'hzt':reads[label+suf]=[polar(A,D[h],F[5+j]) if suf=='h' else 0]
        for k,h in enumerate(panel):
            a,b,c=[name+x+str(k)+'h' for x in 'uvw']
            e=xor(xor(a,b),xor(c,mul(a,mul(b,c)))) if name=='unique' else xor(xor(mul(a,b),mul(a,c)),mul(b,c))
            key=name+str(k)
            src.append(f'read {key} = {e}')
            check(key,[answer(name,volume(outside(F),h))])
    src+=['# Actual response and difference on each independent input.', 'case before = '+vec(occupants)]
    # Build the eight mixed tests using path names and a frozen role reference only.
    for k,(i,h) in enumerate(mixed):
        a='actor'+str(k)
        src.append(f'{a} = {expr(h)}')
        dst=D[h] if i==5 else P[i]
        payload=[]
        for j,x in enumerate(occupants):
            v=tr(a,x)
            if i<5:
                u=D[h]
                y=xor(v,x)
                if not polar(A,u,dst):
                    relay=next(l for l in range(1,64) if polar(A,D[l],u) and polar(A,D[l],dst))
                    y=xor(tr(expr(relay),y),y)
                v=xor(x,xor(tr(names[i],y),y))
            payload.append(v)
        src.append(f'case out{k} = {vec(payload)}')
        for j,y in enumerate(occupants):
            label=f'gate{k}r{j}'
            src.append(f'read {label} = other(compare({y},out{k}),compare({y},before))')
            reads[label]=[polar(A,F[j],dst)*polar(A,D[h],v) for v in F]
        srcpin=next(j for j,x in enumerate(F) if polar(A,x,dst))
        check(f'gate{k}r{srcpin}',reads[f'gate{k}r{srcpin}'])
    src.append('# End of executed detector. The following controls assert the expected outputs.')
    return '\n'.join(src+checks)+'\n',reads
def validate(src,exe,expected):
    path=Path(src);s=path.read_text()
    for verb in ['check','run']:
        r=subprocess.run([exe,verb,src],text=True,capture_output=True,timeout=50)
        assert r.returncode==0,(r.stderr[:330],r.stdout[:330])
        v=json.loads(r.stdout)['payload']
        assert v['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
    d=v['result']
    assert d['all_satisfied'] and [a['mode'] for a in d['judgments']]==re.findall(r'^(prove|refute) ',s,re.M)
    for k,row in expected.items():assert d['values'][k]==row,(k,d['values'][k],row)
    with tempfile.TemporaryDirectory() as tmp:
        rev=Path(tmp)/'Opposite.obl'
        rev.write_text(re.sub('^prove ','refute ',s,count=1,flags=re.M))
        f=subprocess.run([exe,'run',rev],capture_output=True,text=True,timeout=50)
        g=json.loads(f.stdout)['payload']['result']
        assert not g['all_satisfied'] and not g['judgments'][0]['satisfied']
    print(src,len(d['judgments']),'judgments',sum(map(len,expected.values())),'bits and inverted first verdict checked')
    return d['values']
if __name__=='__main__':
    bodies=[]
    for nm,F in [('Cube',cubeF),('Twin',twin)]:
        text,expected=build(F)
        bodies.append(text.split('}\n')[1].split('# End of')[0])
        f=Path('native/'+nm+'.obl')
        if '--write' in sys.argv:f.write_text(text)
        assert text==f.read_text()
        v=validate(str(f),sys.argv[1],expected)
        for k,(i,h) in enumerate(mixed):
            columns=list(zip(*(v[f'gate{k}r{j}'] for j in range(8))))
            y=[int(any(c)) for c in columns]
            assert y==[polar(A,x,D[h]) for x in F]
        print('One-hop',project(pack(F,local(gram(A,F))),mixed))
    assert bodies[0]==bodies[1]
    validate('source/Incidence.obl',sys.argv[1],{})
