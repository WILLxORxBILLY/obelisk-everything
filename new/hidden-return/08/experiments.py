"""Exact controls, including counterexamples to the tempting weakenings."""
from itertools import product
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
import json,sys
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices

def store(k,data):Path('data',k+'.json').write_text(json.dumps(data,default=str,separators=(',',':'),sort_keys=True)+'\n')
def read(k):return json.loads(Path('data',k+'.json').read_text())
paths={}
def rotate(n):return matrices(n,lambda i:(i+1)%n)
def here(x):return F(x)
def cyc(name,n,ticks,events,caption,labels=None):
    paths[name]=path(labels or [str(i) for i in range(n)],[F(1,n)]*n,
        [rotate(n)]*ticks,[events]*(1+ticks),['W']*ticks,caption)

def sync():
    a=read('linear')
    for i in range(4):
        cyc('sync/'+str(i),4,4+i,[1,0,0,0],
           'Uniform private phase in the compiled product. The diagnostic is M. The final mark selects the same phase as at the chosen start. The display conditions on it for audit. No device reads that flag as a third answer.',
           ['Entry','Test','Drain','Halt'])
    # Clamping a mark and a constant hidden unit is a proof operation only.
    D=read('device');assert D['points']==4*D['grid']*24*D['words']
    E=[F(v['e']) for v in a['vals']]
    assert E==[F(1,2**i) for i in range(4)]
    store('sync',dict(labels=['Entry','Test','Drain','Halt'],elapsed=E,
        rows=[[E[(j-i)%4] for j in range(4)] for i in range(4)],
        joint=[[E[(j-i)%4]/(4*a['unit']) for j in range(4)] for i in range(4)]))

def score(t,p):
    c,x,y=t
    return 2*(y*p*p-2*x*p+c)+(1-c)*p*p

def audit():
    # Exact identity, including corners with artificial incoming coordinates.
    seen=tight=0
    for c,x,y,z,J,u,v in product(range(5),repeat=7):
        if max(x,y,z)>c or J>4-c or max(u,v)>J:continue
        c,x,y,z,J,u,v=[F(i,4) for i in (c,x,y,z,J,u,v)]
        t=(c,x,y);b=(c-z+J,2*(x-z)+u,4*(y-z)+v)
        for p in [1,2,F(5,3),16]:
            gap=score(t,2*p)-score(b,p)-z*p*p
            terms=[2*z*(p-1)*(3*p-1),3*p*p*(1-c-J),2*p*p*(J-v),2*(p-1)*(p+1)*J,4*p*u]
            assert min(terms)>=0 and gap==sum(terms)
            seen+=1;tight+=int(gap==0 and z>0)
    assert tight
    # A fake zero can pass precisely n-1 transitions of this local test.
    records={}
    for n in [1,2,3,4,6,8,16,32]:
        for bad in [0,1]:
            z=F(bad,4**(n+1));k=('bad' if bad else 'ok')+str(n)
            a=[F(1),F(1,2**n),F(1,4**n)]
            rec=[]
            for j in range(n+1):
                c,x,y=a;v=z if j==0 else F(int(j==n and not bad));p=2**(n-j)
                assert 0<=x<=c and 0<=y<=c and 0<=v<=c
                test=y-2*x+c
                assert (test<0)==bool(bad and j==n)
                if j<n:assert 2*x+c-v<=2*c
                rec.append(dict(t=j,c=c,x=x,y=y,z=v,endpoint=test,p=p,credit=score(a,p)))
                a=[c-v,2*(x-v),4*(y-v)]
            records[k]=rec
            if n in [2,4,6]:
                # A common uniform grid variable r. The diagnostic r<x_t
                # uses nested thresholds. This projection has Markov transitions.
                vals=[v['x'] for v in rec];M=[]
                for a,b in zip(vals,vals[1:]):
                    assert a<=b
                    M.append([[(1-b)/(1-a),(b-a)/(1-a)],[0,1]])
                paths['drain/'+k]=path(['outside','inside'],[1-vals[0],vals[0]],M,[[0,1]]*(n+1),['test']*n,
                  'One uniform grid coordinate, shown inside the nested sets of size x. The faulty prefix is a proposed set of rows. Its last row fails. This projected graph has no authority to execute the proposal.')
    store('drain',records)
    print(seen,'rational score identities,',tight,'sharp with positive exit. Lookahead n vs n-1 through 32.')
def paired():
    # Rational streams with a fixed joint point, no redraw after a command.
    exact=0;records={}
    for d in range(2,17):
        for a in range(1,d//4+1):
            q=F(a,d);carry=lambda r:int(r+a>=d)
            triples=[]
            for i,j in product(range(d),repeat=2):
                x,y=(i+a)%d,(j+a)%d
                assert int(x>=y)-int(i>=j)==carry(j)-carry(i)
                assert F(sum(carry((i+a*l)%d) for l in range(d)),d)==q
                triples.append([i,j,carry(i),carry(j),int(i>=j)])
            for k in range(d):
                both=sum(carry(i)*carry((j+k*a)%d) for i,j in product(range(d),repeat=2))
                assert F(both,d*d)==q*q
                exact+=1
            if a==1 and d in [4,6,8]:
                # Condition the diagnostic on the second starting residue being zero.
                cyc('freq/'+str(d),d,d,[carry(i) for i in range(d)],
                    'First residue of the paired construction. The second starts at zero for the drawn path. Full comparisons average over independent initial residues. One shared wait advances both.')
                records[str(d)]=dict(d=d,q=q,transitions=triples,product=q*q,agree=1-2*q+2*q*q)
    # Counterfeit 1. Permanent E/H bits, independent on the initial point,
    # satisfy all first and cross products. Their frequencies can differ.
    # Counterfeit 2. Lock H=E. The frequency balance then holds, product fails.
    for label in ('apart','tied'):
        triples=[(int(i==0),int((j if label=='apart' else i)==0)) for i,j in product(range(4),repeat=2)]
        prod=F(sum(a*b for a,b in triples),16);q=F(1,4)
        assert prod==(q*q if label=='apart' else q)
        records[label]=dict(d=4,q=q,product=prod,agree=1-2*q+2*prod)
        paths['freq/'+label]=path(['silent','always'],[1-q,q],[matrices(2,lambda i:i)]*4,[[0,1]]*5,['W']*4,
            'This deliberately failing projection holds E fixed on each seed. One quarter of the seeds have frequency one, the rest frequency zero.')
    store('frequency',records)
    print(exact,'all-lag frequency products plus two incompatible controls')
def ages():
    result={}
    for mode,H in [('halt',3),('loop',4),('long',8),('reset',5)]:
        m=H+1
        age=[F(1,2**j) for j in range(m)]
        assert all(v>sum(age[j+1:]) for j,v in enumerate(age))
        result[mode]=dict(H=H,ages=age,needed=age+([F(1)] if mode=='halt' else [age[-1]/2]),shown=age+[F(1)])
        cyc('age/'+mode,m,m,[int(i==0) for i in range(m)],
          'Candidate cycle with a displayed first-phase diagnostic. The elapsed curve is conditional on this starting phase. A wrap is authorized only at halt.')
    store('age',result)
def orders():
    from math import lcm
    # Bare private experiment q=1/b. Enumerate all pairs of calendar dates.
    private={}
    for b in range(4,25):
        cells=Counter()
        for x,y in product(range(b),repeat=2):
            i=next(j for j in range(b) if (x+j)%b==b-1)
            lag=next(j for j in range(b) if (y+i+j)%b==b-1)
            cells[i,lag]+=1
        assert len(cells)==b*b and min(cells.values())==max(cells.values())==1
        private[b]=dict(pairs=len(cells),max_weight=F(1,b*b),period=b)
    # Check the two necessary divisibilities by direct enumeration of orders.
    # Lengths here are synthetic costs, not assertions of interpreter runtimes.
    examples=[]
    for K,n,L in product((4,9,36),range(5),range(2,21)):
        b=K*4**n
        P=lcm(b,L)
        hits=[b*j for j in range(1,2*P//b+1) if (b*j)%L==0]
        assert hits==[P,2*P] and P%(K*2**n)==0
        examples.append(dict(K=K,n=n,L=L,b=b,order=P,seeds_at_least=max(L+1,b*b)))
    store('order',dict(private=private,arithmetic=examples))
    print(len(private),'private covers and',len(examples),'joint period tests')
if __name__=='__main__':
    sync();audit();paired();ages();orders();store('paths',paths)
    print(len(paths),'new paths',sum(len(x['f']) for x in paths.values()),'ticks')
