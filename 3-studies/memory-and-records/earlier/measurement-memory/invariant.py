"""Reconstruct anonymous cycle scores and shortest identifying readings independently."""
from collections import Counter
from itertools import combinations
from math import gcd
from pathlib import Path
import sys,json

if not __debug__:
    raise RuntimeError('Assertions required')
root=Path(__file__).parent
D=(3**33-1)//2
U=[a for a in range(1,33) if gcd(a,33)==1]
H=sorted({pow(2,i,33) for i in range(33)})
assert len(H)==10 and sorted(set(H)|{5*d%33 for d in H})==U

def cycle(i):
    # Independent integer calculation with no angle or floating-point library.
    code=''
    def base3(k):return str(k//3)+str(k%3)
    for j in range(7):
        k=0 if i==7 else min((j-i)%7,(i-j)%7)
        code+='10'+base3(k)
    code+='10'+base3(i)
    v=int(code+str(sum(map(int,code))%2),3)
    assert not v%2 and len(code)==32
    pos=v*9//2%D
    rows=[]
    for _ in range(33):
        assert pos*18%D
        raw=[2*pos,2*pos+D,-2*pos,D-2*pos]
        sig=tuple(9*(z%(2*D))//(2*D) for z in raw)
        rows.append((pos*18//D,sig))
        pos=9*pos%D
    return rows

def word(row,a,b,k=33):
    return tuple(row[(a*i+b)%33] for i in range(k))

def anon(row):
    seen={}
    return tuple(seen.setdefault(k,len(seen)) for k in row)

def summary(s):
    pairs=[sum(s[i]==s[(i+d)%33] for i in range(33)) for d in range(33)]
    triples=[[i,d] for d in range(1,33) for i in range(33)
             if s[i]==s[(i+d)%33]==s[(i+2*d)%33]]
    return dict(T=len(triples),P=sum(pairs[d] for d in H),
                classes=[sum(pairs[d] for d in range(1,33) if gcd(d,33)==j) for j in (1,3,11)],
                histogram=sorted(Counter(s).values()),hits=triples,pairs=pairs)

def shortest(R,strides,anonymous):
    # Build all ordered transcripts. Equality encoding commutes with truncation.
    families=[{(a,b): (anon if anonymous else tuple)(word(s,a,b))
               for a in strides for b in range(33)} for s in R]
    def clash(k):
        bucket={}
        for j,S in enumerate(families):
            for (a,b),row in S.items():
                t=row[:k]
                if t in bucket and bucket[t][0]!=j:
                    return [bucket[t],(j,a,b)]
                bucket[t]=(j,a,b)
        return None
    lo,hi=0,33
    assert not clash(hi)
    while hi>lo+1:
        mid=(lo+hi)//2
        if clash(mid):lo=mid
        else:hi=mid
    prev=clash(lo)
    assert prev and clash(hi) is None
    return dict(length=hi,witness=prev)

def build():
    source=json.loads((root/'records.json').read_text())
    R=[];out=[]
    allrows=[cycle(i) for i in range(8)]
    assert len({i for row in allrows for i,s in row})==len({s for row in allrows for i,s in row})
    for j,row in enumerate(allrows):
        r=[x for x,s in row]
        for name,stride in [('clock',1),('passive',2)]:
            data=source['samples'][name]['rows'][j]
            assert [(entry[1],tuple(entry[2])) for entry in data[:33]]==list(word(row,stride,0))
        R.append(r)
        out.append(summary(r))
    assert [o['T'] for o in out]==[60,54,46,50,52,36,48,108]
    assert [o['P'] for o in out]==[78,74,76,82,88,66,60,136]
    assert Counter(R[3])==Counter(R[4]) and out[3]['classes']==out[4]['classes']==[138,58,10]
    assert len(set(o['P'] for o in out))==len(set(o['T'] for o in out))==8
    checks=0
    for j,s in enumerate(R):
        for a in U:
            for b in range(33):
                transformed=anon(word(s,a,b))
                v=summary(transformed)
                for field in ('T','histogram','classes'):
                    assert v[field]==out[j][field]
                if a in H:assert v['P']==out[j]['P']
                checks+=1
    print('Verified',checks,'affine clock readings with first-occurrence renaming.')
    for j,v in enumerate(out):
        print('start',j,'dyadic pairs',v['P'],'full pair classes',v['classes'],'ordered triples',v['T'])
    cuts={}
    for name,steps in [('slow',[1]),('fast',[2]),('unknown',[1,2]),('dyadic',H),('all',U)]:
        cuts[name]={}
        for blinded in (False,True):
            v=shortest(R,steps,blinded)
            cuts[name]['anonymous' if blinded else 'named']=v
            print(name,'anonymous' if blinded else 'named',v['length'],'required. One fewer confuses (start, stride, phase)',v['witness'])
    assert cuts['all']['anonymous']['length']==cuts['all']['named']['length']==30
    # Deliberate failures under a wider erasure of time order.
    swapped=R[3][:]
    for a,b in combinations(range(33),2):
        swapped[a],swapped[b]=swapped[b],swapped[a]
        if summary(swapped)['T']!=out[3]['T']:break
        swapped[a],swapped[b]=swapped[b],swapped[a]
    assert Counter(swapped)==Counter(R[3]) and summary(swapped)['T']!=out[3]['T']
    print('Arbitrary reordering control: swap',a,b,'on start 3. T changes from 50 to',summary(swapped)['T'])
    return dict(rows=R,scores=out,units=U,dyadic=H,cuts=cuts)

if __name__=='__main__':
    data=build()
    path=root/'scores.json'
    if sys.argv[1:]==['--write']:
        with path.open('x') as f:json.dump(data,f,separators=(',',':'))
    assert json.loads(path.read_text())==json.loads(json.dumps(data))
    print('All finite invariant checks passed.')
