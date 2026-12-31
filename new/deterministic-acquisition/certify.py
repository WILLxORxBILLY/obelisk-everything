"""Recompute literal cubic columns without the quotient expansion. Propagate every noisy child."""
import json, struct, hashlib, itertools
from pathlib import Path
import numpy as np
from math import comb
from finite import eight,run6,cube,axes

def lower(N,t,q):
    return N*sum(comb(q-1,j) for j in range(t+1))>1<<(q-1)
def eight_certificates():
    A,Q,_=eight()
    assert len(A)==len(set(A))==4608
    F=np.asarray(A,dtype='uint16')
    parity=np.asarray([i.bit_count()%2 for i in range(256)],dtype='uint8')
    gram=(parity[F[:,:,None]&F[:,None,:]])
    assert np.all(gram==np.eye(8))
    masks=[]
    for x,y,z in Q:
        a=parity[F&x]*parity[F&y]*parity[F&z]
        column=np.bitwise_xor.reduce(a,axis=1)^parity[x&y&z]
        masks.append(int.from_bytes(np.packbits(column,bitorder='little').tobytes(),'little'))
    ans=[]
    Path('data/menu.json').write_text(json.dumps([A,Q],separators=(',',':'))+'\n')
    for t,q in enumerate([13,17,20]):
        assert lower(len(A),t,q)
        data=Path('data/t%d.bin'%t).read_bytes();w=memoryview(data)
        hist=[0]*(q+1);used=set()
        def visit(i,S,depth):
            m=0
            for a in S:
                assert not a&m
                m|=a
            j=struct.unpack_from('<h',w,i*2)[0]
            if j<0:
                assert j==-1 and not m or j<=-2 and m==1<<(-2-j)
                hist[depth]+=bool(m)
                return
            assert depth<q and m
            used.add(j)
            for expected in [masks[j],~masks[j]]:
                U=[(v&expected)|((S[e-1]&~expected) if e else 0) for e,v in enumerate(S)]
                visit(2*i+int(expected>=0),U,depth+1)
        visit(1,[(1<<len(A))-1]+[0]*t,0)
        assert hist[-1]
        ans.append(dict(r=8,t=t,q=q,leaves=hist,columns=len(used),sha=hashlib.sha256(data).hexdigest()))
    return ans
def six_certificates():
    A=list(json.loads(Path('source/small.json').read_bytes())['six']['frames'].values())
    assert len(A)==32 and len(set(map(tuple,A)))==32
    out=[]
    for t,q in enumerate([5,9,12]):
        assert lower(len(A),t,q)
        hist=[0]*(q+1)
        for f in A:
            for k in range(t+1):
                for S in itertools.combinations(range(q),k):
                    n=0
                    def ask(x,y,z):
                        nonlocal n
                        n+=1
                        return cube(f,x,y,z)^int(n-1 in S)
                    assert run6(t,ask)==f and n<=q
                    hist[n]+=1
        out.append(dict(r=6,t=t,q=q,padded=hist))
    return out
if __name__=='__main__':
    a=six_certificates()+eight_certificates()
    Path('data/trees.json').write_text(json.dumps(a,indent=2)+'\n')
    for k in a:print(k['r'],k['t'],k['q'],k.get('padded',k.get('leaves')))
