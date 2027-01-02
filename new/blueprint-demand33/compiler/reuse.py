"""No free reset. A new adversarial substitution at each exposed handoff."""
from packet import *
import csv
def width(N,linear):
    k=(N-1).bit_length()
    m=k
    while (1<<m)<(m+1)*((1<<k) if linear else N):m+=1
    return m
def schedule(T):
    L=A=1848;rows=[]
    for t in range(1,T+1):
        lo=width(L,False);hi=width(A,True)
        assert hi>=lo
        L*=lo+1;A*=hi+1
        rows.append([t,lo,hi,hi-lo,(L-1).bit_length(),(A-1).bit_length()])
    return rows
def transfer():
    # Order old received words as their literal 15-bit strings.
    # Evolve by the first compiled lift, then protect all 15 bits with five more parities.
    # The new receipt is a 0..20 digit. The full old received word is recovered on undo.
    labels,T=raw()
    h=[j for j in range(1,32) if j.bit_count()>1][:15]+[1,2,4,8,16]
    def parity5(x):return reduce(xor,(h[j] for j in selected(x)),0)
    def protect(x):return x|(parity5(x)<<15)
    def edge(r):
        z=unerr(r)
        return r^encode(z^T[z][0])
    def shift(x,e):return x^((1<<e)>>1)
    S=bytearray(1<<20)
    xs=[];expected=[]
    for r in range(32768):
        z=unerr(r)
        if z&255 not in labels:continue
        mid=edge(r);u=protect(mid)
        assert edge(mid)==r and not parity5(u)
        for i in range(21):
            v=shift(u,i)
            assert not S[v];S[v]=1
            y=parity5(v)
            j=h.index(y)+1 if y else 0
            old=shift(v,j)&32767
            assert old==mid and j==i and edge(old)==r
            assert shift(protect(old),j)==v
            if r%241==0:xs.append(v);expected.append(old|(i<<15))
    assert sum(S)==620928
    print('two rounds, exact all exposed, distinct histories and inverse recoveries',sum(S),'of',len(S))
    g=Net(20);u=list(range(2,22))
    s=[lin(g,[x for j,x in enumerate(u) if h[j]>>k&1]) for k in range(5)]
    single=basis_keys(g,range(32),s)
    out=[g.gate('other',u[j],single[a]) for j,a in enumerate(h[:15])]
    out+=[lin(g,[single[x] for j,x in enumerate(h,1) if j>>k&1]) for k in range(5)]
    native('Second',20,g,out,xs,expected)
    print('native second exposure, received words',len(xs))
    a.lang('Cancel','\n'.join(a.model('E')+['read clean = [0,0]','read first = [0,1]',
        'read second = other(first,first)','prove covers(clean,second)',
        'refute covers(second,first)','prove force(second,0,first,"free")']))
    a.save('evidence/reuse.json',a.native)
def main():
    rows=schedule(4096)
    assert rows[:3]==[[1,15,15,0,15,15],[2,20,20,0,20,20],[3,24,25,1,24,24]]
    with open(a.out/'generated/scale.csv','w') as f:
        w=csv.writer(f,lineterminator='\n');w.writerow(['tick','lower','sufficient','gap','lo_after','hi_after']);w.writerows(rows)
    for n in [1,2,3,10,100,1000,4096]:print('tick, integer floor, constructed, gap, post bits',*rows[n-1])
    transfer()
if __name__=='__main__':main()
