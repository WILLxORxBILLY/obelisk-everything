"""Construct a 4 x 3 grid on the true E/U grades. Test the arbitrary-width formula."""
from synthesize import *
from math import comb
def grid(m,k,r):
    assert 2<=m<=k**r and k>=3
    if m<=k:return [(i,)+(0,)*(r-1) for i in range(m)]
    n=(m+k-1)//k
    base=grid(n,k,r-1)
    colors=[i%2 for i in range(n)]
    if n%2:colors[-1]=2
    out=[]
    for i,row in enumerate(base):
        u,v=colors[i-1],colors[i]
        size=m//n+int(i<m%n)
        assert 2<=size<=k and u!=v
        digits=[u]+[y for y in range(k) if y not in (u,v)][:size-2]+[v]
        out.extend(row+(j,) for j in digits)
    return out
def allsize():
    total=0
    for r in range(2,6):
        for k in (3,4,5,6):
            for m in list(range(3,min(k**r,64)+1))+[k**r]:
                A=grid(m,k,r)
                assert len(set(A))==m
                for i,v in enumerate(A):
                    assert sum(x!=y for x,y in zip(v,A[i-1]))==1
                total+=m
    print('All-size construction, tested cyclic positions',total)
def gridLaw(bank):
    # Re-run the original positive closure, then restrict to just the necessary products.
    lines=(a.out/'native'/('Actors'+bank+'.obl')).read_text().splitlines()
    R=a.lang('WidthSpace'+bank,'\n'.join(lines))
    roots=a.cfg['roots'][bank]; names={x:'p'+str(i) for i,x in enumerate(roots)}
    form=[]
    for l in lines[4:]:
        if not l.startswith('g'):break
        form.append(l);names[int(l[1:].split(' ')[0])]=l.split(' ')[0]
    assert len(names)==120
    S={v:tuple(R['z%d'%i][k] for i in range(8)) for k,v in enumerate(names)}
    B=lambda x,y:sum(S[y][i] for i in a.bases[bank][x])%2
    E=[]
    for i in names:
        if i!=a.X(E) and all(B(j,i) for j in E):E.append(i)
        if len(E)==4:break
    assert len(E)==4
    # Complete the form by linearity for the singular complement.
    def test(x,y):return sum(B(x,roots[j]) for j in a.bases[bank][y])%2
    F=[]
    for z in range(1,256):
        if z in names or any(test(e,z) for e in E):continue
        if all(test(u,z) for u in F):F.append(z)
        if len(F)==4:break
    assert len(F)==4
    e,f=a.X(E),a.X(F);w=f^F[3];x=e^w
    path=grid(12,4,2)
    assert max(t[0] for t in path)==2
    grades=[E[j]^F[i] for i,j in path]
    guards=[]
    for h,(i,j) in enumerate(path):
        s,t=path[h-1]
        guards.append((f^F[s]) if i!=s else (e^E[t]^w))
    assert set(guards+grades+[x])<=names.keys()
    M=12;tokens=[x]+grades
    for h,(u,v) in enumerate(zip(grades,guards)):
        assert [z for z in tokens if B(u,z)*B(v,z)]==[x,grades[h-1]]
    use={names[u] for u in guards+tokens}
    for l in reversed(form):
        if l.split()[0] in use:use.update(re.findall(r'[gp][0-9]+',l))
    src=lines[:4]+[l for l in form if l.split()[0] in use]
    print(bank,'E',E,'F',F,'x',x,'tag',grades,'gate',guards,'positive setup',len(src)-4)
    def call(z,h):
        u,v=names[grades[h]],names[guards[h]]
        y=f'y{h}_{z}';d=f'w{h}_{z}';actor=f'actor{h}_{z}';post=f'post{h}_{z}'
        src.extend([f'{y} = other(turn({z},{v}),{v})',f'{d} = other(turn({u},{y}),{y})',f'{actor} = other({z},{d})',f'{post} = turn({actor},{z})'])
        return actor,post
    data=[(h,z,*call(names[z],h)) for h in range(M) for z in tokens]
    audit(src,'after',[p for h,z,u,p in data])
    audit(src,'undo',[f'turn({u},{p})' for h,z,u,p in data])
    for name,L in [('hit',[f'compare({u},{names[z]})' for h,z,u,p in data]),
                   ('hot',[f'compare({names[grades[h]]},{names[z]})' for h,z,u,p in data]),
                   ('guard',[f'compare({names[guards[h]]},{names[z]})' for h,z,u,p in data]),
                   ('old',[f'compare({names[x]},{names[z]})' for h,z,u,p in data]),
                   ('first',[int(z==x) for h,z,u,p in data])]:
        src.append('read '+name+' = '+arr(L))
    src+=['read gate = change(hot,guard)','prove covers(gate,hit)','refute covers(hot,hit)',
          'refute covers(guard,hit)','refute covers([hot,guard,hit],first)','prove covers(old,first)',
          'prove force(old,0,first,1)','prove derive([old],first)']
    r=a.lang('Grid'+bank,'\n'.join(src))
    assert r['hit']==r['gate']
    assert signatures(r,'after')==[S[grades[h] if b else z] for (h,z,u,p),b in zip(data,r['hit'])]
    assert signatures(r,'undo')==[S[z] for h,z,u,p in data]
    outcome=a.core(bank+'wide',records=a.classes(zip(r['hot'],r['guard'])),targets=r['first'],probes=[r['old']])
    assert 'collision' in outcome['current'] and outcome['repair']['minimum']==1
    d=outcome['repair']
    assert a.runprog(bank+'wideRead',d['decoder'],d['record_ids'])==a.classes(r['first'])
    return dict(frame=[E,F],launch=x,grades=grades,guards=guards,path=path)
if __name__=='__main__':
    allsize()
    a.save('generated/grid.json',{bank:gridLaw(bank) for bank in 'EU'})
    a.save('evidence/grid-core.json',a.corelog);a.save('evidence/grid-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))

