"""Capacity precision controls. K is half of the permitted strict scale."""
from pathlib import Path
from functools import reduce
import json,sys
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'pure'))
from boundary import Bank,serialize,bits,sizes

def family(k,t,keep=False):
    v=3
    n=k*k
    h=((n-k-2)//2)*2
    d=n-h
    lo=h-k
    K=1<<(k-1)
    R=1<<(k-1-v)
    G=Bank(n)
    a=G.gate
    # First bit decides the bank. The three variable bits support t accepting inputs.
    F=G.n
    for j in range(8):
        eq=reduce(a,[lo+1+i if b=='1' else a(lo+1+i) for i,b in enumerate(bits(j,3))])
        F=G.either(F,a(eq,n+int(j<t)))
    enabled=G.either(a(a(lo),a(lo+1)),a(lo,F))
    payload=reduce(a,[enabled]+[a(i) for i in (*range(lo),*range(h,n))])
    def error(raw):
        x,y=raw>>d,raw%2**d
        return int(not y and x<2**k and (x<K//2 or K<=x<K+t*R))
    C=serialize(G,payload,[(i<<d)+e for i in range(1<<k) for e in [0,1]]
                +[1<<(k+d),(1<<n)-1] if keep else [],error)
    assert C['A']==8*4+3+n-k and C['T']==12+24+5+n-k
    E=[x for x in range(1<<k) if error(x<<d)]
    assert len(E)==K//2+t*R and len(E)<2*K
    # The actual free-affine bank for the printed expression uses elementary
    # products as an upper bound, including constant-foldable terms.
    z={key:C[key] for key in ['A','T','H','V','c','L']}
    if keep:z.update(raw=C['raw'],cnf=C['cnf'],models=C['models'],errors=E)
    z.update(k=k,t=t,n=n,h=h,d=d,K=K,R=R,total=len(E))
    return z

def main():
    rows=[family(8,t,t in [4,5]) for t in range(9)]
    levels=[]
    for k in [6,8,10,12,16,20,24,32,48]:
        n=k*k
        s=sizes(n,35+n-k,41+n-k)
        levels.append(dict(k=k,paid=s['A'],K=1<<(k-1),R=1<<(k-4),**s))
        if k<=12:assert s['H']==family(k,4)['H']
    for row in rows:
        assert (row['total']>136+2)==(row['t']>4)
        print('t A T H V c L errors lower outside 136',*[row[k] for k in ['t','A','T','H','V','c','L','total']],max(row['total']-136,0))
    # Exhaustively compare threshold and extraction on all 3-variable truth tables.
    for mask in range(256):
        count=sum(int(i<64 or (i>=128 and mask>>((i-128)//16)&1)) for i in range(256))
        assert (count>138)==(mask.bit_count()>4)
        for slack in range(16):assert (count+slack-64)//16==mask.bit_count()
    data=json.dumps(dict(rows=rows,levels=levels),separators=(',',':'))+'\n'
    path=here/'tight.json'
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data
    print('PASS 256 tables, 4096 count recoveries, two source and model fixtures',len(data),'bytes')
if __name__=='__main__':main()
