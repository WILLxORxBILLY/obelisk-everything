"""Independent checker of the fixed, six-dimensional fixture grammar and comparison table."""
import json
def validate(program,requests,tags,route):
    head,*body=program.splitlines()
    m=len(route)
    assert m==6+len(tags) and all(-1<=j<m for j in route)
    names=['e','f']+[c+str(j) for word,n in [('pq',6),('ab',m)] for j in range(n) for c in word]
    prefix='model Channel { port ['+','.join(names)+'] compare = '
    assert head.startswith(prefix) and head.endswith(' }')
    M=json.loads(head[len(prefix):-2])
    assert len(M)==len(names) and all(len(row)==len(names) for row in M)
    assert all(type(v) is int and v in (0,1) for row in M for v in row)
    # Check that the whole table comes from the two declared banks and ONE set of columns.
    J=[36,20,11,4,2,1]
    parity=lambda x,y:(x&y).bit_count()&1
    def apply(w):return sum(parity(j,w)<<k for k,j in enumerate(J))
    dual=[next(u for u in range(64) if apply(u)==1<<i) for i in range(6)]
    W=[sum(M[2*i+2][2*j+14]<<i for i in range(6)) for j in range(m)]
    ports=[(0,0,1,0),(0,0,0,1)]+[p for x in dual for p in [(x,0,0,0),(0,x,0,0)]]
    ports+=[p for x in W for p in [(x,0,1,0),(0,x,0,1)]]
    for i,(x,y,a,b) in enumerate(ports):
        for j,(z,w,c,d) in enumerate(ports):
            assert M[i][j]==parity(apply(x),z)^parity(apply(y),w)^(a*d)^(b*c)
    # Independently recover masks and the exact two uses of the arrived profile.
    pos=0
    def take(op,a,b):
        nonlocal pos
        expr='compare(['+a+'],['+b+'])' if op=='compare' else op+'('+a+','+b+')'
        key='s'+str(pos+1)
        assert body[pos]==key+' = '+expr
        pos+=1
        return key
    def fold(xs):
        a=xs[0]
        for b in xs[1:]:a=take('other',a,b)
        return a
    def mask(letter,n):
        if n==0:return take('other','e','e')
        return fold([letter+str(i) for i in range(6) if n>>i&1])
    ans=[]
    for x,y,z in requests:
        a,b,c=mask('p',x),mask('q',y),mask('q',z)
        lives=[];hits=[];values=[]
        for i,j in enumerate(route):
            v=take('turn','a'+str(i),a)
            if j>=0:v=take('turn','b'+str(j),v)
            lives.append(v);hits.append(take('compare','e',v))
            values.append(take('other',take('turn',v,b),b))
        r=fold(lives)
        for i in range(6):ans.append(take('compare','q'+str(i),r))
        for t in tags:
            subset=[hits[i] for i,j in enumerate(route) if j>=0 and t>>j&1]
            ans.append(fold(subset) if subset else take('compare','e','e'))
        ans.append(take('compare',c,fold(values)))
    assert body[pos:]==['read observed = ['+','.join(ans)+']']
    return head
