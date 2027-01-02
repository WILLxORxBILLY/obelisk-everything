"""The same raw panel on a chosen lap and under every actor intervention."""
from bank import *
from gate import ports,names,J,run,emit,vec
from collections import deque

def verify(k,d):
    H=d['H'];h=d['h'];bank=d['bank'];P=range(7)
    # Compute attainable states, their differences and exact pivot panels.
    V={h:[]};todo=deque([h])
    while todo:
        x=todo.popleft()
        for i in bits(x):
            y=x^H[i]
            if y not in V:V[y]=V[x]+[i];todo.append(y)
    D={a^b for a in V for b in V}
    opt=min((m for m in range(128)if all(u&m for u in D if u)),key=int.bit_count)
    first=next(r for r in d['tests']if r['good'])
    short=first['panel']
    # Full three-bit linear panels are allowed to use any sum of raw readings.
    def inj(masks):
        return all(any((u&m).bit_count()%2 for m in masks)for u in D if u)
    if len(V)==7:
        sensor=next(list(z) for z in itertools.combinations(range(1,64),3)if inj(z))
        assert opt.bit_count()==4
    else:
        assert len(V)==27 and len(D)==64 and opt.bit_count()==6
        sensor=[1<<i for i in range(6)]
    assert inj(sensor)
    reached=set(first['rows']);assert len(reached)==7 and reached<=V.keys()
    assert (len({r&short for r in V})==len(V))==(d['source']=='A6')
    # Preimage closure of just one fixed question. One-step separation witness
    # exists for every nontrivial panel failing the full-table test.
    defects=[]
    for m in range(1,128):
        if len({x&m for x in V})==len(V):continue
        a,b,i=next((x,y,j) for x,y in itertools.combinations(V,2)if (x^y)&m==0
                   for j in bits(x^y)if m&H[j])
        defects.append([m,a,b,i])
    assert any(a[0]==short for a in defects)==(d['source']=='E6')
    # Reconstruct actual grade terms and close a native case domain under all turns.
    t=names(8);z=ports(J,t,ROSTER[bank]);v=t.copy()
    for m in d['seq']:
        i,j=map(int,m);v[j]=emit(z,f'turn({v[i]},{v[j]})')
    roots=[v[i]for i in d['order']]
    cap=reduce(lambda a,b:emit(z,f'produce({a},{b})'),roots)
    A=roots+[cap]
    states={h:v[d['target']]}
    for x,w in list(V.items())[1:]:
        i=w[-1]
        states[x]=emit(z,f'turn({A[i]},{states[x^H[i]]})')
    z.append('case orbit = '+vec(states.values()))
    for i in P:z.append(f'read p{i} = compare({A[i]},orbit)')
    cmds=vec(f'turn({u})'for u in A)
    fmt=lambda m:vec(f'p{i}'for i in bits(m))
    z += [f'prove reuse(orbit,{fmt(opt)},{cmds})',
          f'refute reuse(orbit,p0,{cmds})']
    if d['source']=='E6':
        z.append(f'refute reuse(orbit,{fmt(short)},{cmds})')
        z.append(f'refute reuse(orbit,{fmt(31)},{cmds})')
    tree=json.load(open('owner.json'))[k]['orbit']
    z+=['read no = other(p0,p0)','read yes = '+vec([1]*len(V))]
    def decode(a,b):
        if type(a)==int:return 'yes' if a>>b&1 else 'no'
        k,l,r=a;x=decode(l,b);y=decode(r,b)
        if x==y:return x
        dst='u'+str(len(z))
        z.append(f'read {dst} = branch(p{k},{y},{x})')
        return dst
    errs=[]
    for i in P:
        b=decode(tree,i)
        errs.append(f'other({b},p{i})')
    z.append('prove force(no,0,'+reduce(lambda a,b:'branch('+a+',yes,'+b+')',errs)+',0)')
    out=run(z,'Future'+k)
    assert all(out[f'p{i}']==[x>>i&1 for x in V] for i in P)
    print(k,'orbit',len(V),'nonzero differences',len(D)-1,'lap panel',short,
          'optimal raw',opt,'linear',sensor,'bad nonempty panels',len(defects))
    return dict(rows=list(V),opt=opt,sensors=sensor,failures=defects)
if __name__=='__main__':
    res={k:verify(k,d)for k,d in json.load(open('banks.json')).items()}
    save('reuse.json',json.dumps(res,separators=(',',':'))+'\n')
