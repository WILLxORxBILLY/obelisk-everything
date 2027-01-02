"""Route all signed states one by one, following only available slot outcomes."""
from world import *
def record(policy,i):
    frame=[(x,0) for x in start]
    word='';path=[];taken=[];trace=[];u=policy
    while u:
        a=u[0]
        if a<0:
            assert len(u)==2 and 0<=-1-a<8
            word+=str(-1-a);frame=step(frame,-1-a);u=u[1]
        else:
            assert len(u)==3
            j=[v for v,s in frame].index(a)
            v,s=frame[j]
            y=2-A[v][i] if s else A[v][i]
            trace.append((word,j,v,s))
            path.append(y)
            if y!=1:taken.append(v)
            u=u[1+(y!=1)]
    assert len(taken)==4 and span(taken)=={0}|{v for v in axes if A[v][i]!=1}
    return bytes(path),word,trace
def audit(policy):
    R=[record(policy,i) for i in range(len(next(iter(A.values()))))]
    paths,words,traces=zip(*R)
    assert len(set(paths))==len(paths)
    assert max(map(len,words))==6 and max(map(len,paths))==19 and sum(map(len,paths))==49680
    print('classes',len(set(paths)),'truncated',len({p[:18] for p in paths}))
    for name,m in [('turns',words),('readings',paths)]:
        print(name,'total',sum(map(len,m)),sorted(Counter(map(len,m)).items()))
    print('terminal words',len(set(words)),'grades',len({v for tr in traces for w,j,v,s in tr}))
    return R
if __name__=='__main__':audit(json.loads(Path(sys.argv[2]).read_text()))
