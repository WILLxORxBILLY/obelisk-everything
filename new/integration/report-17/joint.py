"""Compile a pair of receipt-conditioned trees on a common reversible bank."""
from interfaces import *
from collections import defaultdict
trees=json.load(open('certificates/cohort.json'))
def simulate(n,i,u,s,early):
    full=(1<<n)-1
    def tau(p):return p^(full*u*parity(p))
    hits=0;seq='';prog=[]
    def call(p,q):
        nonlocal hits,seq
        hits|=tau(p)&s
        prog.append([p,q])
        b=parity(s&tau(p)&tau(q))
        if n==4:assert b==physical(u,s,p,q)
        seq+=str(b)
        return b
    extra=[call(1+(1<<j),1+(1<<j)) for j in range(4,n)]
    if any(extra):
        for j in range(4):call(1<<j,1<<j)
        k=extra.index(1)+4
        assert call(1+(1<<k),2)==u
    else:
        t=trees[i]
        if early:
            # In the common subtree use (XOR of first two, first, last)
            while len(seq)<n-2:t=t[1+call(*t[0])]
            if seq=='0'*(n-3)+str(i):
                h=call(15,5)
                assert h==i
                b=call(15,1)
                t=t[1+b][1+(b^h)]
        while isinstance(t,list):t=t[1+call(*t[0])]
        assert t==u*14+(s&15)-1
    assert hits==s and len(seq)==n+1
    return seq,prog

def compile_pair(n,early=False):
    words=[];cuts=[{} for j in range(n+2)]
    requests={};edges=[{},{}]
    for i,u,s in product(range(2),range(2),range(1,2**n-1)):
        seq,prog=simulate(n,i,u,s,early);path=[]
        for j,cut in enumerate(cuts):
            merged=j>=n-2 and seq[:n-2]=='0'*(n-3)+str(i)
            key=(-1,seq[n-2:j]) if merged else (i,seq[:j])
            v=cut.setdefault(key,len(cut))
            path.append(v)
            if j<=n:assert requests.setdefault((j,v),prog[j])==prog[j]
            if j:
                b=int(seq[j-1])
                assert edges[b].setdefault((j-1,path[j-1]),(j,v))==(j,v)
        words.append(dict(tag=i,frame=u,mask=s,seq=seq,prog=prog,path=path))
    widths=list(map(len,cuts))
    if early:
        for j in range(n+2):
            left,right=[{w['path'][j] for w in words if w['tag']==k}for k in (0,1)]
            assert len(left & right)==int(j==n-2)
    assert widths==[2**(j+1) for j in range(n-2)]+[2**(n-1)-1,2**n-2,2**(n+1)-4,2**(n+2)-8]
    assert len(set(w['path'][-1] for w in words))==len(words)==widths[-1]
    small=[[w for w in words if w['tag']==i and w['seq'][:n-2]=='0'*(n-3)+str(i)]for i in range(2)]
    assert list(map(len,small))==[4,4]
    assert len(set(w['seq'][-3:]for group in small for w in group))==8
    # Conditional frequencies at every live point on the critical cut.
    counts=defaultdict(lambda:[0,0])
    for w in words:counts[w['path'][n-2]][w['tag']]+=1
    assert [r for r in counts.values() if all(r)]==[[4,4]]
    assert F(sum(max(r) for r in counts.values()),len(words))==1-F(2,2**(n+1)-4)
    assert sum(F(4*x*y,(x+y)**2) for x,y in counts.values())==1
    off=[1+sum(widths[:j]) for j in range(n+2)]
    charges=[0]+[j+1 for j,d in enumerate(widths) for _ in range(d)]
    gates=[]
    for pairs in [*edges,{},{},{}]:
        h={off[j]+u:off[k]+v for (j,u),(k,v) in pairs.items()}
        if len(gates) in (2,3):h[0]=len(gates)-1
        assert len(h)==len(set(h.values()))
        for x in set(h)-set(h.values()):
            y=h[x]
            while y in h:y=h[y]
            h[y]=x
        g=[h.get(i,i) for i in range(len(charges))]
        assert sorted(g)==list(range(len(g)))
        assert all(charges[v]<=charges[k]+1 for k,v in enumerate(g))
        gates.append(g)
    live=[{0}]+[set(range(start,start+d)) for start,d in zip(off,widths)]
    for w in words:
        v=gates[2+w['tag']][0]
        assert v==w['path'][0]+1
        for j,b in enumerate(w['seq']):
            v=gates[int(b)][v]
            assert v==off[j+1]+w['path'][j+1]
    bad=set()
    for j,p in enumerate(live[:-1]):
        bad=p|{g[x] for x in bad for g in gates}
        assert not bad&live[j+1]
    assert len(bad)+widths[-1]==len(charges)==2*(2**(n+2)-8)
    print('Even face',n,'pair widths',[1]+widths,'sum',len(charges),'all hits, common requests, outcomes and arbitrary lost suffixes')
    return dict(words=words,widths=widths,gates=gates)

if __name__=='__main__':
    doc=compile_pair(4)
    doc['early']=compile_pair(4,True)
    for n in [6,8,10]:
        for early in [False,True]:compile_pair(n,early)
    doc['prices']=[[a,1+56*a-a//2,1+56*a] for a in [1,2,63,64,945,946]]
    name=Path('certificates/joint.json')
    s=json.dumps(doc,separators=(',',':'),sort_keys=True)+'\n'
    if '--write' in sys.argv:name.write_text(s)
    assert name.read_text()==s
    print(doc['prices'])
