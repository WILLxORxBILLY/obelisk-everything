from walk import *
def emit(name,records,props):
    cols=list(records[0]);v=[f'model {name} {{ case {len(records)} }}']
    for k in cols:
        raw=[r[k] for r in records];index={x:i for i,x in enumerate(sorted(set(raw)))}
        v.append(f'read {k} = {[index[x] for x in raw]}')
    Path('native',name+'.obl').write_text('\n'.join(v+props)+'\n')
def move(x,a,n=6):
    i,j=x
    u,v=[(i+1,j),(i-1,j),(i,j+1),(i,j-1)][a]
    return (i,j) if not 0<=u<n or not 0<=v<n else (min(u,v),max(u,v))
def controls():
    rec=[];V=dis(6)
    for a in range(4):
        for x in V:
            y=move(x,a)
            pre=[z for z in V if move(z,a)==y]
            assert len(pre)<=2
            u=x
            for b in [2]*5+[0]*5:u=move(u,b)
            assert u==(5,5)
            rec.append(dict(source=x,act=a,dest=y,slot=pre.index(x),stop=u))
    emit('Arrival',rec,['prove covers([source,act],dest)','refute covers([dest,act],source)',
        'prove covers([dest,act,slot],source)','refute covers([dest,slot],source)',
        'refute covers([act,slot],source)','refute covers([stop,act],source)'])
    M,G=audit(6,6);rows=[]
    # A small common scale and an interior baseline turn these into honest preparations.
    for v in [S.zeros(10,1)]+[s*S.eye(10)[:,i] for i in range(10) for s in [1,-1]]+[
             S.Matrix([0,0,0,-4,0,1,0,0,0,0])]:
        p,q,r=(M[t]*v for t in (4,5,6))
        rows.append(dict(original=tuple(v),history=tuple(G*v),last=tuple(p),rim=p[0]-p[4],
            center=p[2],nextgap=r[0]-r[4],fresh=q[0],future=r[0]))
    emit('Query',rows,['prove covers(history,original)','refute covers(last,original)',
        'prove covers(last,nextgap)','prove covers(rim,nextgap)','refute covers(center,nextgap)',
        'refute covers(last,fresh)','refute covers(last,future)','prove covers(history,future)'])
    for T in range(1,5):
        for w in product(range(4),repeat=T):
            for x in V:
                y=x;tags=[]
                for a in w:
                    z=move(y,a);tags.append([v for v in V if move(v,a)==z].index(y));y=z
                for a,t in zip(w[::-1],tags[::-1]):y=[v for v in V if move(v,a)==y][t]
                assert y==x
    print('7140 executed and reversed paths, common 10-command collapse to one point')
if __name__=='__main__':controls()
