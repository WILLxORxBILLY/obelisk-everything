"""Independently bound product slack for a fixed table and synthesize a writable one."""
from load import *
def scan(S,P,maxdeg):
    V=Space(P)
    for deg in range(2,maxdeg+1):
        for x in V.accepted[:]:
            for y in P:V.take(x&y)
        # Eliminate modulo S. A dependence there returns an element of S.
        L=Space(S.accepted);J=Space()
        for v in V.accepted:
            u,q=L.reduce(v)
            if u:L.take(v)
            else:J.take(add(S.accepted[j] for j in selected(q) if j<len(S)))
        assert len(V)+len(S)==len(L)+len(J)
        yield J
def muxes(net,ids,m,w):
    assert len(set(ids))==len(ids) and all(0<=x<1<<m for x in ids)
    def gen(I):
        if len(I)==1:return [2+m+w*I[0]+b for b in range(w)]
        a=ids[I[0]]^ids[I[1]]
        j=(a&-a).bit_length()-1
        l,r=[gen([i for i in I if ids[i]>>j&1==b]) for b in (0,1)]
        return [mux(net,2+j,x,y) for x,y in zip(l,r)]
    return gen(list(range(len(ids))))
def price():
    Y,K,ids,R=data((here/'raw.bin').read_bytes())
    for ks,dims in [(K,[12,12,28,54,58]),(list(range(1024)),[11,11,11,11,12,14,53,63,64])]:
        U,P,_=matrix(Y,ks);S=Space(P+U);V=list(scan(S,P,len(dims)+1))
        assert [len(x) for x in V]==dims
        print('keys, dimension, intersection with pin degree 2 onward',len(ks),len(S),dims)
        if ks==K:
            check=list(scan(S,V[0].accepted,3))
            assert [len(j) for j in check]==[12,12]
            print('enlarged square & cube intersections 12 12, product floor',len(S)-len(P)+2)
        else:print('product floor',len(S)-len(P)+4)
    for addr,m,w in [(K,10,47),(list(range(8192)),13,64),([4,2,0,6],3,2),(list(range(4)),2,2)]:
        n=m+len(addr)*w;net=Net(n)
        targets=muxes(net,addr,m,w)
        g=w*(len(addr)-1)
        assert netstats(net)==[g,2*g]
        print('programmable entries/address bits/width/products/XORs',len(addr),m,w,g,g*2)
        if n>12:continue
        I=[x for x in range(1<<n) if (x%(1<<m)) in addr]
        correct=cols([x>>(m+w*addr.index(x%(1<<m))) for x in I],w)
        assert evalnet(n,net,I,targets)==correct
    wires=['zero','one']+[f'r{i}' for i in range(n)]
    header=a.model('E')+[f'read r{i} = '+a.arr(a.bits(v,len(I))) for i,v in enumerate(cols(I,n))]
    for j,(op,x,y) in enumerate(net.nodes):
        header.append(f'read h{j} = {op}({wires[x]},{wires[y]})')
        wires.append(f'h{j}')
    header+=['values = '+a.arr(wires[i] for i in targets),
             'prove covers('+a.arr(wires[2:2+n])+','+wires[targets[0]]+')',
             'refute covers([r0,r1],'+wires[targets[0]]+')']
    obj=a.lang('Writable','\n'.join(header))
    assert obj['values']==[a.bits(v,len(I)) for v in correct]
    print('native writable cases',len(I))
    a.save('evidence/price.json',a.native)
if __name__=='__main__':price()
