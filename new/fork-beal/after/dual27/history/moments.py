"""The fixed p=5 and p=7 witnesses, activated in order from four through eight."""
from pathlib import Path
import os,sys
from fractions import Fraction
from math import factorial
sys.path.insert(0,str(Path(os.environ.get('STUDY',Path(__file__).resolve().parents[2]))/'fives26/native'))
from five import (B,F,run,save,array,ingest,tape,rows,path26,source,expected,rank)
pairs=[
([0,1,2,3,4],[0,2,2,4]),
([0,0,5,5,10],[-1,-1,1,1,3,3,3,4,7,8,10,10]),
([1,2,3,4,5,6,7],[1,1,2,2,2,4,4,4,4,4,6,6,6,7,7]),
([0,0,14,21,42,42,56],[-7,-1,0,0,2,2,3,3,3,3,3,6,6,6,11,12,14,15,29,29,29,29,29,29,32,33,33,41,42,44,44,48,50,53,53,53,53,53,53,60]),
([-14,-7,-7,0,7,7,14],[-16,-14,-14,-12,-12,-12,-9,-9,-8,-8,-8,-8,-8,-6,-6,-2,0,0,0,0,0,0,0,2,6,6,8,8,8,8,8,9,9,12,12,12,14,14,16])]
def S(a,j):return sum(t**j for t in a)
def mean(a,j):return Fraction(S(a,j),len(a))
def bits(z):return [x>>i&1 for x in z for i in range(4)]
def lift(a,b):
    return [[t+16 for t in a]*len(b),[t+16 for t in b]*len(a)]
blocks=[lift(a,b)for a,b in pairs]
w=max(sum(a).bit_length()for B0 in blocks for a in B0)
def digit(i,j,b):return S(blocks[i%5][b],j)
def masks(i,j):
    a,b=digit(i,j,0),digit(i,j,1)
    d=a^b
    return (w*i*j+(d&-d).bit_length()-1,int((a&(d&-d))>0)) if d else None
def words(z):
    return [sum(digit(i,j,b)<<(w*i*j)for i,b in enumerate(bits(z)))for j in range(1,9)]
def decoded(W):
    return [int((W[3+i%5]>>k&1)^c)for i in range(40)for k,c in [masks(i,4+i%5)]]
def inverse(Sj,j,d,N):
    # Sj is the measured normalized mean times N. Return active bits only.
    active={}
    for i in reversed(range(d)):
        a,b=(digit(i,j,t)<<(w*j*i) for t in [0,1])
        t=int(abs(Sj-b)<abs(Sj-a))
        if a!=b:active[i]=t
        Sj-=b if t else a
    return active,abs(Sj)/N

def main(exe):
    assert rank([f^F[0] for f in F])==13
    assert B.cols[:4]==[0xaaaa,0xcccc,0xf0f0,0xff00]
    print('signed means and scaled integer difference, multiplicity after padding, first bit offsets')
    for i,(a,b) in enumerate(pairs):
        j=i+4
        assert all(mean(a,t)==mean(b,t) and digit(i,t,0)==digit(i,t,1) for t in range(1,j))
        d=len(b)*S(a,j)-len(a)*S(b,j)
        assert (digit(i,j,0)-digit(i,j,1))==d!=0 and d%factorial(j)==0
        print(len(a),len(b),j,str(mean(a,j)),str(mean(b,j)),d,len(blocks[i][0]),masks(i,j))
    N=sum(len(blocks[i%5][0])for i in range(40))
    print('stride',w,'entries',N,'list bits',N*40*w,'moment bits',sum(range(1,9))*40*w)
    for j in range(1,9):
        count=0
        for i in range(40):
            assert max(digit(i,j,b)for b in [0,1])<1<<(j*w)
            for b in [0,1]:
                for t in range(1,j+1):
                    k=masks(i,t)
                    if k is not None:
                        assert ((digit(i,t,b)<<(w*i*t))>>k[0]&1)^k[1]==b
            if any(masks(i,t) for t in range(1,j+1)):count+=1
        assert count==8*max(j-3,0)
        print('order',j,'independent nonconstant binary readings',count,'fibre size',2**(40-count))
    for j in range(4,9):
        delta=[abs(digit(i,j,0)-digit(i,j,1))for i in range(5)]
        assert [bool(d) for d in delta]==[i+4<=j for i in range(5)]
        assert max(digit(i,j,b)for i in range(5)for b in range(2))*4 < 1<<(w*j)
        r=Fraction(delta[0],2*N)
        print('order',j,'digit gaps',delta,'open radius',str(r))
        m0=sum(digit(i,j,0)<<(w*i*j)for i in range(40))
        m1=m0-digit(0,j,0)+digit(0,j,1)
        mid=Fraction(m0+m1,2)
        assert abs(mid-m0)==abs(mid-m1)==r*N
        assert inverse(mid,j,40,N)[1]==r
        for z in (rows[0],rows[7],rows[89],rows[211],[15]*10):
            for e in (-r*99/100,0,r*99/100):
                got,gap=inverse(words(z)[j-1]+e*N,j,40,N)
                assert gap==abs(e) and got=={i:b for i,b in enumerate(bits(z))if i%5+4<=j}
    example=[0,1,2,3,4,5,6,7,8,9]
    literal=[t<<(w*i)for i,b in enumerate(bits(example))for t in blocks[i%5][b]]
    assert len(literal)==N and words(example)==[S(literal,j)for j in range(1,9)]
    u=[0]*10
    v=[0]*10
    v[1]=1
    assert words(u)[:7]==words(v)[:7] and words(u)!=words(v)
    assert expected(u)!=expected(v)
    # Unscaled transposition hides the site even when all power sums are supplied.
    x=[1]+[0]*9
    y=[0,2]+[0]*8
    def flat(z):return sorted(t for i,b in enumerate(bits(z))for t in blocks[i%5][b])
    assert flat(x)==flat(y) and expected(x)!=expected(y)
    print('positive and negative controls',u,v,x,y)
    # Pull the existing native bank back to one actual digit per raw tap.
    Z=rows+[v]
    table=list(map(words,Z))
    assert all(decoded(W)==bits(z) and ingest(path26,tape(z))==z for z,W in zip(Z,table))
    lines=source(Z).splitlines()
    lines[0]=lines[0].replace('TwoFives','Moments')
    lines[1:41]=[]
    loaders=[]
    for i in range(40):
        j=4+i%5
        k,flip=masks(i,j)
        loaders+=['read d%d = '%i+array(W[j-1]>>k&1 for W in table)]
        loaders+=['read w%d = '%i+('other(d%d,one)'%i if flip else 'd%d'%i)]
    lines[1:1]=['read one = '+array(1 for _ in table)]+loaders
    names=lambda n:'['+','.join('d%d'%i for i in range(40)if 4+i%5<=n)+']'
    lines+=['refute derive('+names(7)+',w4)','prove covers('+names(8)+',w4)']
    V,rec=run(exe,'Moments','\n'.join(lines)+'\n')
    assert rec['cost']['checker']==rec['cost']['change']==4454
    Y=[V['y%d'%i] for i in range(4488)]
    for i,z in enumerate(Z):assert [y[i] for y in Y]==expected(z)
    print('PASS 257 spellings, 4488 outputs, 8 native verdicts with opposite controls')
    save('evidence.json',dict(pairs=pairs,w=w,N=N,example=example,example_moments=list(map(str,words(example))),
            offsets=[masks(i,4+i%5) for i in range(40)],native=rec))

if __name__=='__main__':main(Path(sys.argv[1]).resolve())
