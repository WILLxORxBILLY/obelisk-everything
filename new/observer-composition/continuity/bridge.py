"""Admitting actual chart operands as wrong actors. Also test concealed words."""
from line import Gate,json,csv0,os,hashlib,itertools,run,add,Path
pairs=lambda x:itertools.combinations(x,2)
def orbit(g,C):
    S=[c for c in sorted(set(g.stock+list(C))) if not g.B(c,g.m)]
    K=set()
    for x in g.H:
        if x in K or x^g.m in K:continue
        todo=[x];K.add(x)
        while todo:
            z=todo.pop()
            for c in S:
                w=g.T(c,z)
                if w^g.m in K:return []
                if w not in K:K.add(w);todo.append(w)
    assert len(K)==1<<(g.n-2)
    for c in g.stock+list(C):
        assert all(g.T(c,k)^g.m not in K for k in K)
    return sorted(K)
def charts():
    g=Gate(8,1);B=g.B;m=g.m
    good=g.audit()['eligible']
    assert g.M[204]==51 and Gate(6).M[51]==51
    Z=[(39,103,i,j) for i in g.all if i<(j:=i^204^64) and all(B(a,b)for a,b in pairs((39,103,i,j)))]
    assert len(Z)==16
    r=Gate(8,0)
    assert all(r.B(39,c)or not r.B(r.side,c)for a in Z for c in a[1:])
    def opts(a):return [s for s in good if all(B(m,c)or not B(s,c)for c in a)]
    rows=[dict(chart=a,opts=opts(a),positive=g.q(a[2])*g.q(a[3]))for a in Z]
    assert all(g.q(a[2])==g.q(a[3]) for a in Z)
    assert [sum(1 for a in Z if s in opts(a))for s in good]==[8]*4
    assert sum(bool(opts(a)) for a in Z)==12
    # Minimal menu. Test even nonlinear shared decoders. A code for a collection
    # must work for the union of allowed one-step substitutions.
    def code(indices):return orbit(g,sum((Z[i] for i in indices),()))
    groups=[[i for i,a in enumerate(Z) if (opts(a)or[0])[0]==s]for s in [148,187,0]]
    assert sorted(sum(groups,[]))==list(range(16)) and all(code(a)for a in groups)
    edges=[[i,j]for i,j in pairs(range(16))if not code([i,j])]
    assert len(edges)==16
    compatible=0
    for mask in range(1<<15):
        if any(((mask>>i)^(mask>>j))&1==0 for i,j in edges):continue
        compatible+=1
        assert not all(code([i for i in range(16)if (mask>>i)&1==v])for v in [0,1])
    pos=[i for i,r in enumerate(rows)if r['positive']]
    assert len(pos)==6 and set(pos)<=set(groups[0]+groups[1]) and not code(pos)
    print('Volume charts. Menu 3, positive menu 2, pair-compatible bipartitions',compatible,'all fail')
    return dict(good=good,rows=rows,edges=edges,compatible=compatible,groups=groups,K=code(groups[2]))
def native(g,f,p,w,label):
    # Compare the entire linear action by running on the supplied basis.
    B=g.B;M=g.m
    a=['axis'+str(i) for i in range(g.n)]
    names=dict(zip(f,a))
    body=['model Act {',' port '+csv0(a),' compare = '+csv0(csv0(B(x,y)for x in f)for y in f),'}']
    t=names[p[0]]
    for c in p[1:]:t='produce('+t+','+names[c]+')'
    body+=['replica = '+t,'case basis = '+csv0(a)]
    expected={}
    for i,z in enumerate(a):
        y=z
        for x in w:y='turn('+names[x]+','+y+')'
        h='test'+str(i)
        body+=['out'+str(i)+' = '+y,'check'+str(i)+' = other(out'+str(i)+',turn(replica,'+z+'))',
               'read '+h+' = compare(check'+str(i)+',basis)']
        expected[h]=[0]*g.n
    body+=['read tally = compare(replica,basis)','read zero = '+csv0([0]*g.n),'prove force(zero,0,test0,0)']
    expected['tally']=[B(M,x)for x in f]
    code=('\n'.join(body)+'\n').encode()
    run(os.environ['B'],code,expected)
    d=Path('word'+label+'.obl')
    if '--record' in __import__('sys').argv:d.write_bytes(code)
    assert d.read_bytes()==code
    return hashlib.sha256(code).hexdigest()
def attack():
    D={}
    for n,u in itertools.product([6,8],[0,1]):
        g=Gate(n,u);m=g.m;B=g.B
        # Blueprint 21 and Origin 62.
        p=1 if n==6 else 3
        chart=[p,p^32,p^7,p^7^(1<<(n-2))]
        assert all(B(a,b) for a,b in pairs(chart))
        assert all(B(m,x)or not B(g.side,x)for x in chart)
        assert orbit(g,chart)
        synth=[(a,b)for a,b in pairs(chart)if a^b==m]
        assert len(synth)==1 and not orbit(g,[m])
        for k,f in zip('EU',[g.E,g.U]):
            label=str(n)+k+str(g.v)
            p=next(p for i in range(1,5)for p in itertools.permutations(f,i)if add(p)==m and all(B(add(p[:j]),p[j])for j in range(1,i)))
            w=p[::-1]+p[1:]
            for word in (w,(*synth[0],synth[0][0])):
                for x in g.all:
                    y=x
                    for a in word:y=g.T(a,y)
                    assert y==g.T(m,x)
            D[label]=dict(chart=chart,pair=synth[0],p=p,w=w,sha=native(g,f,p,w,label))
    print('Exact basis-word substitutions',len(D),'including reversed judgments and chart closure')
    return D
if __name__=='__main__':
    Path('bridge.json').write_text(json.dumps(dict(charts=charts(),word=attack()),separators=(',',':'))+'\n')
