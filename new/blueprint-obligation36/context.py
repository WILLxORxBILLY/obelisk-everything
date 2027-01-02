"""Synthesize context colours from native menu responses. Test both recurrence laws."""
from compiler import *
H=[x for x in range(256) if eta(x,x)]
def norm(v):
    a,b,c,d=(v>>i&1 for i in range(4))
    p=a&c;q=b&d;r=(a^b)&(c^d)
    return (a^b^p^q^d)+2*(b^r^p^c)
def cyclic_colour():
    caps=[[v for v in range(1,16) if norm(v)==i] for i in (1,2,3)]
    # Enumerate all normalized colourings by assigning consecutive new colours.
    sizes=Counter()
    def rec(v,classes):
        if v==16:
            sizes[tuple(sorted(len(S) for S in classes))]+=1
            return
        for S in classes:
            if not any(v^x in S for x in S):
                S.add(v);rec(v+1,classes);S.remove(v)
        if len(classes)<3:rec(v+1,classes+[{v}])
    rec(1,[])
    print('unordered strong cap partitions',sizes)
    assert set(sizes)=={(5,5,5)}
    assert all(len(S)==5 and all(i^j not in S for i,j in combinations(S,2)) for S in caps)
    return caps
def plus(terms):
    u=terms[0]
    for v in terms[1:]:u=f'other({u},{v})'
    return u
def degree_terms(table):
    v=table[:]
    for i in range(4):
        for j in range(16):
            if j>>i&1:v[j]^=v[j^(1<<i)]
    return [j for j in range(16) if v[j]]
def context(tag,caps):
    info=json.loads((here/'cover/evidence/cover.json').read_text())[tag]
    src=(here/'cover/native'/('Menu'+tag+'.obl')).read_text().splitlines()
    d=a.lang('Stock'+tag,'\n'.join(src))
    actors=a.cfg['roots'][tag]+[i^j for i,j in info['products']]
    cols=[[0]+d['c%d'%j] for j in range(len(actors))]
    target=[0]+[1]*120
    r=a.core(tag+'context',records=[0]*121,targets=target,probes=cols)['repair']
    idx=r['probes']
    assert r['minimum']==6 and [actors[i] for i in idx]==info['actors']
    # Extend the silent subspace inside its orthogonal by actual combinations
    # of paid probes. U is total singular, dimension 4 in this bank.
    coeff={a.X(actors[j] for k,j in enumerate(idx) if m>>k&1):m for m in range(64)}
    assert len(coeff)==64
    U={0};basis=[]
    for _ in range(4):
        x=min((z for z in coeff if z not in U and all(not eta(z^u,z^u) for u in U)),
              key=lambda z:(z not in info['annihilator'],coeff[z].bit_count(),z))
        basis.append(x);U=U|{u^x for u in U}
    assert len(U)==16 and set(info['annihilator'])<=U
    for j,x in enumerate(basis):
        src+=['read f%d = '%j+plus(['c%d'%idx[t] for t in range(6) if coeff[x]>>t&1])]
    c=[norm(i) for i in range(16)]
    terms=[degree_terms([v>>j&1 for v in c]) for j in range(2)]
    src+=['read m0 = change(f0,f2)','read m1 = change(f1,f3)',
          'read m2 = change(other(f0,f1),other(f2,f3))',
          'read k0 = '+plus(['f0','f1','m0','m1','f3']),
          'read k1 = '+plus(['f1','m2','m0','f2'])]
    src+=['prove derive([f0,f1,f2,f3],k0)','prove derive([f0,f1,f2,f3],k1)',
          'refute covers([k0,k1],f0)','prove force(k0,0,k1,1)','prove force(k1,0,k0,1)']
    val=a.lang('Colour'+tag,'\n'.join(src))
    fine={x:sum(val['f%d'%j][i]<<j for j in range(4)) for i,x in enumerate(H)}
    coarse={x:val['k0'][i]+2*val['k1'][i] for i,x in enumerate(H)}
    assert all(fine[x]==sum(a.B(u,x)<<j for j,u in enumerate(basis)) and coarse[x]==c[fine[x]] for x in H)
    assert sorted(Counter(fine.values()).values())==[8]*15 and sorted(Counter(coarse.values()).values())==[40]*3
    tri=sorted({tuple(sorted((x,y,x^y))) for x,y in combinations(H,2) if a.B(x,y)})
    assert len({tuple(sorted(fine[x] for x in S)) for S in tri})==35
    assert len(tri)==1120 and all(len({fine[i] for i in S})==3 and len({coarse[i] for i in S})>1 for S in tri)
    # Violating inputs for every dropped fine bit and for any two-colour
    # coarsening. All tests are evaluated on actual hot triangles.
    lost=[next([x,y] for x,y in combinations(H,2) if a.B(x,y) and fine[x]^fine[y]==1<<j) for j in range(4)]
    merged=[next(S for S in tri if all(coarse[x]!=j for x in S)) for j in [1,2,3]]
    print(tag,'U basis',basis,'XOR coordinates',[coeff[x] for x in basis],'shared products',3,
          'classes 15 x 8 and 3 x 40, triangles',len(tri),'coarse monochrome hot pairs',sum(coarse[x]==coarse[y] for x,y in combinations(H,2) if a.B(x,y)))
    return dict(basis=basis,actors=info['actors'],masks=[coeff[x] for x in basis],fine=fine,
                coarse=coarse,terms=terms,lost=lost,merged=merged,products=3)
def test_cycles():
    # Direct graph test of all 27 three-colour mappings of the three plane grades.
    # Counterexample iff one SCC without violating outputs meets every required edge.
    M=json.loads((a.out/'generated/lasso.json').read_text())
    for tag in 'EU':
        A=M[tag];rows=A['transitions'];states=A['states']
        for norepeat in (False,True):
            graph={};todo=[(0,6)]
            for s,last in todo:
                u=(s,last)
                graph[u]=[(j,(v,j if norepeat else 6)) for j,v in enumerate(rows[s]) if v<len(states) and j!=last]
                for j,v in graph[u]:
                    if v not in todo:todo.append(v)
            def bad(h):
                def col(u):return h[states[u[0]][0][1][0]]
                def scc(S):
                    while S:
                        root=min(S)
                        fwd={root};rev={root}
                        while True:
                            n=len(rev)+len(fwd)
                            for x in S:
                                for j,v in graph[x]:
                                    if v not in S:continue
                                    if x in fwd:fwd.add(v)
                                    if v in rev:rev.add(x)
                            if n==len(rev)+len(fwd):break
                        yield rev&fwd
                        S=S-(rev&fwd)
                stack=[set(graph)]
                while stack:
                    for V in scc(stack.pop()):
                        required=set(map(col,V))
                        offered={(col(x),j) for x in V for j,v in graph[x] if v in V}
                        missing={k for k in required if any((k,j) not in offered for j in range(6))}
                        if not missing:return True
                        left={x for x in V if col(x) not in missing}
                        if left:stack.append(left)
                return False
            for h in product(range(3),repeat=3):
                assert bad(h)==(len(set(h))==1 if norepeat else (h[1] in (h[0],h[2])))
            print(tag,'without immediate repeats' if norepeat else 'free repeats',len(graph),'reachable safe nodes; 27 mappings checked')
if __name__=='__main__':
    caps=cyclic_colour();print('partition',caps)
    test_cycles()
    d={tag:context(tag,caps) for tag in 'EU'}
    a.save('generated/context.json',dict(caps=caps,**d))
    a.save('evidence/colour-core.json',a.corelog);a.save('evidence/colour-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
