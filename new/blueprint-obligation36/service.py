"""Synthesize a minimum-memory joint service in the agreed grade model."""
from compiler import *
def generate(T):
    # Vertices are ordered hub and mobile grades on the same hot line.
    def edge(u,k):
        i,j=u;x=T[i][j]
        orientation=int((i,j,x) in ((0,1,2),(1,2,0),(2,0,1)))
        pairs=[('LR','RL'),('AL','AR'),('LA','RA')]
        return pairs[k][orientation],(u,(i,x),(x,j))[k]
    # Hierholzer. Each edge is addressed by its own local memory label k.
    unused={(i,j):[2,1,0] for i in range(3) for j in range(3) if i!=j}
    rev=[]
    def visit(v):
        while unused[v]:
            k=unused[v].pop()
            c,y=edge(v,k)
            visit(y);rev.append((v,k,c,y))
    visit((0,1))
    tour=rev[::-1]
    assert len(tour)==18 and tour[0][:2]==((0,1),0)
    assert len({(u,k) for u,k,_,_ in tour})==18
    assert all(u==tour[i-1][3] and c!=tour[i-1][2] for i,(u,k,c,v) in enumerate(tour))
    assert all(set(c for (i,j),k,c,v in tour if j==x)==set(C) for x in range(3))
    return tour
def speed(T):
    # An optimal word must leave every third step. Search two 3-command
    # blocks, one per side. Each is repeated for one orbit of the current pair.
    import itertools
    candidates=[]
    for h,(p,q) in enumerate((('AL','RA'),('AR','LA'))):
        candidates.append([(p,)+s for l in ('LR','RL') for s in itertools.permutations([q,l])])
    for l,r in itertools.product(*candidates):
        word=l*3+r*3
        u=(0,1);count={};seen=set();tour=[]
        for c in word:
            i,j=u;x=T[i][j]
            v=(i,x) if c[0]=='A' else ((x,j) if c[1]=='A' else u)
            k=count.get(u,0)
            count[u]=k+1
            tour.append((u,k,c,v));seen.add((j,c));u=v
        if u==(0,1) and max(count.values())==3 and len(seen)==18:
            assert all(c!=word[i-1] for i,c in enumerate(word))
            return tour
    raise AssertionError()
def delay(tour):
    times=[]
    for h in range(18):
        x=tour[h][0][1]
        for shift in range(18):
            (i,j),k,c,v=tour[(h+shift)%18]
            if j!=x and {z for z in c if z!='A'}!={active}:
                times.append(shift+1);break
            if j==x and v[1]!=x:active=c[1]
    assert len(times)==18
    return times
def render(tag,tour):
    # The actual two scalar probes identify each current grade locally.
    src=a.model(tag)+['ax = produce(p0,p1)']
    refs=['ax','p0','p1']
    for i in range(2):
        src+=['case operand%d = '%i+arr(refs[u[i]] for u,k,c,v in tour)]
        for j in range(2):src+=[f'read b{i}{j} = compare(p{j},operand{i})']
    for i in range(2):src+=['read z%d = '%i+arr(k>>i&1 for u,k,c,v in tour)]
    terms='b00,b01,b10,b11,z0,z1'
    for i in range(5):
        flags=[(C.index(c)>>i&1 if i<3 else tour[(h+1)%18][1]>>(i-3)&1) for h,(u,k,c,v) in enumerate(tour)]
        src+=[f'read out{i} = '+arr(flags),f'tree{i} = derive([{terms}],out{i})',
              f'prove derive([{terms}],out{i})',f'prove covers([{terms}],out{i})']
    src+=['refute covers([b00,b01,b10,b11],out2)']
    # Lower the fixed cycle with current shared versions.
    v=['ax','p0'];Y=[];W=[]
    for h,(u,k,c,d) in enumerate(tour):
        i,j=[int(x!='A') for x in c]
        W+=v[:]
        src.append(f't{h} = turn({v[i]},{v[j]})')
        v[j]=f't{h}';Y+=v[:]
    for name,col in [('prior',W),('post',Y)]:
        src+=[f'case {name}List = '+arr(col)]
        for i in range(2):src+=[f'read {name}{i} = compare(p{i},{name}List)']
    result=a.lang('Service'+tag,'\n'.join(src))
    for j in range(2):
        orig=[result[f'b{i}{j}'][k] for k in range(18) for i in range(2)]
        assert orig==result['prior%d'%j]
        assert orig[2:]+orig[:2]==result['post%d'%j]
    inputs=list(zip(*(result[k] for k in terms.split(','))))
    answers=[sum(result['out%d'%i][k]<<i for i in range(5)) for k in range(18)]
    q=a.core(tag+'selector',records=inputs,targets=answers,actions=[list(range(1,18))+[0]])['memory']
    assert q['states']==18
    assert a.runprog(tag+'cycle',q['actions'][0],q['ids'])==q['ids'][1:]+[0]
    labels=list(dict.fromkeys(answers))
    assert [labels[x] for x in a.runprog(tag+'issue',q['target']['decoder'],q['ids'])]==answers
    return [result['tree%d'%i]['expr'] for i in range(5)]
if __name__=='__main__':
    D=json.loads((a.out/'generated/lasso.json').read_text())
    base=generate(D['table'])
    tour=speed(D['table'])
    print('Euler and balanced delays',delay(base),delay(tour))
    assert max(delay(base))==5 and max(delay(tour))==4
    word=[c for u,k,c,v in tour]
    print('service orbit',' '.join(word))
    a.save('generated/service.txt',' '.join(word)+'\n')
    controls={}
    for bank in 'EU':
        controls[bank]=render(bank,tour)
        v=D[bank];times=[]
        for i in range(18):
            start=tour[i][0]
            # Different chart launch positions are checked by Rust. This product
            # starts in frame (0,1) so use the corresponding three phases.
            if start!=(0,1):continue
            seq=word[i:]+word[:i]
            j,_=play(seq*2,v['transitions'],v['monitor'],v['ids'],v['sink'])
            assert j;times.append(j)
        print(bank,'three initial memory choices, mismatch times',times,'derived products across five trees',sum(s.count('change(') for s in controls[bank]))
    a.save('generated/service.json',dict(rows=tour,words=word,expressions=controls,baseline=base))
    a.save('evidence/service-core.json',a.corelog);a.save('evidence/service-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
