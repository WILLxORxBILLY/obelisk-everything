"""From mod-32 blindness to the first distinguishing bit, with actual passive rows."""
from wedge import H,here,np,smith
from scipy.sparse import csr_matrix
import json
def verify():
    cert=json.loads((here/'precision.json').read_text())
    h=H.Cone3D(24)
    assert cert['sites']==list(map(list,h.sites))
    X=np.array(cert['columns'],dtype='int64')
    N=len(h.sites)
    ix={u:i for i,u in enumerate(h.sites)}
    L=np.zeros((N,N),dtype='int64')
    Y=np.zeros((24,N),dtype='int64')
    for (u,v),c in h.links.items():
        for x,y in [(u,v),(v,u)]:
            r=c/h.vol[x]
            p=r.numerator*pow(r.denominator,-1,64)%64
            L[ix[x],ix[y]]+=p
            L[ix[x],ix[x]]-=p
    for x,i in ix.items():
        for j in x[1:]:
            Y[j,i]+=int(96*h.vol[x])
    assert not np.any(Y%2)
    Y//=2
    L=csr_matrix(L%64)
    # Lift into the fast summand modulo 64. G^3 on the slow graph is 0.
    for _ in range(3):X=L@X%64
    assert len(smith(X,2))==6
    # Extend the six lifts by one digit, choosing a common solution
    # through the longest prefix possible with the six fixed residues.
    F=np.array([i for i,(_,a,b) in enumerate(h.sites) if a!=b])
    U=L[:,F].toarray()%2
    P=U.copy()
    Z=X.copy()
    piv={}
    for k in range(N):
        old=piv.copy()
        V=Y@Z%64
        assert not np.any(V%32)
        conflict=False
        for v,bits in zip(Y@P%2,V//32):
            b=sum(int(x)<<j for j,x in enumerate(bits))
            v=int.from_bytes(np.packbits(v,bitorder='little').tobytes(),'little')
            while v:
                i=v.bit_length()-1
                if i not in piv:
                    piv[i]=(v,b);break
                w,c=piv[i];v^=w;b^=c
            if not v and b:conflict=True
        if conflict:
            piv=old;break
        Z=L@Z%64;P=L@P%2
    last=k-1
    sol=np.zeros((len(F),6),dtype='int64')
    for i in sorted(piv):
        v,b=piv[i]
        sol[i]=[(b>>j)&1 for j in range(6)]
        v^=1<<i
        while v:
            j=v.bit_length()-1;v^=1<<j
            sol[i]^=sol[j]
    X=(X+32*U@sol)%64
    print('common prefix',last)
    Z=X.copy()
    rows=[];selected=[];ranks=[]
    for k in range(N):
        V=Y@Z%64
        assert not np.any(V%32)
        for i,row in enumerate(V//32):
            if len(smith(np.array(rows+[row]),2))>len(rows):
                rows.append(row);selected.append([k,i])
        ranks.append(len(rows))
        if len(rows)==6:break
        Z=L@Z%64
    assert ranks[-1]==6 and ranks[last]==0 and ranks[last+1]>0
    print('First observable bit, ranks',ranks,'coordinates',selected)
    bits=np.array([list(map(int,format(i,'06b'))) for i in range(64)])
    reads=bits@np.stack(rows).T%2
    assert len(set(map(tuple,reads)))==64
    fields=['u'+str(i) for i in range(6)]
    labels=['b'+str(i) for i in range(6)]
    text=['model LastDigit { case ['+','.join('s'+str(i) for i in range(64))+'] }']
    for k,v in zip(['coarse']+fields+labels,[np.zeros(64,dtype=int)]+list(reads.T)+list(bits.T)):
        text.append('read '+k+' = ['+','.join(map(str,v))+']')
    for k in labels:
        text+=['refute covers([coarse],'+k+')','prove covers(['+','.join(fields)+'],'+k+')']
    for i,k in enumerate(fields):
        text.append('refute covers(['+','.join(fields[:i]+fields[i+1:])+'],'+k+')')
    (here/'reveal.obl').write_text('\n'.join(text)+'\n')
    data=dict(ranks=ranks,orders_bins=selected,rows=np.stack(rows).tolist(),directions=X.tolist())
    (here/'reveal_data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
if __name__=='__main__':verify()
