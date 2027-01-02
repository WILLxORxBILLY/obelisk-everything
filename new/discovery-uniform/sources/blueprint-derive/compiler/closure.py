from geometry import *
def inputs():
    axes,plans=installations()
    v=orbit('E',axes,plans['E'])
    assert orbit('U',axes,plans['U'])==v
    print('Native one-probe closure',len(v),'on both layouts')
    x0=cfg['roots']['E'][7];words=cfg['cases']
    def extend(w,x):
        if len(w)==len(words[0]):yield w;return
        for i,a in enumerate(abc):
            guard,y=v[x][i]
            if (a=='E')==(len(w)==4) and w.count(a)<2 and guard==int(a!='E'):
                yield from extend(w+a,y)
    assert sorted(extend('',x0))==sorted(words)
    names=list(dict.fromkeys(w[:i] for w in words for i in range(len(w)+1)))
    pos={w:i for i,w in enumerate(names)}
    grade=[x0];phase=native_phase(axes,names);hit=[0];rows=[]
    for i,h in enumerate(names):
        p=pos[h[:-1]] if h else -1
        a=abc.index(h[-1]) if h else -1
        if h:
            b,x=v[grade[p]][a]
            hit.append(b);grade.append(x)
            assert phase[i]==(phase[p]^X(B(axes[a],axes[abc.index(k)]) for k in h[:-1] if b and k!='E' and k>h[-1]))
        rows.append(dict(h=h,g=grade[i],p=phase[i] if h in words else None,next=[pos.get(h+c,-1) for c in abc],parent=p,last=a))
    assert all(charge(a)==0 for a in axes) and all(z['g']==x0 for z in rows if z['p'] is not None)
    return axes,plans,v,rows,phase,hit

def solve(data):
    axes,plans,v,rows,phase,hit=data
    n=len(rows)
    act=[[n if z['next'][a]<0 else z['next'][a] for z in rows]+[n] for a in range(len(abc))]
    grade=[z['g'] for z in rows]
    end=[0 if r['p'] is None else 1+r['p'] for r in rows]
    names=[r['h'] for r in rows]
    def close(tag,obs,query=grade,actions=act):
        source=classes(obs);seed=source+[1+max(source)]
        m=core('close'+tag,records=seed,targets=classes(query)+[n],actions=actions)['memory']
        rounds=lifted(seed,actions);ids=m['ids']
        assert ids==rounds[-1] and ids[-1]==max(ids) and ids.count(ids[-1])==1
        print(tag,'live classes',*[len(set(r))-1 for r in rounds])
        return m,ids[:-1],[r[:-1] for r in rounds]
    legal,u,_=close('Legal',[0]*n)
    signed,q,thin=close('End',end)
    _,check,rounds=close('GradeEnd',list(zip(grade,end)))
    assert check==q and classes(zip(u,phase))==q
    allq=list(range(signed['states']))
    decode=runprog('recoverGrade',signed['target']['decoder'],allq)
    obs=runprog('recoverSign',signed['observe'],allq)
    assert 'decoder' in legal['target']
    ug=list(dict.fromkeys(grade));outputs=list(dict.fromkeys(end))
    back={i:[] for i in allq[:-1]};edges={}
    for i,action in enumerate(signed['actions']):
        successors=runprog('transfer'+abc[i],action,allq)
        assert successors[-1]==allq[-1]
        for s,t in enumerate(successors[:-1]):
            if t!=allq[-1]:
                edges[s,i]=t;back[t].append((i,s))
    for i in back:
        back[i].sort()
        assert len(back[i])==len(set(a for a,s in back[i]))
    @lru_cache(None)
    def size(t):
        if not back[t]:
            assert t==0
            return 1
        return sum(size(s) for a,s in back[t])
    intervals=defaultdict(list);offset={};width=Counter();local=Counter();graph=[]
    for t in back:
        x=ug[decode[t]];o=0
        for a,s in back[t]:
            intervals[t].append([o,o+size(s),a,s]);offset[s,a]=o;o+=size(s)
        graph.append(dict(g=x,base=width[x],local=local[x],n=size(t),sign=outputs[obs[t]]-1,intervals=intervals[t],delta=[edges.get((t,a),-1) for a in range(5)]))
        width[x]+=size(t);local[x]+=1

    cells={}
    def visit(s,j,h):
        assert (s,j) not in cells
        cells[s,j]=h
        for a,t in enumerate(graph[s]['delta']):
            if t>=0:visit(t,j+offset[s,a],h+abc[a])
    visit(0,0,'')
    assert len(cells)==n and sorted(cells.values())==sorted(names)
    index={k:names.index(h) for k,h in cells.items()}
    packed=[None]*n;ls={}
    for (s,j),i in index.items():
        z=graph[s];g=z['g'];c=z['base']+j
        if s:
            (lo,hi,a,p),=[r for r in z['intervals'] if r[0]<=j<r[1]]
            pred=index[p,j-lo]
        else:pred=a=-1
        assert (g,s,pred,a)==(grade[i],q[i],rows[i]['parent'],rows[i]['last'])
        assert z['sign']==end[i]-1 and (g,c) not in ls
        ls[g,c]=(s,j)
        rows[i].update(q=s,j=j,c=c)
        packed[i]=[i,g,c,s,z['local'],j,z['n'],pred,a,hit[i],phase[i]]
    assert len(ls)==sum(width.values())
    save('generated/controller.tsv','id grade code q local j size parent letter hit sign\n'+''.join(' '.join(map(str,r))+'\n' for r in packed))
    save('generated/graph.json',graph)
    save('evidence/atlas.json',dict(rows=rows,rounds=rounds,axes=axes,form=cfg['form']))
    print('Edges',len(edges),'stationary',sum(a==4 for s,a in edges),'nodes',n,'width',sorted(width.items()))
    pop=[r['parent'] if i else n for i,r in enumerate(rows)]+[n]
    _,full,_=close('Pop',[r['last'] for r in rows],list(range(n)),[pop])
    assert full==list(range(n))
    for lab,target in [('Legal',u),('Prediction',q),('Full',full)]:
        columns=[[abc.index(w[j])+1 if j<len(w) else 0 for w in names] for j in range(max(map(len,names)))]
        item=core('raw'+lab,records=grade,targets=target,probes=columns)
        repair=item['repair']
        assert runprog('rawReplay'+lab,repair['decoder'],repair['record_ids'])==target
        print(lab,'collision',item['current'],'raw position repair',repair['probes'],repair['optimal_count'])
    return graph,u,thin

if __name__=='__main__':solve(inputs())
