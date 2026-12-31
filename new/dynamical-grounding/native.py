"""Executable native fixtures. No dynamic branch in the host selects a measured answer."""
from graph import *
from path import pf,Q
import sys,re,subprocess,tempfile,lzma,hashlib
assert __debug__
def vec(xs):return '['+','.join(map(str,xs))+']'
def model(names,vals,pol):
    return ['model Test {',' port '+vec(names),' compare = '+vec(vec(pol(x,y) for y in vals)for x in vals),'}']
def plus(X):
    if len(X)==1:return X[0]
    k=len(X)//2
    return 'other('+plus(X[:k])+','+plus(X[k:])+')'
def check(key,val):
    return f'prove force({vec([0]*len(val))},0,other({key},{vec(val)}),0)'
def output(s,expect):
    return '\n'.join(s+[check(k,v) for k,v in expect.items()])+'\n',expect
def cube_test():
    pins=['p'+str(i) for i in range(5)]
    N=pins+['u','v','w','alt','shadow','role']
    src=model(N,cubeF+(41,8,30),lambda x,y:polar(A,x,y))
    put=src.append;expect={}
    def test(k,e,data):
        put(f'read {k} = {e}');expect[k]=data
    for nm,F,u in [('cube',cubeF,'u'),('rival',twin,'alt')]:
        p=pins+[u,'v','w']
        for j in (1,8,21):
            a=nm+'A'+str(j)
            put(a+' = '+plus([pins[k] for k in ones(j)]))
            x=D[j];v0=a
            for t in range(1,4):
                y=nm+'L'+str(j)+'t'+str(t)
                # Fan out the common input. Sum only actual recipient differences.
                put(y+' = '+plus([f'other(turn({v},{v0}),{v0})' for v in p]))
                x=lap(F,x);v0=y
                put(f'case {y}v = [{y}]')
                for i,d in enumerate(pins):
                    test(y+'k'+str(i),f'compare({d},{y}v)',[polar(A,P[i],x)])
        for h in [2,3,5,9,24]:
            a=nm+'E'+str(h)
            put(a+' = '+plus([pins[k] for k in ones(h)]))
            hi=[]
            for i,v in enumerate(p[5:]):
                tag=a+'v'+str(i)
                put(f'case {tag} = [turn({a},{v})]')
                hi.append(tag+'b')
                test(hi[-1],f'compare({v},{tag})',[polar(A,D[h],F[5+i])])
            e=volume(outside(F),h)
            test(a+'one',plus(hi+[f'change({hi[0]},change({hi[1]},{hi[2]}))']),[int(e==1)])
            test(a+'odd',plus(hi),[e%2])
        put('case '+nm+'Pair = [v,w]')
        test(nm+'Links',f'compare({u},{nm}Pair)',[polar(A,F[5],y) for y in F[6:]])
    # u and shadow have the same value. The reported tap can follow either.
    put('line realRoute = line(p3,u)')
    put('line copyRoute = line(p3,shadow)')
    put('case claims = [realRoute,copyRoute]')
    test('which','compare(u,claims)',[1,0])
    put('case startV = [u,u,u]')
    put('case asserted = [turn(p3,u),turn(p3,shadow),u]')
    put('case wired = [turn(p3,u),u,u]')
    put('case doneV = [turn(p3,turn(p3,u)),turn(p3,turn(p3,shadow)),u]')
    test('tap','other(compare(role,startV),compare(role,wired))',[1,0,0])
    test('echo','other(compare(role,startV),compare(role,asserted))',[1,1,0])
    test('carry','other(compare(role,startV),compare(turn(p3,role),asserted))',[0,0,1])
    test('late','other(compare(role,startV),compare(role,doneV))',[0,0,0])
    return output(src,expect)
def small_test():
    src=model(['a','b'],[1,2],lambda x,y:int(x!=y))
    src+=['c = produce(a,b)','case inputsX = [a,b,c]']
    for key,F in [('firstF','ab'),('secondG','cb')]:
        src+=['case '+key+' = '+vec(plus([f'other(turn({v},{x}),{x})'for v in F]) for x in 'abc')]
    src+=['read f = compare(a,firstF)','read g = compare(a,secondG)']
    return output(src,{'f':[1,0,1],'g':[0,1,1]})
def residual():
    fam=[(63,8,148),(63,8,157),(176,8,27),(185,8,27)]
    names=[f'p{j}' for j in range(5)]+[n+str(i) for n in 'uvw' for i in range(4)]
    src=model(names,P+tuple(x for col in zip(*fam) for x in col),lambda x,y:polar(A,x,y))
    expect={}
    for j,X in enumerate(fam):
        assert close(A,P+X)==S
        src+=[f'case ext{j} = [u{j},v{j},w{j}]']
        for k in range(5):
            key=f'boundary{j}p{k}'
            src.append(f'read {key} = compare(p{k},ext{j})')
            expect[key]=[(v>>k)&1 for v in (6,10,16)]
        src+=[f'case two{j} = [v{j},w{j}]',f'read links{j} = compare(u{j},two{j})']
        expect[f'links{j}']=[j//2,j%2]
    return output(src,expect)
def pair_test():
    # Ten individual impulse experiments plus the explicit mixed 013 control.
    # X has integer scale 8. At the readout the scaled diagonal is 16*4^t*y.
    m=5;W=16;J=pf.cells(5);w=len(J)+1
    addresses=['u'+str(i) for i in range(m)]
    names=addresses+['d'+str(i) for i in range(m)]+['clone','marker','markerD']
    src=model(names,list(range(10))+[0,10,11],lambda x,y:int((min(x,y)<5 and abs(x-y)==5 and max(x,y)<10) or {x,y}=={10,11}))
    put=src.append;ans={}
    def rd(name,expr):
        put(f'read {name} = {expr}')
        return name
    def case(name,things):
        put(f'case {name} = '+vec(things));return name
    Z=rd('zeroBits',vec([0]*w))
    l=case('leftInputs',[addresses[i] for i,j in J]+['marker'])
    r=case('rightInputs',[addresses[j] for i,j in J]+['marker'])
    tail=rd('mix',f'compare(markerD,{l})')
    # Construct high and low bits by conditional profile comparisons and static wiring.
    X={}
    mix=[8,0,0,0,0,0,9,-3,0,3]
    for k,(i,j) in enumerate(J):
        h=rd(f'initial{k}',f'change(compare(d{i},leftInputs),compare(d{j},rightInputs))')
        bits=[tail if mix[k]>>b&1 else Z for b in range(W)]
        bits[3]=rd(f'base{k}',f'other({bits[3]},{h})')
        X[i,j]=X[j,i]=bits
    for i in range(5):X[i,i]=[Z]*W
    q=0
    def add(x,y):
        nonlocal q
        q+=1
        out=[];carry=Z
        for k,(a,b) in enumerate(zip(x,y)):
            v=f'w{q}b{k}'
            xor=rd(v+'p',f'other({a},{b})')
            out.append(rd(v+'s',f'other({xor},{carry})'))
            carry=rd(v+'c',f'other(change({a},{b}),change({xor},{carry}))')
        return out
    # The actual recipient line must be selected by name and be live before restoration.
    for i in range(m):
        put(f'line tap{i} = line(u{i},d{i})')
        case(f'face{i}',[f'tap{i}']*w)
        case(f'cut{i}',[f'turn(d{i},u{i})']*w)
        rd(f'gate{i}',f'change(compare(u{i},face{i}),compare(u{i},cut{i}))')
    # Same-valued clone is numerically live but not the intended route.
    put('line subst = line(clone,d0)')
    case('decoy',['subst']*w);case('equiv',['turn(d0,clone)']*w)
    case('absent',['u0']*w)
    rd('subGate','change(compare(u0,decoy),compare(u0,equiv))')
    rd('absGate','change(compare(u0,face0),compare(u0,absent))')
    for k in ('subGate','absGate'):ans[k]=[0]*w
    for i in range(5):ans[f'gate{i}']=[1]*w
    for t in range(1,6):
        Y={}
        for i in range(5):
            for j in range(i,5):
                nn=[X[u,v] for u,v in [(i-1,j),(i+1,j),(i,j-1),(i,j+1)] if (u,v) in X]
                Y[i,j]=Y[j,i]=reduce(add,nn)
        X=Y
        for i in range(5):
            z=pf.rows(m,[(t,i)])[0]
            values=[16*v for v in z]+[2*pf.dot(z,mix)]
            for b,word in enumerate(X[i,i]):
                k=f'record{t}c{i}b{b}'
                rd(k,f'change(gate{i},{word})')
                ans[k]=[(v>>b)&1 for v in values]
    return output(src,ans)
def test(exe,tmp,key,source,expect):
    f=tmp/(key+'.obl')
    f.write_text(source)
    test=subprocess.run([exe,'run',f],capture_output=True,text=True,timeout=240)
    assert test.returncode==0,(key,test.stderr[:250],test.stdout[:170])
    result=json.loads(test.stdout)['payload']
    assert result['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
    v=result['result']
    assert v['all_satisfied'] and v['judgments']
    for k,w in expect.items():assert v['values'][k]==w,(k,v['values'][k],w)
    print(key,len(v['judgments']),'judgments',sum(map(len,expect.values())),'checked read positions',len(source),'bytes')
    return v['values']
def main(B,write=False):
    trials=json.load(open('source/peer/six.json'))
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)
        for key,gen in [('Plane',small_test),('Aggregate',cube_test),('Residual',residual),('Fold',pair_test)]:
            s,r=gen()
            path=Path('native/'+key+'.obl')
            if write:path.write_text(s)
            assert path.read_text()==s
            v=test(B,tmp,key,s,r)
            if key=='Fold':
                def out(t,c,j):
                    return sum(v[f'record{t}c{c}b{k}'][j]<<k for k in range(15))-32768*v[f'record{t}c{c}b15'][j]
                for j,row in enumerate(trials['six_bin_controls']):
                    for t in range(1,5):
                        assert all(Q(out(t,i,j),32*4**t)==Q(row['gap'][t][i]) for i in range(5))
                assert all(out(t,i,0)==out(t,(0,1,3)[i],10) for t,i in pf.plan(5))
                assert (out(5,0,0),out(5,0,10))==(560,590)
                print('Real ten-capture tie on 012/013. Tick 5, tap 0 scaled outputs 560 and 590.')
            # A reversed demand must fail as a judgment, not merely type-check.
            f=tmp/'Opposite.obl';f.write_text(s.replace('prove force','refute force',1))
            g=subprocess.run([B,'run',f],capture_output=True,text=True,timeout=240)
            assert g.returncode and not json.loads(g.stdout)['payload']['result']['judgments'][0]['satisfied']
        for key in ['Alias','RankTwo']:test(B,tmp,key,Path('native/'+key+'.obl').read_text(),{})
if __name__=='__main__':main(sys.argv[1],'--write' in sys.argv)
