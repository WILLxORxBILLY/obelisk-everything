"""Synthesize local proposals and a statically linked experiment using measured native tables."""
import os,sys,re,json,itertools,collections
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'blueprint-installed37'))
os.environ.setdefault('DEST',str(here))
import synthesize as bp
from synthesize import a,arr,previous,partitions

def search(T,goal,cap=6):
    cases=[(h,y) for h in range(4) for y in ([True] if goal in ('mark','launch') else [False,True])]
    data=['d','v','z']+([] if goal in ('mark','launch') else ['r'])
    def ok(t):
        for (k,r),v in zip(cases,t):
            if goal in ('mark','send','carry'):
                if v!=int((k==1 and r) if goal=='carry' else k==2 and (goal=='mark' or not r)):return False
            if goal=='launch':
                if k==3:
                    if v!=1:return False
                elif T['turn'][k][8*v+4]!=4 or v not in [4,1,2,3]:return False
            if goal=='actor':
                if r and k&1:
                    if v!=(1 if k==3 else 3):return False
                elif T['turn'][k][8*v+4]!=4 or v not in [4,1,2,3]:return False
        return True
    rows={tuple(i if i!=8 else 2*int(y) for k,y in cases):f for i,f in zip([1,2,4,8],data)}
    found=set(rows);L=[rows]
    assert not any(ok(w) for w in rows)
    for n in range(1,cap+1):
        out={}
        for a0 in range(n):
            for x,s in L[a0].items():
                for y,t in L[n-1-a0].items():
                    for op in ['other','turn','produce']:
                        w=tuple(T[op][k][8*i+j] for (k,_),i,j in zip(cases,x,y))
                        if w in found:continue
                        text=f'{op}({s},{t})'
                        if ok(w):
                            print(goal,'levels',list(map(len,L)),n,text,w)
                            return text
                        out[w]=text;found.add(w)
        L.append(out)
    print(goal,list(map(len,L)))
    raise ValueError(goal)

m=7
ps=list(partitions(m))
def fit(key,ps,ys):
    q=a.core(key,records=[0]*len(ys),targets=ys,probes=ps)['repair']
    assert a.runprog(key+'Decision',q['decoder'],q['record_ids'])==a.classes(ys)
    return q['probes']
def measure(bank,setup,refs,heads):
    # Test the uniform local proposal problem on actual local readings.
    lines=setup[:]
    rows=[(i,j) for i in range(m) for j in range(m+1)]
    for name,o in [('own',0),('prev',-1)]:
        lines+=['read '+name+' = '+arr(f'compare({heads[i+o]},{refs[j]})' for i,j in rows)]
    lines+=['refute covers(own,prev)','prove force(own,1,prev,"free")']
    R=a.lang('Sense'+bank,'\n'.join(lines))
    H=[2*p+q for p,q in zip(R['own'],R['prev'])]
    def h(i,j):return H[8*i+j]
    def panels():
        for i in range(m):
            for mask in range(1<<m):
                if mask>>i&1:yield [h(j,i+1 if mask>>j&1 else 0) for j in range(m)]
    P=list(panels())
    masks=[u for u in range(16) if all(sum(u>>v&1 for v in panel)==1 for panel in P)]
    assert masks==[4]
    O=[masks[0]>>x&1 for x in H]
    assert fit(bank+'Self',[R['own'],R['prev']],O)==[0,1]
    # Discover what a uniform nonroot forwarder can send. Require the unique
    # productive next offer, and a stable alarm with no productive escape.
    constraints=set()
    for part in ps:
        first=next((j for j,x in enumerate(part) if x!=0),m)
        for k in range(first+1):
            panel=tuple(h(j,k if part[j]==0 else 0) for j in range(m))
            constraints.add((panel,k%m,-1))
        if first<m:
            panel=tuple(h(j,first if part[j]==0 else first+1 if part[j]==part[first] else 0) for j in range(m))
            constraints.add((panel,-1,first))
    def correct(u):
        for panel,e,alarm in sorted(constraints):
            r=0
            for j,v in enumerate(panel):
                if ((j==0 or r) and v&1)!=(j==e):return False
                if (r and v==2)!=(j==alarm):return False
                r=(v==2) if j==0 else u>>(2*v+r)&1
        return True
    options=[u for u in range(256) if correct(u)]
    assert 16 in options and 48 not in options
    sparse=min(options,key=int.bit_count)
    assert [u for u in options if u.bit_count()==sparse.bit_count()]==[16]
    print(bank,'grant views',len(P),'one-hot masks',masks,'hot/alarm constraints',len(constraints),
        'forwarders',options,'minimum support',sparse)
    return options
def sub(expr,d,v,z,r='none'):
    return re.sub(r'\b[dvzr]\b',lambda m:dict(d=d,v=v,z=z,r=r)[m[0]],expr)
def local(bank,setup,refs,heads,K,expr):
    lines=setup[:]
    rows=[(i,j,k) for i in range(m) for j in range(m+1) for k in range(2)]
    vals=collections.defaultdict(list)
    for i,j,k in rows:
        d,v,z=heads[i],heads[i-1],refs[j]
        r=v if k else f'other({v},{v})'
        def value(name):return sub(expr[name],d,v,z,r)
        u=value('actor')
        for name in expr:vals[name].append(value(name))
        vals['new'].append(f'turn({u},{z})')
        for key,s,t in [('own',d,z),('prev',v,z),('arrive',d,r),('effective',u,z),
                        ('signal',v,value('send')),('identity',v,value('mark'))]:
            vals[key].append(f'compare({s},{t})')
    for key,col in vals.items():
        if key in [*expr,'new']:bp.audit(lines,key,col)
        else:lines.append('read '+key+' = '+arr(col))
    lines.append('read fired = '+arr(f'compare({u},{refs[j]})' for u,(_,j,_) in zip(vals['launch'],rows)))
    lines+=['read doubly = change(own,prev)','prove covers(fired,doubly)','prove force(fired,1,doubly,1)','read localSelf = other(own,change(own,prev))','read alarm = change(localSelf,arrive)',
            'read blocked = other(localSelf,alarm)','read wanted = change(arrive,prev)',
            'prove covers(localSelf,identity)','prove covers(blocked,signal)','prove covers(wanted,effective)',
            'prove force(alarm,1,effective,0)','prove force(localSelf,1,effective,0)',
            'prove force(prev,1,effective,"free")','refute covers(own,identity)','refute covers(prev,identity)',
            'refute covers(localSelf,signal)','prove derive([own,prev],identity)',
            'prove derive([own,prev,arrive],signal)','prove derive([localSelf,arrive],alarm)',
            'alarmExpr = derive([localSelf,arrive],alarm)']
    R=a.lang('Cell'+bank,'\n'.join(lines))
    for i,(j,k,y) in enumerate(rows):
        d,v,z=K[0]^K[j+1],K[0]^K[(j-1)%m+1],K[k]
        assert R['fired'][i]==(k==0)
        hot=y and k in [0,(j-1)%m+1]
        assert R['effective'][i]==hot and R['identity'][i]==(k==j+1)
        assert R['alarm'][i]==(y and k==j+1)
        assert R['signal'][i]==(not y and k==j+1)
        for key,val in [('carry',d*int(y and k==(j-1)%m+1)),('mark',d*R['identity'][i]),('send',d*R['signal'][i]),('new',K[j+1] if hot else z)]:
            assert bp.signatures(R,key)[i]==bp.sense(bank,val)
        assert bp.signatures(R,'actor')[i] in [bp.sense(bank,w) for w in [d,v,d^v,z]]
    for key,prep in [('signal',['own','prev','arrive']),('alarm',['identity','arrive']),('effective',['prev','arrive'])]:
        assert len(fit(bank+key,[R[p] for p in prep],R[key]))==len(prep)
    print(bank,'cell rows',len(rows),'alarm',R['alarmExpr']['expr'])


def sweep(bank,setup,refs,heads,expr,compact):
    # SSA for installed slots. Only bindings come from the partition.
    cases=ps if not compact else [tuple(0 if j<k else 1 for j in range(m)) for k in range(1,m+1)]
    lines=setup[:];memo={}
    def put(t):
        if t not in memo:
            key='slot'+str(len(memo));memo[t]=key;lines.append(key+' = '+t)
        return memo[t]
    output=collections.defaultdict(list);undo=set()
    for p in cases:
        Z=[refs[0]]*(max(p)+1);tape=[]
        def call(key,i,r='none'):return put(sub(expr[key],heads[i],heads[i-1],Z[p[i]],r))
        for i,j in enumerate(p):
            if i==0:r=heads[-1]
            elif not compact:
                r=call('mark',0)
                for k in range(1,i):r=call('send',k,r)
            z=Z[j];u=call('actor' if i else 'launch',i,r)
            output['hit'+str(i)].append(f'compare({u},{z})')
            if compact and 0<i<m-1:r=call('carry',i,r)
            Z[j]=put(f'turn({u},{z})');tape.append((u,j))
            if compact and i==0:r=call('mark',0)
        # read the final actual local grades, no record of intervening hits
        for i,j in enumerate(p):
            y=call('mark',i)
            output['self'+str(i)].append(f'compare({heads[i-1]},{y})')
        output['rootEnd'].append(f'compare({heads[-1]},{Z[0]})')
        for u,j in tape[::-1]:Z[j]=put(f'turn({u},{Z[j]})')
        undo.update(Z)
    size=len(lines)
    bp.audit(lines,'restore',sorted(undo))
    for name,col in output.items():lines.append('read '+name+' = '+arr(col))
    for j in range(1,m):lines.append(f'read pair{j} = change(self{j-1},self{j})')
    flag='pair1'
    for j in range(2,m):
        lines.append(f'read fold{j} = other({flag},pair{j})')
        flag=f'fold{j}'
    lines+=['read apart = '+arr(int(max(p)>0) for p in cases),
            'prove force(rootEnd,1,apart,0)','prove force(rootEnd,0,apart,1)',f'prove covers({flag},apart)',f'prove force({flag},1,apart,1)',f'prove force({flag},0,apart,0)',
            'refute covers(hit0,apart)','prove force(hit1,1,apart,"free")','refute covers(hit6,apart)']
    R=a.lang(('Short' if compact else 'Sweep')+bank,'\n'.join(lines))
    assert set(bp.signatures(R,'restore'))=={bp.sense(bank,a.cfg['roots'][bank][0])}
    counts=collections.Counter()
    for idx,p in enumerate(cases):
        k=next((j for j,x in enumerate(p) if x),m)
        counts[k]+=1
        assert [R['hit'+str(i)][idx] for i in range(m)]==[int(i<=k) for i in range(m)]
        assert [R['self'+str(i)][idx] for i in range(m)]==[int(i==k-1 or i==k) for i in range(m)]
        assert R[flag][idx]==(k<m) and R['rootEnd'][idx]==(k==m)
    if not compact:
        # Attainable terminal records including the late-split/common collision.
        def column(prefix,k):return [R[prefix+str(i)][k] for i in range(m)]
        obs=sorted(set((tuple(column('hit',k)),tuple(column('self',k)),R[flag][k]) for k in range(len(ps))))
        q=a.core(bank+'Last',records=a.classes(h for h,o,r in obs),targets=[r for h,o,r in obs],
            probes=[list(u) for u in zip(*(o for h,o,r in obs))])['repair']
        assert q['minimum']==1
        assert a.runprog(bank+'LastRead',q['decoder'],q['record_ids'])==a.classes(r for h,o,r in obs)
        fit0=fit(bank+'Alone',[list(u) for u in zip(*(o for h,o,r in obs))],[r for h,o,r in obs])
        print(bank,'hits repair',q['probes'],'alone',fit0)
    print(bank,'carry' if compact else 'chain',len(cases),'term classes',sorted(counts.items()),'SSA',size,
          'sites',len(undo),'bytes',len('\n'.join(lines))+1)
def main():
    previous['form']()
    doc={}
    for bank in 'EU':
        D,_,S,Z,H=bp.compile_bank(bank)
        opts=measure(bank,S,Z,H)
        expr={k:search(D['table'],k) for k in ('mark','send','actor','carry','launch')}
        local(bank,S,Z,H,D['clique'],expr)
        from orbit import orbit
        orbit(bank,S,Z,H,D["clique"],expr,sub)
        sweep(bank,S,Z,H,expr,True)
        sweep(bank,S,Z,H,expr,False)
        doc[bank]=dict(clique=D['clique'],expressions=expr,options=opts)
    assert doc['E']['expressions']==doc['U']['expressions']
    a.save('generated/install.json',doc);a.save('generated/parts.json',ps)
    a.save('evidence/core.json',a.corelog);a.save('evidence/native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
if __name__=='__main__':main()
