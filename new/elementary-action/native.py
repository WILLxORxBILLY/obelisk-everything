"""Build then run the fixed circuits. No modeled value steers native execution."""
from action import *
import sys,subprocess,hashlib,tempfile,os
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

def delta(v,x):return f'other(turn({v},{x}),{x})'
def co(v,x,y):return delta(delta(v,x),y)
def echo(v,x,y):return f'other(turn({v},turn({x},turn({v},{y}))),{y})'
def fixture(R):
    n=len(R);A=table(R);E,U=frames(n);X=['p'+str(i) for i in range(n)]
    W=['u'+str(i) for i in range(4)]+X[4:]
    s=model(X+W[:4]+['shadow'],E+U[:4]+[7],lambda x,y:polar(A,x,y))
    put=s.append;ex={}
    def read(name,expr,bits):
        put(f'read {name} = {expr}')
        ex[name]=bits
    def scan(label,exprs,values,tests=None):
        put(f'case {label} = '+vec(exprs))
        for i in (range(n) if tests is None else tests):
            read(label+'R'+str(i),f'compare(p{i},{label})',[polar(A,E[i],z) for z in values])
    for tag,V,F in [('axis',X,E),('twin',W,U)]:
        names=dict(zip(F,V));todo=F.copy()
        for j,x in enumerate(todo):
            for y in todo[:j]:
                if x^y not in names and polar(A,x,y):
                    t=tag+'Gen'+str(x^y);names[x^y]=t;todo.append(x^y)
                    put(f'{t} = produce({names[x]},{names[y]})')
        assert sorted(todo)==[i for i,b in enumerate(charge(R)) if b]
        scan(tag+'Closed',[names[x] for x in sorted(todo)],sorted(todo))
        scan(tag+'Lap',[plus([delta(v,x) for v in V]) for x in X],R)
        scan(tag+'Joint',[plus([op(v,'p4','p5') for v in V]) for op in (co,echo)],
             [resp(A,F,16,32),sandwich(A,F,16,32)])
        if n==8:
            for m in range(1,15):
                menu=panel(weight(m))
                for j,(a,b) in enumerate(menu):
                    name=f'{tag}M{m}C{j}'
                    scan(name,[plus([delta(V[i],X[4+a]) for i in ones(m)])],
                         [resp(A,[F[i] for i in ones(m)],E[a+4])],[4+b])
    if n==8:
        # actual joint response vs an equally valued copy, a missing term and a fully undone lane
        base=[co(v,'p4','p5') for v in W if v!='u3']
        real=co('u3','p4','p5')
        scan('claimedSum',[plus(base+[v]) for v in (real,co('shadow','p4','p5'),
             'other(p4,p4)',f'other({real},{real})')],[12,12,11,11])
        # Sampling the *actual* version of each recipient. Resident v is restored by T_x.
        # d = delta_v (v_mid + v_before) = B(v,x)^2 v. This couples the monitor to the data.
        def live(v,after):
            return delta(delta(v,f'other({after},{v})'),'p5')
        for tag,block in [('cubePaid',X),('twinPaid',W)]:
            slots=[live(v,f'turn(p4,{v})') for v in block]
            scan(tag,[plus(slots)],[resp(A,E if block==X else U,16,32)])
        rest=[live(v,f'turn(p4,{v})') for v in W if v!='u3']
        put('genuine = turn(p4,u3)')
        put('copyHit = turn(p4,shadow)')
        put('restored = turn(p4,genuine)')
        scan('monitored',[plus(rest+[live('u3',v)]) for v in ['genuine','u3','u3','restored']],[12,11,11,11])
        scan('offered',[plus(rest+[live(v,w)]) for v,w in [('u3','genuine'),('shadow','copyHit'),
             ('u3','u3'),('u3','restored')]],[12,12,11,11])
        put('line attached = line(p4,u3)')
        put('line detached = line(p4,shadow)')
        put('case routes = [attached,detached]')
        read('routeBit','compare(u3,routes)',[1,0])
        # Four columns: live, substituted, skipped, undone before capture.
        put('case before = [u3,u3,u3,u3]')
        put('case asserted = [genuine,copyHit,u3,restored]')
        put('case actual = [genuine,u3,u3,restored]')
        put('case doneV = [turn(p4,turn(p4,u3)),u3,u3,turn(p4,turn(p4,u3))]')
        for label,r,f,bits in [('reported','u3','asserted',[1,1,0,0]),
               ('captured','u3','actual',[1,0,0,0]),('late','u3','doneV',[0]*4),
               ('issued','turn(p4,u3)','actual',[0,1,1,1])]:
            read(label,f'other(compare(u3,before),compare({r},{f}))',bits)
        for i,(r,z) in enumerate([('turn(p4,p0)','turn(p4,u3)'),('p0','u3'),('p0','u3'),
                                   ('turn(p4,turn(p4,p0))','turn(p4,turn(p4,u3))')]):
            put(f'case startT{i} = [u3]')
            put(f'case finalT{i} = [{z}]')
            read('carried'+str(i),f'other(compare(p0,startT{i}),compare({r},finalT{i}))',[0])
    return output(s,ex)

def bp():
    # Independent simultaneous fixed scan, all four phases, private bits, actual or diverted target.
    from contract import pulse,code,B
    E=axes(8)
    L=[(p,b,k) for p,b,k in product(range(4),range(2),range(5))]
    vals=E+[1,1,3,3,1,3]+[17+64*p for p in range(4)]
    names=['a'+str(i) for i in range(8)]+['first','second','secondB','third','copyA','copyB']+['act'+str(i) for i in range(4)]
    s=model(names,vals,B);ex={}
    old=lambda k,b:['first','secondB' if b else 'second','third','copyB' if b else 'copyA'][k-1]
    def bits(key,expr,val):
        s.append(f'read {key} = {expr}');ex[key]=val
    for j in range(1,5):
        for label,t in [('start',0),('mid',1),('endV',2)]:
            def term(p,b,k):
                w=old(j,b)
                for _ in range(t*int(j==k)):w=f'turn(act{p},{w})'
                return w
            s.append(f'case {label}{j} = '+vec(term(*a) for a in L))
        for i in range(4):
            expr=f'other(compare(a{i},start{j}),compare(a{i},mid{j}))'
            bits(f'hit{j}b{i}',expr,[int(j==k)*(pulse(p)>> (4+i)&1) for p,b,k in L])
        for i in range(8):
            bits(f'undo{j}b{i}',f'other(compare(a{i},start{j}),compare(a{i},endV{j}))',[0]*len(L))
    for b in range(10):
        terms=[f'hit{j}b{i}' for j in range(1,4) for i in range(4) if (1<<i|((j<<i)<<4))>>b&1]
        bits(f'out{b}',plus(terms) if terms else vec([0]*len(L)),
             [code(p,k)>>b&1 if 1<=k<=3 else 0 for p,_,k in L])
    return output(s,ex)

def main():
    B=os.environ['B']
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)
        for key,call in [('Minimum',lambda:fixture(small)),('Action',lambda:fixture(big)),('Tap',bp)]:
            s,r=call();f=Path('native/'+key+'.obl')
            if '--write' in sys.argv:f.write_text(s)
            assert f.read_text()==s
            v=test(B,tmp,key,s,r)
            if key=='Action':
                print('Named routes',v['routeBit'],'claim',v['reported'],'fixed',v['captured'],
                      'transport',[v['carried'+str(i)][0] for i in range(4)],'end',v['late'],'joint at 64',v['claimedSumR6'],'offered',v['offeredR6'],'monitored',v['monitoredR6'])
            if key=='Tap':
                print('Fixed bank by phase, targets idle, 1, 2, 3, outside',
                      [[sum(v[f'out{i}'][j+10*p]<<i for i in range(10)) for j in range(5)] for p in range(4)])
            f=tmp/'Opposite.obl';f.write_text(s.replace('prove force','refute force',1))
            g=subprocess.run([B,'run',f],capture_output=True,text=True,timeout=240)
            assert g.returncode==2 and not json.loads(g.stdout)['payload']['result']['judgments'][0]['satisfied']
        test(B,tmp,'Controls',Path('source/origin/Controls.obl').read_text(),
             dict(changed=[1,0,0],presentation=[1,1,0],terminal=[0]*3,opened=[0,1]))
if __name__=='__main__':main()
