"""Generate a two-turn predecessor recorder. No runtime lookup of the unknown partition."""
from compiler import *
def partitions(n):
    if not n:yield ();return
    for p in partitions(n-1):
        for i in range(2+max(p,default=-1)):yield p+(i,)
def before(p):
    d={};out=[]
    for i,b in enumerate(p,1):
        out.append(d.get(b,0));d[b]=i
    return tuple(out)
def alphabet(tag):
    R=a.cfg['roots'][tag]
    names={x:'p'+str(i) for i,x in enumerate(R)};parts={}
    lines=a.model(tag)
    while True:
        m=len(names)
        for i,j in combinations(tuple(names),2):
            if a.B(i,j) and i^j not in names:
                x=i^j;names[x]='g'+str(x);parts[x]=i,j
                lines.append(f'g{x} = produce({names[i]},{names[j]})')
        if len(names)==m:break
    assert m==120
    lines+=['case space = '+arr(names.values())]
    lines+=[f'read z{j} = compare(p{j},space)' for j in range(8)]
    lines+=['refute covers(z0,z1)','prove force(z1,0,z2,"free")']
    out=a.lang('Actors'+tag,'\n'.join(lines))
    sig={x:tuple(out['z%d'%j][k] for j in range(8)) for k,x in enumerate(names)}
    def hot(x,y):return sum(sig[y][i] for i in a.bases[tag][x])%2
    def need(x):
        if x not in parts:return set()
        l,r=parts[x]
        return need(l)|need(r)|{x}
    def grow(K,S,bill):
        if len(K)==8:return K,bill
        if len(K)+len(S)<8:return None
        for v in sorted(S,key=lambda x:(len(need(x)-bill),x)):
            S=S-{v}
            m=grow(K+[v],{u for u in S if hot(u,v)},bill|need(v))
            if m:return m
    K,bill=grow([R[0]],{v for v in names if hot(v,R[0])},set())
    assert all(hot(i,j)==int(i!=j) for i in K for j in K)
    return K,names,[line for line in lines[:4]]+[line for line in lines[4:] if line.split()[0] in {names[x] for x in bill}]
def discover(T):
    def do(x,y,w):
        for h in w:
            if h:x=T[y][x]
            else:y=T[x][y]
        return x,y
    for n in range(4):
        ok=[w for w in product((0,1),repeat=n) if all(do(x,y,w)[0]==y for x,y in product(range(3),repeat=2))]
        if ok:
            print('shortest overwrite from actual table',ok)
            assert ok==[(0,1)]
            return ok[0]
def run(tag,w,n=6):
    K,names,src=alphabet(tag)
    setup=len(src)-4
    values=[names[x] for x in K]
    def xor(v):
        r=v[0]
        for i in v[1:]:r=f'other({r},{i})'
        return r
    for j in range(3):src.append('q%d = '%j+xor([values[k] for k in range(8) if k>>j&1]))
    # For the certificate we emit all directed operand versions in each case.
    # Only the wiring differs. A test never branches on the hidden partition.
    cases=list(partitions(n));ins=list(range(1,n))+[0]
    keys=[]
    for i,r in enumerate(ins):
        for j in range(3):
            y=f'm{i}b{j}'
            if (r>>j)&1:src.append(f'{y} = other(q{j},{values[r]})')
            else:src.append(f'{y} = q{j}')
        keys.append(values[r])
    nodes={}
    def turn(x,y):
        if (x,y) not in nodes:
            lab='w'+str(len(nodes));nodes[x,y]=lab
            src.append(f'{lab} = turn({x},{y})')
        return nodes[x,y]
    after=[];rest=[];alt=[]
    def execute(p):
        box=[values[0]]*(max(p)+1);fresh=keys[:];log=[]
        for i,b in enumerate(p):
            for h in w:
                if h:box[b]=turn(fresh[i],box[b])
                else:fresh[i]=turn(box[b],fresh[i])
                log.append((i,b,h))
        marks=fresh[:]
        for i,b,h in reversed(log):
            if h:box[b]=turn(fresh[i],box[b])
            else:fresh[i]=turn(box[b],fresh[i])
        return marks,fresh+[box[b] for b in p]
    for p in cases:
        y,u=execute(p);after.append(y);rest+=u
    # Control: use the same carrier symbol on two different visits.
    saved=keys[1];keys[1]=keys[0]
    for p in cases:alt.append(execute(p)[0])
    keys[1]=saved
    src+=['case ret = '+arr(rest)]
    for j in range(8):src+=[f'read back{j} = compare(p{j},ret)']
    for i in range(n):
        src+=['case post%d = '%i+arr(m[i] for m in after),'case bad%d = '%i+arr(m[i] for m in alt)]
        for j in range(3):
            src+=[f'read p{i}b{j} = compare(m{i}b{j},post{i})',f'read d{i}b{j} = compare(m{0 if i==1 else i}b{j},bad{i})']
    cols=[f'p{i}b{j}' for i in range(1,n) for j in range(i.bit_length())]
    bad=[f'd{i}b{j}' for i in range(n) for j in range(3)]
    # All 203 partitions. p1b0 says precisely whether the first two handles coincide.
    # Adjacent algorithm on predecessor support. Projection to a quotient by a missing difference.
    def code(row):return sum(x<<sum(k.bit_length() for k in range(i)) for i,x in enumerate(row))
    words=[code(before(p)) for p in cases]
    missing=set(range(1<<len(cols)))-{x^y for x in words for y in words}
    assert len(missing)==167 and not any(x^y in missing for x in missing for y in missing)
    pivot=min(missing);assert pivot==47
    for i,c in enumerate(cols[1:],1):
        src.append('read y%d = '%i+(f'other({c},{cols[0]})' if (pivot>>i)&1 else c))
    src+=['read truth = ' +arr(int(p[0]==p[1]) for p in cases),
          'read lastFirst = '+arr(int(before(p)[-1]==1) for p in cases),
          'prove covers(p1b0,truth)','prove force(p1b0,1,truth,1)','prove force(p1b0,0,truth,0)',
          'prove covers(['+','.join(cols)+'],lastFirst)','refute covers(['+','.join(bad)+'],lastFirst)',
          'prove derive([p5b0,p5b1,p5b2],lastFirst)',
          'prove covers(['+','.join('y%d'%j for j in range(1,11))+'],truth)']
    v=a.lang('Partition'+tag,'\n'.join(src))
    raw=[tuple(sum(v[f'p{i}b{j}'][h]<<j for j in range(3)) for i in range(n)) for h in range(len(cases))]
    assert raw==[before(p) for p in cases] and len(set(raw))==len(cases)
    for j,root in enumerate(a.cfg['roots'][tag]):
        assert v[f'back{j}']==[a.B(root,K[k]) for k in ins+[0]*n]*len(cases)
    ids=list(range(len(cases)))
    projection=[sum(v['y%d'%j][k]<<(j-1) for j in range(1,11)) for k in ids]
    assert projection==[(x^(pivot if x&1 else 0))>>1 for x in words]
    Q=a.core(tag+'Projection',records=projection,targets=ids)
    assert a.runprog(tag+'Unpack',Q['current']['decoder'],Q['record_ids'])==ids
    print(tag,'missing differences',len(missing),'zero triples; optimal affine bits',len(cols)-1,'projection kernel',pivot)
    compressed=[v[c] for c in cols]
    z=a.core(tag+'Predecessor',records=[0]*len(cases),targets=ids,probes=compressed)['repair']
    assert a.runprog(tag+'Verify',z['decoder'],z['record_ids'])==ids
    assert z['minimum']==len(cols)
    badrows=list(zip(*(v[c] for c in bad)))
    collision=a.core(tag+'Bad',records=badrows,targets=ids)['current']['collision']
    for h,p in enumerate(cases):
        assert tuple(sum(v[f'd{i}b{j}'][h]<<j for j in range(3)) for i in range(n))==tuple(1 if x==2 else x for x in before(p))
    assert alt[collision[0]]==alt[collision[1]]
    print(tag,'hot clique',K,'positive setup',setup,'partitions',len(cases),'read columns',len(cols),'needed',z['minimum'],'counterexample',[cases[j] for j in collision],'shared expressions',len(nodes))
    return dict(K=K,products=setup,word=w,cases=cases,predecessors=raw,collision=collision,labels=ins,pivot=pivot,projection=projection)
if __name__=='__main__':
    h=json.loads((a.out/'generated/lasso.json').read_text())
    w=discover(h['table'])
    d={t:run(t,w) for t in 'EU'}
    a.save('generated/partitions.json',d)
    a.save('evidence/partition-core.json',a.corelog);a.save('evidence/partition-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
