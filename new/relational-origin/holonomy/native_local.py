"""Native first shell at all work roots and final endpoint fibre tests.
The intermediate integer color IDs are synthesized externally by localrounds.py."""
from localrounds import *
def check(t):
    p=Program(t);A=rot(p.A,K);G=A[1:]+[A[0],p.x,p.y];z=p.z
    rows=[];work=[];L=json.load(open('local.json'));GATES={tuple(w)for w in L['gate']}
    for n in range(109):
        if n==9:first=G[:]
        H=gram([u[2]for u in G])
        v=labels(None,t,n==0);hist=[v]
        for book in L['books']:
            v=[book[json.dumps(gather(H,v,j,'pq'),separators=(',',':'))]for j in P];hist.append(v)
        act,=[(i,j)for i in P for j in bits(H[i]) if (v[i],v[j])in GATES]
        for i in P:
            for j in bits(H[i]):rows.append((hist[3][i],hist[3][j],v[i],v[j],int(act==(i,j))))
        if H==tuple(json.load(open('obstruction.json'))['examples']['0011']['H']):diamond=G[:]
        if n>=9:
            for i in P:
                s=gather(H,hist[0],i,'pq')
                work.append(([u[0]for u in G],i,int(bool(s[1])),int(bool(s[2]))))
        a,b=act;G[b]=p.call(G[a],G[b])
    for j in P:z.append(f'read h{j} = '+vec(p.cmp(u[i],u[j])for u,i,_,_ in work))
    def fold(names):return reduce(lambda a,b:'other('+a+','+b+')',names)
    z.append('read degree = '+fold([f'h{j}'for j in P]))
    cols=[]
    for j,k in combinations(P,2):
        n=f'pair{j}x{k}';z.append('read '+n+' = '+vec(p.cmp(u[j],u[k])for u,*_ in work))
        cols.append(f'change(change(h{j},h{k}),{n})')
    z.append('read polar = other(degree,'+fold(cols)+')')
    z+=['read degcheck = '+vec(v[2]for v in work),'read qcheck = '+vec(v[3]for v in work)]
    for j in (0,1):
        z+=[f'prove force(degree,{j},degcheck,{j})',f'prove force(polar,{j},qcheck,{j})']
    z.append('read guarded = change(degree,polar)')
    z.append('read bothbits = change(degcheck,qcheck)')
    for j in (0,1):z.append(f'prove force(guarded,{j},bothbits,{j})')
    # In the real cut all 128 masked charge responses coincide on each pair.
    Dm=json.load(open('obstruction.json'))['examples']['0011']
    zero=p.xor(p.one,p.one)
    def polar(i,mask):
        v=[a[0]for a in diamond]
        selected=[j for j in P if hit(mask,Dm['V'][j])]
        h={j:p.cmp(v[i],v[j])for j in selected}
        e=zero
        for j in selected:e=p.xor(e,h[j])
        for j,k in combinations(selected,2):
            e=p.xor(e,p.op('change',p.op('change',h[j],h[k]),p.cmp(v[j],v[k])))
        return e
    for arm,pair in enumerate(((3,4),(6,5))):
        z.append(f'read side{arm} = '+vec(polar(i,r)for i in pair for r in range(128)))
    for j in (0,1):z.append(f'prove force(side0,{j},side1,{j})')
    z.append('read tagged = [1,0]')
    z.append('read par3 = '+vec(p.xor(p.cmp(diamond[i][0],diamond[4][0]),p.cmp(diamond[i][0],diamond[5][0])) for i in (3,6)))
    z.append('prove covers([par3],tagged)')
    # Only edges whose 3-color tuple also occurs among granted edges must be
    # tested for false positives here. The external proof checks all pairs.
    demanded={q[:2]for q in rows if q[-1]}
    kept=[q for q in rows if q[:2]in demanded]
    z.append('read answer = '+vec(q[-1]for q in kept))
    for k in (0,2):
        cols=[]
        for i in (k,k+1):
            for j in range(10 if k==0 else 11):
                a=f'c{i}b{j}';cols.append(a)
                z.append('read '+a+' = '+vec(hit(v[i],j)for v in kept))
        z.append(('refute'if k==0 else'prove')+' covers('+vec(cols)+',answer)')
    for j in P:p.same(G[j],first[j])
    out=p.finish('Local')
    assert out['side0']==out['side1'] and out['par3']==[1,0]
    assert out['polar']==out['qcheck']and out['degree']==out['degcheck']
    print(t,len(work),'native polar checks,',len(kept),'residual calls from',len(rows),'offers')
if __name__=='__main__':
    for t in D:check(t)
