"""Pure F18 service once armed. Independent binary replies are additional inputs."""
from couple import *

def setup(t):
    n=Native(t)
    keys=[]
    for i in range(1,64):
        a='t'+str(i)
        r=n.auto(n.turn('p2',n.xor(n.turn('p1',a),a)))
        q=n.auto(n.xor(r,'p3'))
        v=n.auto(n.xor('p1',n.mask(q,n.dual(i))))
        keys.append((v,n.auto(n.xor(v,a))))
    n.group('keys')
    return n,keys

def service(n,keys,address,j,data):
    bank=address+['p1']*93+['p'+str(1+b) for b in digits(data,63)]+['p1']*2
    w=fan()
    n.issue(bank,w);n.group('oneHot')
    active=[];returned=[];motion=[];reply=[];want=[];wantg=[];wantreply=[]
    for i,(v,k) in enumerate(keys,1):
        t='t'+str(i)
        g=n.auto(n.turn(k,bank[5+i]))
        event=n.auto(n.turn(g,t))
        site=n.auto(n.turn(g,event))
        # The *restored* site replies. No profile addition during service.
        back=n.auto(n.turn(site,g))
        bank[5+i]=n.auto(n.turn(v,n.turn(k,back)))
        active.append(event);returned.append(site);motion.append(g);reply.append(back)
        s=int(i==j)
        y=1<<max(b for b in range(6) if n.t.B(i,1<<b))
        u=128^(n.t.Q(i)*y)
        gval=128^(s*64)^((s^1^n.t.Q(i))*(u^n.tag(i)))
        wantg.append(gval)
        wantreply.append(gval^(s*n.tag(i)))
        want.append(n.tag(i)^(gval*s))
    n.group('six')
    n.expect('pulse',motion,wantg);n.expect('delta',active,want)
    n.expect('returned',returned,[n.tag(i) for i in range(1,64)])
    n.expect('response',reply,wantreply)
    strobe=digits(j,6)+[int(i==j) for i in range(1,64)]+[0]*30
    n.rails('accepted',bank[:99],strobe)
    # Private rail per physical site, same address can give either answer.
    take=[]
    for i in range(1,64):
        a=(162,i+5,i+98,'A')
        take.extend([a,(163,162,'C'),*inv([a])])
    n.issue(bank,take)
    d=bit(data,j-1) if j else 0
    n.rails('bus',bank,strobe+digits(data,63)+[0,d])
    n.group('query')
    n.issue(bank,inv(w))
    n.rails('export',bank,digits(j,6)+[0]*93+digits(data,63)+[0,d])
    n.group('unfan')
    return d

def literal_echo(b):
    n,keys=setup(Tree())
    e,w=prior('machine.py').program('Dense','Open')
    reg=n.prepare(e,[(0,11089,68)])
    n.issue(reg,w);n.group('literalOpen')
    data=(0x17586a59b3a9&~(1<<14))|(b<<14)
    assert service(n,keys,reg[74:80],15,data)==b
    n.issue(reg,inv(w));n.group('reverse')
    n.rails('restored',reg,digits(11089,68)+[0]*(e-68))
    return n
def fixture(j):
    n,keys=setup(Tree(*ALT))
    service(n,keys,n.prepare(6,[(0,j,6)]),j,0x6a928a7a92895873)
    return n
if __name__=='__main__':
    for label,n in [('Off',fixture(0)),('High',fixture(63)),('BusZero',literal_echo(0)),('BusOne',literal_echo(1))]:
        run(n,label,sys.argv[1],ROOT/'native/live','--record' in sys.argv)
