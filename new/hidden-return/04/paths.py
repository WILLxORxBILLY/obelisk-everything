"""Exact atlas paths. Ordinary rational arithmetic and one quadratic field."""
from fractions import Fraction as F
from controls import save
import json,csv
from pathlib import Path

class R:
    def __init__(self,a,b=0):
        self.a,self.b=F(a),F(b)
    def __add__(self,y):
        y=lift(y);return R(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return R(-self.a,-self.b)
    def __sub__(self,y):return self+-lift(y)
    def __rsub__(self,y):return lift(y)+-self
    def __mul__(self,y):
        y=lift(y);return R(self.a*y.a+3*self.b*y.b,self.b*y.a+self.a*y.b)
    __rmul__=__mul__
    def __truediv__(self,y):
        y=lift(y)
        return self*R(y.a/(y.a**2-3*y.b**2),-y.b/(y.a**2-3*y.b**2))
    def __rtruediv__(self,y):return lift(y)/self
    def __eq__(self,y):
        y=lift(y);return self.a==y.a and self.b==y.b
    def __bool__(self):return bool(self.a or self.b)
    def __str__(self):return str(self.a)+'|'+str(self.b)
def lift(x):return x if isinstance(x,R) else R(x)
def rotor(x):return [0,3,1,2][x]
def bit(x):return x%2
def matrices(n,f):return [[F(int(f(i)==j)) for j in range(n)] for i in range(n)]
def mix(A,B,p):return [[(1-p)*x+p*y for x,y in zip(a,b)] for a,b in zip(A,B)]
def dot(a,b):return sum(u*v for u,v in zip(a,b))
def apply(p,M):return [dot(p,col) for col in zip(*M)]
def pull(M,p):return [dot(row,p) for row in M]
def path(labels,p,M,Y,act,caption,record=None):
    n=len(p);L=range(n);T=len(M)
    assert len(Y)==T+1 and len(act)==T and sum(p)==1
    f=[p];rev=[]
    for m in M:
        assert all(sum(row)==1 for row in m)
        g=apply(f[-1],m)
        rev.append([[m[i][j]*f[-1][i]/g[j] if g[j] else F(0) for i in L] for j in L])
        f.append(g)
    ev=1 if dot(f[-1],Y[-1]) else 0
    b=[[F(int(y==ev)) for y in Y[-1]]]
    for m in M[::-1]:b.insert(0,pull(m,b[0]))
    sm=[[v*z/dot(row,lik) for v,z in zip(row,lik)] for row,lik in zip(f,b)]
    for j in range(T):assert apply(sm[j+1],rev[j])==sm[j]
    # Moment for the query at t, as a function of the initial point.
    response=[];classes=[];geometry=[]
    for t in range(T+1):
        h=list(map(F,Y[t]))
        for m in M[:t][::-1]:h=pull(m,h)
        assert dot(h,p)==dot(Y[t],f[t])
        response.append(h)
        classes.append([next(j for j in L if h[j]==h[i]) for i in L])
        mean=1-2*dot(h,p)
        eig=4*(dot(p,[z*z for z in h])-dot(p,h)*dot(p,h))
        center=dot(h,p)
        assert eig==sum(4*p[i]*(h[i]-center)*(h[i]-center) for i in L)
        # Record is a declared coarsening of the current state.
        groups=record if record is not None else [0]*n
        D=F(0)
        for g in sorted(set(groups)):
            a=sum(m for i,m in enumerate(f[t]) if groups[i]==g)
            if a:
                z=sum(m*(1-2*Y[t][i]) for i,m in enumerate(f[t]) if groups[i]==g)
                D+=a-z*z/a
        geometry.append([mean,D,mean*mean+D,eig])
    return dict(labels=labels,M=M,f=f,rev=rev,b=b,s=sm,Y=Y,ev=ev,act=act,caption=caption,
                response=response,classes=classes,geo=geometry)
def data():
    out={}
    def put(key,*args):
        out[key]=path(*args)
    def ident(n):return matrices(n,lambda x:x)
    for tag in ['phase','erased','absent','refusal']:
        n=4
        y=[0,1,0,0]
        L=[matrices(n,lambda i: i+2 if i<2 else i)]*2 if tag=='refusal' else [matrices(n,lambda i:i^2)]
        put('door/'+tag,['live 0','live 1','sink 0','sink 1'],[F(1,2)]*2+[F(0)]*2,L,[y]*(1+len(L)),
            ['Advance']+(['Refuse'] if tag=='refusal' else []),'Mark · equally likely live starts. The unused half of the physical swap is shown faintly.')
    for mode in ['overlap','public']:
        put('bridge/'+mode,['Left','Middle','Right'],[F(1,3)]*3,[ident(3)],[[0,0,1]]*2,['Hold'],
            'Diagnostic right-hand indicator, outside the promised menu. It locates a point for the annotation.')
    words=json.loads(Path('data/seeds.json').read_text())['3']
    for tag in ['free','odd','psd','tight','independent','reuse']:
        W={'free':['000','111'],'independent':['000','011','101','110'],'reuse':['000','111']}.get(tag,words)
        n=len(W)
        for edge in range(3):
            letters='ABC';a=letters[edge];b=letters[(edge+1)%3]
            first=[int(w[edge]) for w in W];last=[int(w[(edge+1)%3]) for w in W]
            put('ring/'+tag+'/'+str(edge),W,[F(1,n)]*n,
                [ident(n),matrices(n,lambda i:i^1) if tag=='free' else ident(n),ident(n)],
                [first,first,last,last],['Read '+a,'Separate' if tag=='free' else 'Undo '+a,'Read '+b],
                'Probe bit · '+a+' then '+b+'. Each seed is a triple of potential answers. Only the named probes are released.')
    clocks=json.loads(Path('data/clocks.json').read_text())
    for key in ['2','3','free']:
        reg=clocks['2' if key=='free' else key]
        n=len(reg['p']);T=n-1
        w=matrices(n,lambda i:reg['p'][i])
        if key=='free':w=ident(n)
        noop=matrices(n,lambda i:(i%2)*2+i//2) if key=='free' else ident(n)
        put('delay/'+key,[format(i,'0'+str(n.bit_length()-1)+'b') for i in range(n)],[F(1,n)]*n,
            [noop]+[w]*T,[[i%2 for i in range(n)]]*(T+2),['Read + swap' if key=='free' else 'Read + undo']+['Wait']*T,
            'Low bit · only the first and selected second readings are released. Choose the stop on the timeline. Smoothing uses the final date.')
    n=3
    witness=json.loads(Path('data/plans.json').read_text())['delay3']['witness']
    assert witness['n']==6 and witness['roots']==[0,1,2,3]
    W=witness['perms']['W'];Y=[int(tag['A']) for tag in witness['tags']]
    assert W==[0,3,5,4,2,1] and Y==[0,0,1,1,1,0]
    put('delay/anchor',['s'+str(i) for i in range(6)],[F(1,4)]*4+[F(0)]*2,
        [ident(6)]+[matrices(6,lambda i:W[i])]*5,[Y]*7,['Read + undo']+['Wait']*5,
        'Four equally likely starts on s0–s3. Demand delays one to three. Four and five are outside the menu.')
    put('stop/held',['Y0 K0','Y0 K1','Y1 K1'],[F(2,3),F(1,3),F(0)],
        [matrices(3,lambda i:[0,2,1][i])]*5,[[0,0,1]]*6,['Reuse']*5,'Displayed mark · one retained actor K. The initial weights are 2 to 1.')
    put('stop/fresh',['Y0','Y1'],[F(1),F(0)],[mix(ident(2),matrices(2,lambda i:i^1),F(1,3))]*5,[[0,1]]*6,
        ['Redraw']*5,'Displayed mark · each turn draws a fresh actor with probability 1/3 of a toggle.')
    for rule in ['hold','pulse','feedback']:
        for q in map(F,['0','1/8','1/4','1/2']):
            def f(i):
                k=i%2
                a={'hold':0,'pulse':1,'feedback':k}[rule]
                return 2*rotor(i//2)+(k^(a*(i>>2)))
            mat=mix(matrices(8,f),matrices(8,lambda i:f(i)^1),q)
            put('pulse/'+rule+'/'+str(q),[format(i,'03b') for i in range(8)],[F(1,8)]*8,[mat]*6,
                [[i%2 for i in range(8)]]*7,[{'hold':'Hold','pulse':'Pulse','feedback':'Pulse if 1'}[rule]]*6,
                'Sign K · uniform start on UVK. Read K before acting. Curves condition only on the terminal bit.',[i//2 for i in range(8)])
    vec=[R(*map(int,r['three_v'].split()))/3 for r in csv.DictReader(Path('../03/data/phase.csv').open())]
    q=R(-3,2)
    C=mix(ident(12),matrices(12,lambda i:(i+1)%12),q)
    for side in [1,-1]:
        p=[F(1,12)+side*z/24 for z in vec]
        put('alias/'+str(side),['φ'+str(i) for i in range(12)],p,[C]*6,[[0]+[1]*11]*7,['Wait']*6,
            'Sign K · given initial UV = 00. Rotor and gate comparisons use all four pasts in the separate-law experiment.')
    for t in range(7):
        m=out['alias/1']['f'][t][0]-out['alias/-1']['f'][t][0]
        assert (m==0)==(t%3==1)
    Path('data/paths.json').write_text(json.dumps(out,sort_keys=True,default=str,separators=(',',':'))+'\n')
    print(len(out),'paths with exact conditional reverses, future responses and signed coordinates')
if __name__=='__main__':data()
