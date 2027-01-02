exec(open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s262/hand.py').read().split("if __name__=='__main__':")[0])
WX=np.array([w[0] for w in W]); WY=np.array([w[1] for w in W]); SG=np.array([[sg(i,j) for i in range(6)] for j in range(3)]); TT=np.array(T)
def run(x,y,i,seq,B,far=6,F=(0,0,0)):
    """which of these states are no wider than far after each of B beats, the rows in the orders seq by turns"""
    keep=np.arange(len(x))
    for t in range(B):
        for j in seq[t%len(seq)]:
            for par in (F[j],1-F[j]):
                e=((y if j==2 else x)-par)%2!=0; k=(x-e*W[j][0])*1000+(y-e*W[j][1]); s=((k[:,:,None]==k[:,None,:])*SG[j][i][:,None,:]).sum(2); i=np.where(s==0,TT[j][i],i)
        x=x+WX[i]; y=y+WY[i]; dx=x[:,:,None]-x[:,None,:]; dy=y[:,:,None]-y[:,None,:]; ok=(dx*dx-dx*dy+dy*dy).max((1,2))<=far*far; x,y,i,keep=x[ok],y[ok],i[ok],keep[ok]
    return keep
def part(a):
    n,first,seqs=a; q=np.array(list(itertools.combinations(range(first+1,42),n-1)),np.int64)
    if not len(q): return [[] for _ in seqs]
    q=np.column_stack([np.full(len(q),first),q]); C=np.array(cells); i=C[q,2]; z=(WX[i].sum(1)==0)&(WY[i].sum(1)==0); q=q[z]; R=[]
    for s in seqs:
        r=[]
        for a in range(0,len(q),20000):
            b=q[a:a+20000]; r+=[tuple(z) for z in b[run(C[b,0],C[b,1],C[b,2],s,36)]]
        R.append(r)
    return R
if __name__=='__main__':
    t0=time.time(); P=ORD
    seqs=[[P[0]],[(0,1,2),(1,2,0),(2,0,1)],[(0,1,2),(2,0,1),(1,2,0)],[(0,1,2),(2,1,0)],P,[(0,1,2),(1,2,0),(2,0,1),(2,1,0),(1,0,2),(0,2,1)]]; nm=['one order','three orders by turns','the other three by turns','there and back','all six by turns','all six, the other way']
    with Pool() as pool:
        for n in (3,4,5,6):
            R=pool.map(part,[(n,f,seqs) for f in range(42)],1)
            for k,s in enumerate(seqs):
                st=[z for r in R for z in r[k]]; print(n,'things, ways add up to nothing,',nm[k],': stay within 6 links for 36 beats:',len(st),'; whatever the order:',sum(every({cells[c] for c in z}) is not None for z in st) if k==0 else '-', st[:1] and [cells[c] for c in st[0]],'%.0fs'%(time.time()-t0),flush=True)
