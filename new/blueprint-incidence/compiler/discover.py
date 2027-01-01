"""Commission and grow the original grammar from native hits. No bank of words or H."""
from host import *
GRAMMAR=('ABCD',2,4,'E')
# Seven candidate taps of the original experiment, time includes the stationary E.
TAPS=((1,'A'),(2,'AB'),(2,'AC'),(3,'AC'),(6,'AB'),(6,'AC'),(7,'AB'))
def circuit(tag):
    lines=(root.parent/'blueprint-symbolic/guard/run'/('Commission'+tag+'.obl')).read_text().splitlines()
    v=next(t for t in lines if t.startswith('case paid = ')).split('[')[1][:-1].split(',')
    return lines,dict(zip(abc,v))
def xors(v):
    return reduce(lambda a,b:f'other({a},{b})',v)
def acquire(tag):
    initial,a=circuit(tag)
    bank=['']; seen={'':'p7'};nodes=[];counts=[];replies=[]
    for k in range(9):
        # A step is legal only after this level has returned its actual comparison bits.
        checks='E' if k==4 else 'ABCD'
        lines=initial+nodes+['case frontier = '+arr(seen[w] for w in bank)]
        lines.extend(f'read test{h} = compare({a[h]},frontier)' for h in checks)
        v=lang(tag+'Depth'+str(k),'\n'.join(lines))
        if k==0:
            assert v['entry']==[1,0,1,0,0]
            assert [v[f'gram{i}'] for i in range(5)]==[[int(i!=j) for j in range(5)] for i in range(5)]
        nxt=[]
        row={h:v['test'+h] for h in checks}
        replies.append([bank,row])
        for j,w in enumerate(bank):
            for h in checks:
                if w.count(h)>=2 or row[h][j]!=int(h!='E'):continue
                label='n'+str(len(seen))
                nodes.append(f'{label} = turn({a[h]},{seen[w]})')
                seen[w+h]=label
                nxt.append(w+h)
        counts.append(len(bank))
        bank=nxt
    counts.append(len(bank))
    lines=initial+nodes
    for j,(k,tap) in enumerate(TAPS):
        lines.append(f'case past{j} = '+arr(seen[w[:k]] for w in bank))
        lines.append(f'read tap{j} = compare({xors(a[h] for h in tap)},past{j})')
    # Ordered comparison sign of the actual spelling, with no preloaded answers.
    lines+=['read zero = '+arr(0 for _ in bank)]
    parity=['zero']*4
    phase=['zero']
    for k in range(9):
        terms=[phase[-1]];updated=[]
        for j,h in enumerate('ABCD'):
            name=f'i{k}x{j}'
            lines.append(f'read {name} = '+arr(int(w[k]==h) for w in bank))
            if j<3:terms.append(f'change({name},{xors(parity[j+1:])})')
            new=f'c{k}x{j}'
            lines.append(f'read {new} = other({name},{parity[j]})')
            updated.append(new)
        phase.append('s'+str(k+1))
        lines.append(f'read {phase[-1]} = '+xors(terms))
        parity=updated
    lines.append('case endgrades = '+arr(seen[w] for w in bank))
    for i,h in enumerate('ABCD'):
        lines.append(f'read final{i} = compare({a[h]},endgrades)')
        lines.append(f'prove force(zero,0,final{i},{v["entry"][i]})')
    lines+=['refute covers(zero,s9)','prove covers([tap0,tap1,tap2,tap3,tap4,tap5,tap6],s9)']
    v=lang(tag+'Trace','\n'.join(lines))
    cols=[v['tap'+str(j)] for j in range(len(TAPS))]
    result=[dict(word=w,taps=[col[j] for col in cols],phase=[v[t][j] for t in phase],q=v[phase[-1]][j]) for j,w in enumerate(bank)]
    save('evidence/levels'+tag+'.json',replies)
    print(tag,'attained frontier widths',counts,'total',sum(counts),'signed',dict(Counter(x['q'] for x in result)))
    return result

def close(mat,n):
    # Late overwrites are semantic substitutions on a panel with full support.
    Xs=list(product(range(4),repeat=n));nrows=len(Xs)
    z=[X(mat[i][j] for i,j in zip(x,y)) for x in Xs for y in Xs]
    moves=[[i*nrows+t for i in range(nrows) for j in range(nrows)] for t in range(nrows)]
    res=core('joint'+str(n),records=z,targets=z,actions=moves)['memory']
    ids=res['ids']
    assert classes(ids[::nrows])==classes(tuple(z[i:i+nrows]) for i in range(0,len(z),nrows))
    print('Core late closure, sites',n,'all cells',res['states'],'baseline rows',len(set(ids[::nrows])))
    return ids[::nrows]
def discover():
    rows=acquire('E')
    assert acquire('U')==rows
    labels=[r['q'] for r in rows]
    probes=[list(t) for t in zip(*(r['taps'] for r in rows))]
    f=core('basis',records=[0]*len(rows),targets=labels,probes=probes)
    fix=f['repair']; choice=fix['probes']
    assert runprog('repair',fix['decoder'],fix['record_ids'])==classes(labels)
    print('Core initial collision',f['current'],'repair indices',choice)
    assert len(choice)==4
    bit=[[r['taps'][i] for i in choice] for r in rows]
    for r,(a,b,c,d) in zip(rows,bit):r.update(x=a*2+b,y=c*2+d)
    tab=[[None]*4 for _ in range(4)]
    weights=[[0]*4 for _ in range(4)]
    for r in rows:
        i,j,q=map(r.get,('x','y','q'))
        assert tab[i][j] in (None,q)
        tab[i][j]=q; weights[i][j]+=1
    assert all(min(w)>0 for w in weights)
    ids=close(tab,1);ids2=close(tab,2)
    norm=[tuple(q^v[0] for q in v) for v in tab]
    types=classes(norm)
    ans=core('shape',records=[0]*4,targets=types,probes=[list(x) for x in zip(*norm)])
    print('Normalized classes',types,'shape probes',ans['repair']['probes'])
    lines,_=circuit('E')
    lines+=['read a'+str(j)+' = '+arr(col) for j,col in enumerate(zip(*bit))]
    lines+=['read q = '+arr(labels),'law = derive([a0,a1,a2,a3],q)','prove derive([a0,a1,a2,a3],q)']
    for i in range(4):lines.append('refute covers('+arr('a'+str(j) for j in range(4) if j!=i)+',q)')
    lines+=['read cls = '+arr(ids2),'read id = '+arr(range(16)),'refute covers(cls,id)']
    v=lang('Projection','\n'.join(lines))
    print('Native sign decoder',v['law']['expr'])
    save('evidence/local.json',dict(words=rows,table=tab,weights=weights,taps=TAPS,chosen=choice,decoder=v['law']['expr'],types=types))
    save('evidence/discovery.json',corelog)
    save('evidence/local-native.json',native)
    print(len(native),'native programs and',sum(len(v['flips']) for v in native.values()),'judgments individually inverted')
if __name__=='__main__':discover()
