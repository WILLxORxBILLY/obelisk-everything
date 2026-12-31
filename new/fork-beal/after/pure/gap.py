"""Two same-size 270-input controls for the recognition gap. No SAT solver."""
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from boundary import Bank,reduce,serialize,bits,here

def control(sat):
    n=270
    K=Bank(n)
    a=K.gate
    col=list(range(255))
    power=[]
    for _ in range(8):
        high=[]
        while len(col)>1:
            u,v,w=[col.pop() for _ in range(3)]
            z=K.xor(u,v)
            col.append(K.xor(z,w))
            high.append(K.xor(u,a(z,K.xor(u,w))))
        power.append(col.pop())
        col=high
    core=a(reduce(K.either,power))
    near=reduce(a,power[1:])
    x,y,z=255,256,257
    b=K.xor(x,a(K.xor(x,y),K.xor(x,z)))
    neg=a(b)
    formula=a(b,b if sat else neg)
    some=two=n
    for k in range(258,270):
        two=K.either(two,a(some,k))
        some=K.either(some,k)
    err=K.either(core,a(a(near,formula),a(two)))
    output=a(err)
    def test(s):
        x=s>>15
        y=(s>>12)&7
        z=s&4095
        return int(x!=0 and not(sat and x.bit_count()>=254 and y.bit_count()>=2 and z.bit_count()<=1))
    centre=(((1<<255)-1)<<15)+(7<<12)
    checks=[0,1,32767,1<<15,centre,centre^1,centre^3,centre^(1<<16),centre^(3<<16),centre^(3<<12)]
    rec=serialize(K,output,checks,test)
    assert (rec['A'],rec['T'])==(13*247+7+6+10+1+3*12+2+1,16*247+7*3+1+12+1+6*12+1+3+1)
    assert all(test(centre^(1<<i))==1-sat for i in range(n))
    # Core and tail counts factor. The shell and guard cannot intersect the core.
    tail=256*sum(sat and j.bit_count()>=2 for j in range(8))*sum(j.bit_count()<=1 for j in range(4096))
    size=32768+tail
    assert size<65536
    power=tail.bit_length() if tail else 15
    assert (1<<power)>tail
    return dict(**rec,sat=sat,tail=tail,total=size,dimBound=power,paidLower=n-power-1,
                widthLower=n-power,rank=271 if sat else 16,centre=bits(centre,n))

def main():
    data=[control(s) for s in (0,1)]
    for d in data:
        print('SAT',d['sat'],'error size, affine dimension bound, paid lower, combined lower, rank',
              *[d[k] for k in ['total','dimBound','paidLower','widthLower','rank']])
        print('A T H V c L',*[d[k] for k in ['A','T','H','V','c','L']])
    for key in ['raw','cnf']:
        x,y=[d[key] for d in data]
        assert len(x)==len(y)
        delta=[i for i,(u,v) in enumerate(zip(x,y)) if u!=v]
        assert 0<len(delta)<50
        print(key,'differing bit positions',delta)
    path=here/'gap.json'
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS',len(s),'bytes. Centre and 270 neighbours satisfy the shell test in exactly one variant.')
if __name__=='__main__':main()
