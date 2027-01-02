"""Independent native readout of the grant from the unique Y-return chart.
The chart columns are supplied *derived values*, no physical case acquisition."""
from core import *
from gate import ports,names,J,run,emit,vec
def exercise(t,d,atlas):
    roots=names(8);z=ports(J,roots,ROSTER[t]);v=roots.copy();memo={}
    def put(s):
        if s not in memo:memo[s]=emit(z,s)
        return memo[s]
    def op(f,a,b):return put(f'{f}({a},{b})')
    xor=lambda a,b:op('other',a,b)
    cmp=lambda a,b:op('compare',a,b)
    prod=lambda a,b:op('produce',a,b)
    and2=lambda a,b:op('change',a,b)
    for m in d['seq']:
        i,j=map(int,m);v[j]=op('turn',v[i],v[j])
    A=[v[i]for i in d['order']]
    A.append(reduce(prod,A))
    # Retained functions and their values are not installed addresses.
    def orbit(a,w):
        u=[a]
        for i in w[:-1]:u.append(op('turn',A[i],u[-1]))
        return u
    X=orbit(v[d['x']],d['W']);Y=orbit(v[d['y']],d['V'])
    rep={reduce(lambda a,b:a^b,(ROSTER[t][i]for i in bits(m)),0):m for m in range(256)}
    def val(g):return reduce(xor,(roots[i]for i in bits(rep[g])))
    def projection(g):
        R=d['ring']
        for i in P:
            w=[R[(i+k)%7]for k in range(3)]
            if reduce(lambda a,b:a^b,(abs(d['actors'][k])for k in w))==g:
                return reduce(prod,(A[k]for k in w))
        raise AssertionError
    zero=cmp(A[0],A[0]);one=cmp(A[0],A[1])
    def fourth(u):
        # bit 2 of weight via ripple addition, no case below needs bit 3.
        b0=b1=b2=zero
        for a in u:
            c=and2(b0,a)
            b0,b1,b2=xor(b0,a),xor(b1,c),xor(b2,and2(c,b1))
        return b0,b1,b2
    data=[];err=[];actual=[];waiting=[]
    for c,a in zip(d['cuts'],atlas):
        p=projection(a['z']);x=X[c['r']];y=Y[(d['u']-c['s'])%7]
        u=[cmp(p,val(g))for g in a['cases']]
        for h in A:err.append(xor(cmp(p,h),cmp(x,h)))
        bit0,bit1,bit2=fourth(u);err.extend([bit0,xor(bit1,one)])
        actual.append(cmp(x,y));waiting.append(bit2);data+=u
    for k,l in [('err',err),('responses',data),('live',actual),('weightFourBit',waiting)]:
        z.append('read '+k+' = '+vec(l))
    z+=['prove force(other(err,err),0,err,0)','prove force(weightFourBit,0,live,1)',
        'prove force(weightFourBit,1,live,0)','refute force(weightFourBit,0,live,0)',
        'refute covers(live,'+vec(actual[1:]+actual[:1])+')']
    out=run(z,'Geometry'+t)
    assert out['weightFourBit']==[c['owner']for c in d['cuts']]
    assert out['responses']==[B[a['z']][g]for a in atlas for g in a['cases']]
    print(t,'native geometry',len(data),'case answers, 49 weight decodes, projections and live polarity verified')
if __name__=='__main__':
    D=json.load(open('geometry.json'))
    for k,d in json.load(open('pair.json')).items():exercise(k,d,D[k])
