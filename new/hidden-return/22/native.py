"""Generate explicit terms, retaining actor, target and sign spelling separately."""
from relay import *
import subprocess,sys,hashlib
def vec(x):return '['+','.join(map(str,x))+']'
def spelling(x):
    return ''.join('IXZJ'[(x>>j&1)+2*(tri[x]>>j&1)]for j in range(8))
def gen(k):
    d=book[k+'-63-94'];p,u,v,x=d['order'];initial=d['initial']
    L=['model Relay'+k+' { port '+vec(['p'+str(i) for i in range(8)])+' compare = '+json.dumps([[b(i,j) for j in initial] for i in initial])+' }']
    checks=defaultdict(list)
    def let(term):
        n='v'+str(len(L));L.append(n+' = '+term);return n
    def word(*args):return let('enact('+','.join(args)+')')
    def flip(z):return word(z,'"inv"')
    def sign(a,c):return word(word(flip(a),c),'"sign"')
    def save(key,z,m):checks[key].append((z,m))
    def comp(i,j):return 'compare('+i+','+j+')'
    def hit(a,b,undo=False):
        save('hits',comp(a[0],b[0]),1)
        return (let('turn('+b[0]+','+a[0]+')'),word(a[1],flip(b[1]) if undo else b[1]))
    T=[('p'+str(i),let('word("'+spelling(j)+'")'))for i,j in enumerate(initial)]
    start=T.copy()
    for i,j in d['steps']:T[j]=hit(T[j],T[i])
    P,U,V,X=[T[j]for j in [p,u,v,x]]
    Z=hit(P,U);Y=hit(V,U)
    A=[U,V,P,hit(Z,U),hit(V,Z),hit(Z,V)]
    def move(J,i,r=False):
        h=0 if i<8 else i-7
        J[h]=hit(J[h],A[i] if i<8 else J[0],r)
    cases=[globals()['word'](*w)for w in product(range(2),repeat=4)]+json.load(open('data/bypass.json'))['outer']['same']
    for j,w in enumerate(cases):
        J=[X,Y,Z]
        for i in w:move(J,i)
        f=prepare(d);s=trace(*f,w)[-1]
        t,a,c=opened(f[0],s)
        for h in range(3):
            for e,r in enumerate(start):save('grades',comp(r[0],J[h][0]),b(initial[e],s[h][0]))
        save('order',comp(P[0],J[1][0]),1-t)
        R={l:d for l,d in zip("XYZUVPQ",J+[U,V,P,A[4]])}
        for test,bit0 in zip(["ZP","XY","XZ","XU"]+(["YP","ZQ"] if t else ["XV","YU"]),[t,0,1,1,1-t,0]):
            save("reader",comp(R[test[0]][0],R[test[1]][0]),bit0)
        save('left',sign(A[4-2*t][1],J[1][1]),a^t)
        save('right',sign(A[1-t][1],J[2][1]),1^c)
        save('returned',sign(X[1],J[0][1]),a^c)
        for i in reversed(w):move(J,i,True)
        for src,r in zip([X,Y,Z],J):save('reset',sign(src[1],r[1]),0)
    for i,j in reversed(d['steps']):T[j]=hit(T[j],T[i],True)
    for src,r in zip(start,T):save('reset',sign(src[1],r[1]),0)
    n=max(map(len,checks.values()));L+=['read issued = '+vec([1]*n)]
    out=[]
    for key,row in checks.items():
        a,v=zip(*row)
        L.append('read '+key+' = '+vec(a+(a[-1],)*(n-len(a))))
        out.append('prove force(issued,1,other('+key+','+vec(v+(v[-1],)*(n-len(v)))+'),0)')
    L.append('read first = '+vec([w[0]for w in cases]+[1]*(n-len(cases))))
    out+=['refute covers([order,left,right,returned],first)']
    Path('native/Relay'+k+'.obl').write_text('\n'.join(L+out)+'\n')
def smalltest():
    # Four actual observed grade orders on the two possible orientations,
    # followed by the two equal-histogram alternatives.
    d=book['E-63-94']
    L=['model Bound { case 4 }']
    def let(z):
        x='x'+str(len(L));L.append(x+' = '+z);return x
    def act(*z):return let('enact('+','.join(z)+')')
    P,U,V,X=[let('word("'+spelling(i)+'")')for i in (27,91,58,7)]
    C=act(P,U);Y=act(V,U);A=[U,V,P,act(C,U),act(V,C),act(C,V)]
    left=[];right=[];back=[]
    for w in [word(),word(1)]+json.load(open('data/bypass.json'))['outer']['same']:
        J=[X,Y,C];path=[]
        for i in w:
            j=0 if i<8 else i-7
            op=A[i]if not j else J[0]
            J[j]=act(J[j],op);path.append((op,j))
        def sign(a,b):return act(act(act(a,'"inv"'),b),'"sign"')
        left.append(sign(A[4] if w!=word(1) else P,J[1]))
        right.append(sign(X,J[0]))
        for op,j in reversed(path):J[j]=act(J[j],act(op,'"inv"'))
        back.append(sign(Y,J[1]))
    L+=['read active = [1,1,1,1]','read lft = '+vec(left),'read endx = '+vec(right),'read back = '+vec(back),
        'read first = [0,1,0,1]','prove force(active,1,other(lft,[1,0,1,1]),0)','prove force(active,1,endx,1)',
        'prove force(active,1,back,0)','refute covers([lft,endx],first)']
    Path('native/Bound.obl').write_text('\n'.join(L)+'\n')
def audit(d):
    engine=Path(d,'work/fund/rust/target/debug/obelisk-lang')
    scratch=Path(d,'trial22.obl')
    for f in sorted(Path('native').glob('*.obl')):
        txt=f.read_text();props=[r for r in txt.splitlines()if r.startswith(('refute ','prove '))]
        assert len(props)==len(set(props)) and props
        for i in range(-1,len(props)):
            t=txt
            if i>=0:
                old=props[i];a,c=old.split(' ',1)
                t=t.replace(old,('prove'if a=='refute'else 'refute')+' '+c)
            scratch.write_text(t)
            z=subprocess.run([engine,'run',scratch],capture_output=True)
            assert z.stdout,z.stderr[:500]
            u=json.loads(z.stdout)['payload']['result']
            bad=[j for j,v in enumerate(u['judgments'])if not v['satisfied']]
            assert bad==([]if i<0 else [i])and(z.returncode==0)==(i<0),(bad,i,f)
            if i<0:
                verdict=[v['verdict']for v in u['judgments']]
            else:assert [v['verdict']for v in u['judgments']]==verdict
        print(f,'single flips',len(props),'turns',txt.count('turn('),'enact',txt.count('enact('),hashlib.sha256(txt.encode()).hexdigest())
if __name__=='__main__':
    for k in 'EU':gen(k)
    smalltest()
    audit(sys.argv[1])
