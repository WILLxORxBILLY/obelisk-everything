"""Observer 47. Exhaustive comparison, independent action on basis, assembly and witnesses."""
from routing import *
from experiment import keep
from wire import wire
from pathlib import Path
import sys
X=H*Z*H.T
J=X*Z
Y=C*J
axes=(Y,X-Z,X+Z)
ws=[program['u'],'XBYBYDYXCYBXCXBYX','BYAYDYCYABXAXYXAY']
def prove():
    assert U.T*U==I and U*C==C*U==I+H and U**2==-H
    assert Y==H*Z+Z*H.T and Y==Y.T and Y**2==2*I
    assert H*(I-H)==I+H
    assert (U[:,0].T*U.T[:,0])[0]**2 in [0,sp.Rational(1,4)]
    conj=sp.Matrix.diag(1,1,-1,-1)
    assert conj*C*conj==-C
    def norm(v,w):return (v.dot(w))**2+(v.dot(C*w))**2/2
    assert norm(U[:,0],conj*U[:,0])==sp.Rational(1,2)
    assert Y*conj==-conj*Y
    d,codes,ans=targets();q=quot(d);points=set(q.values()); allcut=set(d)
    assert len(d)==48 and len({tuple(m)for w,m in d.values()})==48
    cell=set(product([-1,1],repeat=4))|{tuple(2*s*i for i in I[:,j])for j,s in product(range(4),[-1,1])}
    assert points==cell and len(q)==24
    assert len(set(ans['ray'][:48]))==12
    transitions={'h':(1,1,1,2,(0,1,2)),'z':(1,0,0,2,(2,1,0)),'u':(1,2,2,0,(0,2,1))}
    for s,(w,g)in d.items():
        for name,(a,b,k,l,f)in transitions.items():
            x,y,t=cut(s);out=move(s,program[name])
            assert cut(out)==((a*x+b*y)%3,(k*x+l*y)%3,f[t])
            assert d[out][1]==mat[name]*g
        for name,L in mat.items():assert L.T*L==I and L*C==C*L
    # Verify the entire clean transducer at zero too.
    for s in codes[48:]:
        for w in program.values():assert move(s,w)==s
    print('48 complete cuts, 24-cell, 12 rays. 144 products and six zero fibres checked.')
    idx=list(q)
    rows=[];orbit={c:sp.Matrix(v)/2 for c,v in q.items()}
    jdx={v:k for k,v in q.items()}
    g0=-U*H*Z
    def balanced(M):
        for i,c in enumerate(idx):
            v=orbit[c];a=jdx[tuple(2*M*v)];b=jdx[tuple(2*M*M*v)]
            assert v+orbit[a]+orbit[b]==sp.zeros(4,1)
            row=[0]*24
            for k in [c,a,b]:row[idx.index(k)]+=1
            rows.append(row)
    for i,(x,y,t)in enumerate(idx):
        row=[0]*24;row[i]=1;row[idx.index((-x%3,-y%3,t))]=1;rows.append(row)
    conjugates={tuple(G*g0*G.T)for w,G in d.values()}
    for m in conjugates:balanced(sp.Matrix(4,4,m))
    r=sp.Matrix(rows);assert len(conjugates)==8 and r.rank()==20
    vmat=sp.Matrix([list(q[k])for k in idx])
    assert r*vmat==sp.zeros(len(rows),4) and vmat.T*vmat==24*I
    print('Odd and neutral triple system rank',r.rank(),'nullity 4. Canonical contrasts restricted to old axes give 2I.')
    kron=sp.kronecker_product
    for group,rank in [([H,Z],2),([H,Z,U],2)]:
        constraints=sp.Matrix.vstack(*(kron(m,I)-kron(I,m.T)for m in group))
        assert 16-constraints.rank()==rank
    assert set(ans['overlap'][:48])==set(range(5))
    rotations={g:[[int((M.T*A*M*B).trace()/8) for B in axes]for A in axes]for g,M in mat.items()}
    for a,M in mat.items():
        for i,V in enumerate(axes):assert M.T*V*M==sum((z*B for z,B in zip(rotations[a][i],axes)),sp.zeros(4))
    vertices={}
    for k,v in orbit.items():
        a=tuple(int((v.T*G*v)[0])for G in axes)
        assert sorted(map(abs,a))==[0,1,1]
        vertices[k]=a
    assert len(set(vertices.values()))==12
    paths=['','u','zu']
    # The three response axes are obtained by reading after these paths.
    for s in d:
        a=vertices[cut(s)]
        assert tuple(ans['Y'][codes.index(move(s,''.join(program[f]for f in w)))]for w in paths)==(a[0],-a[1],a[2])
    assert all(norm(x,y)==sp.Rational(1,2)+sp.Rational(sum(i*j for i,j in zip(vertices[k],vertices[l])),4)for k,x in orbit.items()for l,y in orbit.items())
    print('Y orbit complete, signed permutations',rotations,'576 exact overlaps.')
    real=[]
    for ts in product(range(3),repeat=4):
        L=sp.Matrix.hstack(*[orbit[x,y,t]for (x,y),t in zip([(1,0),(0,1),(1,1),(1,2)],ts)])
        if L.T*L!=I:continue
        if all(jdx[tuple(2*L*v)][:2]==k[:2] for k,v in orbit.items()):
            assert len(set(ts))==1
            real.append(L)
    assert len(real)==3 and sum(1 for g in real if g*C==C*g)==1
    alts=[]
    for word in ws:
        L=sp.Matrix.hstack(*[orbit[cut(move(bytes([pair(x,y)]),word))] for x,y in [(1,0),(0,1),(1,1),(1,2)]])
        assert L*U.T in real and all(orbit[cut(move(s,word))]==L*orbit[cut(s)] for s in d)
        assert L**2==-H and (L*H*Z)**3==-I
        alts.append(L)
    assert len({tuple(m)for m in alts})==3
    assert [m[0,0] for m in alts]==[sp.Rational(1,2),0,sp.Rational(-1,2)]
    print('81 orthogonal-frame candidates checked. Real ambiguity 3. C-preserving 1.')
    return d,codes,ans,vertices,rotations
def verify():
 d,codes,ans,V,rot=prove()
 data={'points':[],'paths':{},'rotate':rot,'program':program,'alternatives':ws}
 for s in codes:
    i=codes.index(s)
    v=list(map(int,d[s][1][:,0]*2)) if s in d else None
    data['points'].append(dict(code=s[0],point=cut(s),v=v,r=V.get(cut(s)),next=[codes.index(move(s,program[k])) for k in mat],
      step=[codes.index(move(s,k)) for k in ops],counts={n:grade(s,b)for n,b in banks.items()},grades={n:decode(s,b)for n,b in banks.items()},
      Y=ans['Y'][i],overlap=ans['overlap'][i],path=d[s][0]if s in d else ''))
 for n,b in banks.items():
    c=columns(codes,b)
    panel=[codes.index(move(codes[0],w))for w in ws]
    assert [c['24'][i]for i in panel]==([0,1,1]if n=='E' else [1,0,0])
    O={s:canon(decode(s,b))for s in codes}
    front={codes[0]:(0,'')};v=codes[0]
    for a in program['u']:
        v=move(v,a);nxt={}
        for s,(cost,w) in front.items():
            for f in ops:
                k=move(s,f)
                if O[k]==O[v]:nxt[k]=min(nxt.get(k,(100,'')),(cost+(a!=f),w+f))
        front=nxt
    fakes=[min((r,w)for s,(r,w) in front.items()if ans['Y'][codes.index(s)]==y)for y in (0,-1)]
    assert [z[0] for z in fakes]==[1,6 if n=='E' else 10]
    print(n,'all unlabelled graph matches to 17-step program. Minimum substitutions for zero and negative',fakes)
    data['paths'][n]=dict(wire=wire(b),fakes=fakes)
    for s in d:
        i=codes.index(s);a=lambda k:c[k][i]
        h,l=(a('36'),a('25')^a('35')) if n=='E' else (a('13')^a('35'),1^a('03')^a('12')^a('26'))
        assert h*(1-2*l)==ans['Y'][i]
    for word,task,size in [('BABDCD','point',47),('ABABCDCD','frame',54)]:
        values={}
        for i,s in enumerate(codes):
            obs=tuple(grade(move(s,word[:j]),b)%4 for j in range(len(word)+1))
            assert values.setdefault(obs,ans[task][i])==ans[task][i]
        assert len(values)==size
    print(n,'anonymous walks checked modulo four.')
 data['plans']=analyzers()
 keep(Path('certificate.json'),json.dumps(data,separators=(',',':'),sort_keys=True)+'\n')
if __name__=='__main__':verify()
