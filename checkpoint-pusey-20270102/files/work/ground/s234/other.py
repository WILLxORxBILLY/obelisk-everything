src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/long.py').read(); exec(src[:src.index("if __name__=='__main__':")])
G,V=start(3,[(0,1),(1,2)]); N=12; F,perm,m=rules(G,V); on,s,out,k,lone,often=mutual2(G,V)
# amounts kept at a place, and their flow
ex=lambda x:((x[:,None]>>np.arange(N))&1); ch=(ex(out)-on); u,sv,vt=np.linalg.svd(ch[(ch!=0).any(1)].astype(float)); K=vt[(sv>1e-9).sum():]; print('kept',len(K))
B=np.column_stack([np.ones(N),V]); q,_=np.linalg.qr(B.astype(float)); R=K-(K@q)@q.T; r=np.linalg.matrix_rank(R,1e-9); print('beside count and direction',r,'| turn over with v:',np.abs(R[:,:6]+R[:,6:]).max()<1e-9,'| flow',np.abs(R@V).max()<1e-9)
# turn whether in balance or not
P=1<<np.arange(N); T=np.full((4096,m),-1)
for w in range(m):
    t=(on*P[perm[w]]).sum(1); c=(often[:,w]>0)&(t!=s); T[c,w]=t[c]
M=T.max(1); lone=(M>=0)&((T==-1)|(T==M[:,None])).all(1); free=s.copy(); a=np.flatnonzero(lone); b=M[a]; ok=lone[b]&(M[b]==a); free[a[ok]]=b[ok]; print('free act',(free!=s).sum(),'direction kept',(on@V==ex(free)@V).all())
rng=np.random.default_rng(1)
for nm,t in (('in twos',out),('free',free),('none',s)):
    y,k=ripple1(G,V,t.astype(np.int16),(1,0,0),(256,28,28),420,.2,rng); print(nm,np.round(y[::60],2).tolist())
