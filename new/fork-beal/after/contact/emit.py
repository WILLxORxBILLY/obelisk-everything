from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from contact import Frame, bit
def arr(v):return '['+','.join(map(str,v))+']'
def op(tag,*items):
    if len(items)==1:return items[0]
    n=len(items)//2
    return tag+'('+op(tag,*items[:n])+','+op(tag,*items[n:])+')'
def add(*t):return op('other',*t)
def mul(*t):return op('change',*t)
def nt(t):return add(t,'1')
def sg(t):return 'enact('+t+',"sign")'
def inv(t):return 'enact('+t+',"inv")'
def en(*t):return 'enact('+','.join(t)+')'
def cp(x,y):return 'compare('+x+','+y+')'
def sense(x,y):return sg(en(x,y,inv(en(y,x))))
def mux(b,y,n):return 'branch('+','.join([b,y,n])+')'
def put(x,y):return x+' = '+y
def install(C,h,flip=0,fault='',bridge=None):
    n=C.n
    E=['axis'+str(i) for i in range(n)]
    D=['ref'+str(i) for i in range(n)]
    roles=['aaP','aaQ','aaR','aaS']
    if bridge:
        assert all(C.c[x]<64 for x in h)
        n=6
        E=['g'+str(C.n)+bridge+'Chart'+s for s in ['P','Q','R','H','K','Dual']]

        lines=Path('fixtures/Bridge.obl').read_text().replace('\n}', '\n case 2\n}',1).splitlines()
        if h==[3,35,4,68] and C.n==8:
            lines+=['# The selected square, Origin 62. Both actors from chart receipts.',
                    'firstA = produce('+E[0]+','+E[1]+')',
                    'nextV = other(firstA,'+E[3]+')',
                    'aaP = turn(firstA,g8'+bridge+'Held)',
                    'aaQ = produce(aaP,firstA)',
                    'aaR = produce(aaP,'+E[0]+')',
                    'aaS = produce(aaR,nextV)']
        else:
          for name,x in zip(roles,h):
            lines.append(put(name,add(*[v for j,v in enumerate(E) if bit(C.c[x],j)])))
    else:
        G=h+C.e
        lines=['model Cross {',' port '+arr(roles+E),' compare = '+arr([arr([C.B(x,y) for y in G])for x in G]),' case 2','}']
    write=lines.append
    def emit(x,y):
        write(put(x,y))
        return x
    def word(x,t):return emit(x,'word("'+C.spell(t)+'")')
    def show(k):emit('read log'+k,arr([k,k]))
    T=C.stamp(7)
    H=[C.stamp(t,bit(flip,i))for i,t in enumerate(h)]
    alt={'phase':(7,2),'quarter':(7,1),'grade':C.stamp(39)}.get(fault,T)
    if fault=='axis':H[1]=C.stamp(C.e[2]^h[1])
    if fault=='square':H[1]=C.mul((0,1),H[1])
    write('# Signed installation. Fixed chart references.')
    for x,v in zip(D,C.e):word(x,C.stamp(v))
    X=['lhsX','lhsY','rhsZ','rhsW']
    for x,t in zip(X,H):word(x,t)
    word('unitI',(0,1))
    word('negI',(0,2))
    word('unitW',(0,0))
    word('rootA',T)
    word('rootB',alt)
    def equal(x,y):
        t=emit('diff'+x+y,en(x,inv(y)))
        return mul(nt(sg(t)),nt(sg(en('unitI',t))),*[nt(sense(t,d))for d in D])
    write('# Endpoints, positivity, chart and root agreement')
    p,q,r,s=roles
    x,y,z,w=X
    ok=[cp(p,q),cp(r,s)]
    for l,j in zip(X,roles):
        ok.append(nt(sg(en(l,l))))
        ok.extend(nt(add(sense(l,d),cp(j,e)))for e,d in zip(E,D))
        ok.extend(nt(sense(l,d)) for d in D[n:])
    emit('parentsOK',mul(*ok))
    emit('locked',equal('rootA','rootB'))
    emit('ready',mul('parentsOK','locked'))
    emit('actA','produce(aaP,aaQ)')
    emit('actB','produce(aaR,aaS)')
    emit('liftA',en('unitI',x,y))
    emit('liftB',en('unitI',z,w))
    emit('gradeBack','turn(actB,turn(actA,turn(actA,turn(actB,aaP))))')
    emit('orderL','turn(actA,turn(actB,actA))')
    emit('orderR','turn(actB,turn(actA,actA))')
    emit('aliasAB',mul(*[nt(cp('other(actA,actB)',d))for d in E]))
    ms=[]
    back=[]
    for i,(a,b) in enumerate([(x,z),(x,w),(y,z),(y,w)]):
        j=str(i)
        write('# Two ordered products, split tags and rejoin '+j)
        for lr,c,d,o in [('L',a,b,'rootA'),('R',b,a,'rootB')]:
            f=emit('leg'+lr+j,en(c,d))
            t=emit('run'+lr+j,en(f,o))
            rev=emit('back'+lr+j,en(inv(f),t))
            back.append(equal(rev,o))
        M=emit('mar'+j,cp(roles[i//2],roles[i%2+2]))
        ms.append(M)
        tag=emit('tag'+j,add(sg('runL'+j),sg('runR'+j)))
        emit('plus'+j,mul('ready',nt(tag)))
        emit('minus'+j,mul('ready',tag))
        emit('joinL'+j,add('plus'+j,'minus'+j))
        emit('joinR'+j,add(sg('runL'+j),'minus'+j))
    emit('restored',mul(*back))
    write('# Relative return. Materialize four words. Branch only on bits.')
    m,t,d,f=ms
    emit('odd',add(*ms))
    emit('rowDiff',add(m,d))
    emit('colDiff',add(m,t))
    emit('uniform',mul(nt('rowDiff'),nt('colDiff'),nt(add(m,f))))
    emit('negative',mul('uniform',m))
    candidates=['unitW',emit('ka',en('negI',x,y)),emit('kb',en(z,w)),emit('kab',en('ka','kb'))]
    def select(ls):
        a,b,c,d=ls
        return mux('colDiff',mux('rowDiff',d,c),mux('rowDiff',b,a))
    emit('wordOK',mul('ready',nt('odd')))
    emit('echoHigh',add(m,select([sg(u)for u in candidates])))
    emit('echoLow',add('echoHigh',select([sg(en('unitI',u))for u in candidates]),m))
    for i,j in enumerate(E):
        emit('echo'+str(i),add(mul('rowDiff',cp('actA',j)),mul('colDiff',cp('actB',j))))
    emit('central',mul(*[nt('echo'+str(i))for i in range(n)]))
    emit('scalarOK',mul('wordOK','central'))
    emit('answer',mul('scalarOK','echoHigh'))
    emit('refused',nt('scalarOK'))
    emit('distinctOK',mul('ready',nt('aliasAB')))
    emit('directOK',mul('distinctOK','uniform'))
    emit('directSign',mul('distinctOK','negative'))
    for k in ['ready','scalarOK','refused','answer','distinctOK','directOK','directSign','restored','odd','aliasAB']+ms:show(k)
    write('# The actual two-point sign carrier. Keep both sectors for a second use.')
    emit('rootN',en('rootA','negI'))
    emit('case anchor','[rootA,rootN]')
    emit('posH',sg('rootA'))
    emit('negH',sg('rootN'))
    emit('read seedH','[posH,negH]')
    steps=[]
    for j in '0123':
        t=emit('swap'+j,en('legL'+j,inv('legR'+j)))
        steps.append('enact('+t+')')
        dirs=[]
        for i,o in enumerate(['rootA','rootN']):
            f=emit('visit'+j+str(i),en(o,t))
            dirs.append(emit('voice'+j+str(i),sg(f)))
            emit('again'+j+str(i),en(f,t))
        emit('read after'+j,arr(dirs))
        emit('read step'+j,add('after'+j,'seedH'))
        emit('read dark'+j,mul('step'+j,'logready'))
        emit('read light'+j,add('logready','dark'+j))
        # Second passage of the entire occupied input, including the other sector.
        emit('read returned'+j,mux('step'+j,'dark'+j,'light'+j))
        emit('read stray'+j,add('logready','returned'+j))
        write('prove force(logrestored,1,other(returned'+j+',logready),0)')
        write('prove force(logrestored,1,stray'+j+',0)')
        write('prove covers([seedH],after'+j+')')
    write('prove reuse(anchor,seedH,'+arr(steps)+')')
    write('prove reversible(anchor,seedH,seedH,'+arr(steps)+')')
    write('refute covers([logready],seedH)')
    write('refute force(logrestored,1,seedH,0)')
    write('refute force(logrestored,0,seedH,0)')
    write('prove force(logrestored,1,logrestored,1)')
    write('prove covers([logready,logaliasAB,logmar0,logmar1,logmar2,logmar3],logdirectOK)')
    write('prove force(logrestored,1,other(logscalarOK,logrefused),1)')
    return '\n'.join(lines)+'\n'
def panel():
    C=Frame(6)
    lines=['model Panel { case 16 }']
    for i in range(16):
        for n,t in zip('xyzw',C.pick(i)):
            lines.append(put(n+str(i),'word("'+C.words[t]+'")'))
        for j,(a,b) in enumerate(['xz','xw','yz','yw']):
            lines.append(put('p'+str(j)+'at'+str(i),sense(a+str(i),b+str(i))))
    for j in range(4):
        lines.append(put('read g'+str(j),arr('p'+str(j)+'at'+str(i) for i in range(16))))
    lines.extend("""read same = other(g0,g0)
read ones = [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
read accept = change(change(other(ones,other(g0,g1)),other(ones,other(g0,g2))),other(ones,other(g0,g3)))
read answer = change(accept,g0)
read parity = other(other(g0,g1),other(g2,g3))
read pending = change(answer,other(accept,ones))
prove covers([g0,g1,g2,g3],[accept,answer])
refute covers([parity],accept)
refute covers([accept],answer)
prove force(answer,1,accept,1)
refute force(accept,1,answer,0)
refute force(pending,1,answer,0)""".splitlines())
    for j in range(4):
        lines.append('refute covers('+arr(['g'+str(i)for i in range(4)if i!=j])+',accept)')
    return '\n'.join(lines)+'\n'
def phase():
    lines=['# Report 20. A checkerboard carried by the real low six chart.']
    for j,x in enumerate([7,8,11,55]):
        lines.append(put('cp'+str(j),add(*['p'+str(i)for i in range(6)if bit(x,i)])))
    lines+= """firstAct = produce(cp0,cp1)
secondAct = produce(cp2,cp3)
contactEcho = other(firstAct,secondAct)
read signal = compare(contactEcho,xs)
read continues = compare(contactEcho,f4as)
read erased = compare(contactEcho,pools)
prove force(one,1,other(signal,mask),0)
prove force(one,1,other(continues,signal),0)
prove force(one,1,other(erased,signal),0)
refute force(one,1,signal,0)
refute covers([at9b0,at9b1],signal)
refute covers([at9b0,at9b1,signal],phase9b0)
prove covers([hit0,hit1,hit2,hit3,hit4],signal)""".splitlines()
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    C=Frame(8)
    for k,s in [('Cross.obl',install(C,[3,35,4,68],bridge='e')),('Panel.obl',panel()),('Phase.inc',phase())]:
        if '--write' in sys.argv:Path(k).write_text(s)
        assert s==Path(k).read_text()
