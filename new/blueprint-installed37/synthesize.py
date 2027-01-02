"""Measure tables in original .obl, synthesize a station and run a reversible acquisition."""
from pathlib import Path
import os,sys,itertools,collections,json,re
here=Path(__file__).resolve().parent
os.environ.setdefault('DEST',str(here))
sys.path.insert(0,str(here.parent/'blueprint-obligation36'))
from partition import alphabet,partitions
from compiler import a,previous
arr=a.arr
N=7
def col(lines,key,vs):
    lines.append('case '+key+' = '+arr(vs))
def audit(lines,key,vs):
    col(lines,'list'+key,vs)
    for j in range(8):lines.append(f'read {key}{j} = compare(p{j},list{key})')
def signatures(data,key):
    return list(zip(*(data[key+str(j)] for j in range(8))))
def sense(bank,z):return tuple(a.B(u,z) for u in a.cfg['roots'][bank])
def triple(bank,K,names,setup):
    lines=setup[:]
    x,s,t,w=K[:4]
    lines+=['d = produce('+names[x]+','+names[t]+')','v = produce('+names[x]+','+names[s]+')']
    axes=[]
    for h,z in enumerate([w,s,t,x]):
        k=['d','v',names[z]]
        def term(mask):
            q=[v for j,v in enumerate(k) if mask>>j&1]
            return 'other(d,d)' if not q else q[0] if len(q)==1 else f'other({q[0]},{q[1]})' if len(q)==2 else f'other(other(d,v),{k[2]})'
        axes.append([term(i) for i in range(8)])
    audit(lines,'axis',sum(axes,[]))
    ops=['other','turn','produce']
    for op in ops:audit(lines,'raw'+op,[f'{op}({i},{j})' for ax in axes for i in ax for j in ax])
    col(lines,'source',[k[4] for k in axes])
    lines+=['read left = compare(d,source)','read right = compare(v,source)',
            'refute covers(left,right)','refute covers(right,left)','prove force(left,1,right,"free")']
    r=a.lang('Tables'+bank,'\n'.join(lines))
    A=signatures(r,'axis')
    assert r['left']==[0,0,1,1] and r['right']==[0,1,0,1]
    table={}
    for op in ops:
        U=signatures(r,'raw'+op)
        table[op]=[]
        for h in range(4):
            ax=A[h*8:(h+1)*8]
            assert len(set(ax))==8
            table[op].append([ax.index(f) for f in U[h*64:(h+1)*64]])
    return table

def derive(table):
    D=[{(i,)*4:n for i,n in zip([1,2,4],'dvz')}]
    seen=set(D[0])
    def act(op,u,v):return tuple(table[op][k][8*x+y] for k,(x,y) in enumerate(zip(u,v)))
    short=None
    for n in range(1,7):
        fresh={}
        for r in range(n):
            for u,w in D[r].items():
                for v,h in D[n-1-r].items():
                    for op in ['other','turn','produce']:
                        t=act(op,u,v)
                        if t in seen:continue
                        seen.add(t);fresh[t]=f'{op}({w},{h})'
                        if act('turn',t,(4,)*4)!=(4,7,4,5):continue
                        if short is None:short=(n,t,fresh[t])
                        if all(x in (1,2,3) for x in t):
                            print('Actor levels',list(map(len,D)),'unconstrained',short,'charged plane',n,t,fresh[t])
                            return fresh[t]
        D.append(fresh)
    raise ValueError()

def station(bank,setup,refs,K,expr,heads):
    lines=setup[:];rows=[(i,j) for i in range(N) for j in range(N+1)]
    col(lines,'z',refs)
    for h in range(N):lines.append(f'read e{h} = compare({heads[h]},z)')
    lines+=['refute covers(e0,e1)','prove force(e0,1,e1,"free")']
    readings=a.lang('Menu'+bank,'\n'.join(lines))
    P=[readings['e%d'%i] for i in range(N)]
    probes=[]
    for i in range(N):
        target=[int(j in (0,i+1)) for j in range(N+1)]
        fit=a.core(bank+'head'+str(i),records=[0]*(N+1),targets=target,probes=P)['repair']
        assert fit['minimum']==1 and fit['optimal_count']==1
        assert a.runprog(bank+'mask'+str(i),fit['decoder'],fit['record_ids'])==a.classes(target)
        h=fit['probes'][0];assert P[h]==target
        probes.append(heads[h])
    lines=setup[:]
    def apply(i,t):
        return re.sub(r'\b[dvz]\b',lambda m:dict(d=probes[i],v=probes[i-1],z=t)[m[0]],expr)
    actors=[apply(i,refs[j]) for i,j in rows]
    out=[f'turn({u},{refs[j]})' for u,(i,j) in zip(actors,rows)]
    audit(lines,'post',out);audit(lines,'actor',actors)
    for name,ls in [('hit',[f'compare({u},{refs[j]})' for u,(i,j) in zip(actors,rows)]),
                    ('age',[f'compare({probes[i]},{u})' for u,(i,j) in zip(actors,rows)]),
                    ('first',[int(j==0) for i,j in rows]),
                    ('gate',[f'compare({probes[i-1]},{refs[j]})' for i,j in rows])]:
        lines.append(f'read {name} = '+arr(ls))
    lines+=['read fresh = other(hit,change(hit,age))','prove covers(fresh,first)',
            'prove force(fresh,1,first,1)','prove force(fresh,0,first,0)',
            'prove covers(gate,hit)','refute covers(hit,first)','refute covers(age,first)',
            'prove derive([hit,age],first)','deriveFresh = derive([hit,age],first)']
    r=a.lang('Station'+bank,'\n'.join(lines))
    assert r['hit']==r['gate'] and r['fresh']==r['first']
    repair=a.core(bank+'receipt',records=r['hit'],targets=r['first'],probes=[r['age']])['repair']
    assert repair['minimum']==1 and a.runprog(bank+'receiptOut',repair['decoder'],repair['record_ids'])==a.classes(r['first'])
    sig=[sense(bank,z) for z in K]
    def matrix(lst):return [lst[k:k+8] for k in range(0,len(lst),8)]
    act=matrix([sig.index(v) for v in signatures(r,'post')])
    assert all(act[i][j]==(i+1 if j in [0,(i-1)%N+1] else j) for i,j in rows)
    hot=matrix(r['hit']);live=matrix(r['fresh'])
    bankRows=[tuple((hot[i][j],live[i][j]) for i in range(N)) for j in range(N+1)]
    quot=a.core(bank+'trace',records=live[0],targets=list(range(N+1)),actions=act)['memory']
    assert quot['states']==2 and 'collision' in quot['target']
    full=a.core(bank+'legal',records=a.classes(bankRows),targets=list(range(N+1)),actions=act)['memory']
    assert full['states']==8
    for j,f in enumerate(full['actions']):
        assert a.runprog(bank+'apply'+str(j),f,full['ids'])==[full['ids'][n] for n in act[j]]
    print(bank,'probes',probes,'admission quotient',full['states'],'fresh-only',quot['states'],'receipt',r['deriveFresh']['expr'])
    return apply,dict(action=act,hot=hot,fresh=live,bits=matrix(r['age']),quotient=full['ids'])
def compile_bank(bank):
    K,names,setup=alphabet(bank)
    tables=triple(bank,K,names,setup)
    expr=derive(tables)
    heads=[names[x] for x in K[1:]]
    K=[K[0]]+[K[0]^v for v in K[1:]]
    refs=[names[K[0]]]+[f'other({names[K[0]]},{w})' for w in heads]
    print(bank,'launch/tag grades',K,'charged heads',[x^K[0] for x in K[1:]],'setup products',len(setup)-4)
    apply,state=station(bank,setup,refs,K,expr,heads)
    return dict(station=state,clique=K,expr=expr,table=tables,setup=len(setup)-4),apply,setup,refs,heads

def weights(parts):
    # From any first contact there is a unique possibly agreeing continuation
    # at that block. Another block's every launch is an immediate witness.
    longest=[]
    for k in range(N):
        d=1
        while d<N and parts[(k+d)%N]==parts[k]:d+=1
        longest.append(0 if d==N else d+1)
    return longest
def count3(lines,flags,cases):
    # 7 one-bit events, 3-bit native sum. Drop carry out of the high lane.
    val=['nilFlag']*3
    lines.append('read nilFlag = other('+flags[0]+','+flags[0]+')')
    for k,v in enumerate(flags):
        for b in range(3):
            nxt=f'count{k}lane{b}';carry=f'carry{k}lane{b}'
            lines.append(f'read {nxt} = other({v},{val[b]})')
            if b<2:lines.append(f'read {carry} = change({v},{val[b]})')
            v=carry;val[b]=nxt
    for i,w in enumerate(val):
        lines.extend([f'read required{i} = '+arr((max(p)+1)>>i&1 for p in cases),
                      f'prove covers({w},required{i})',f'prove force({w},1,required{i},1)'])
    return val
def checkcount(r,lanes,cases):
    assert [sum(r[w][k]<<i for i,w in enumerate(lanes)) for k in range(len(cases))]==[max(p)+1 for p in cases]
def single(bank,cases):
    # z is p0 at first visit, p1 thereafter. The caller's expression never tests this.
    lines=a.model(bank);cols=[[] for i in range(7)];undo=[];memo={}
    def put(t):
        if t not in memo:
            key='expr'+str(len(memo));memo[t]=key;lines.append(key+' = '+t)
        return memo[t]
    for p in cases:
        Z=['p0']*(max(p)+1);log=[]
        for i,j in enumerate(p):
            t=Z[j];u=put('turn('+t+',p1)')
            cols[i].append(f'compare({u},{t})')
            Z[j]=put(f'turn({u},{t})');log.append((j,u))
        for j,u in reversed(log):Z[j]=put(f'turn({u},{Z[j]})')
        undo.extend(Z)
    audit(lines,'back',sorted(set(undo)))
    for i,C in enumerate(cols):lines.append(f'read f{i} = '+arr(C))
    flags=['f'+str(i) for i in range(7)]
    lanes=count3(lines,flags,cases)
    lines+=['read shared = '+arr(int(max(p)==0) for p in cases),
            'refute covers(f0,shared)','prove force(f1,1,shared,0)','prove derive('+arr(flags[1:])+',shared)']
    r=a.lang('Single'+bank,'\n'.join(lines))
    checkcount(r,lanes,cases)
    assert all(v==sense(bank,a.cfg['roots'][bank][0]) for v in signatures(r,'back'))
    assert all([int(x not in p[:i]) for p in cases for x in [p[i]]]==r[f] for i,f in enumerate(flags))
    print(bank,'single head and binary count for',len(cases),'partitions, native profile nodes',len(memo))
def sweep(bank,D,apply,setup,refs,heads):
    lines=setup[:];mem={}
    def put(term):
        if term not in mem:
            v='u'+str(len(mem));mem[term]=v
            lines.append(f'{v} = {term}')
        return mem[term]
    cases=list(partitions(N))
    assert len(cases)==877
    calls=[[] for i in range(N)];rev=[];cost=0
    for part in cases:
        slots=[refs[0]]*(max(part)+1)
        undo=[]
        for i,j in enumerate(part):
            z=slots[j]
            u=put(apply(i,z))
            calls[i].append((u,z))
            slots[j]=put(f'turn({u},{z})')
            undo.append((u,j))
        for u,j in reversed(undo):slots[j]=put(f'turn({u},{slots[j]})')
        cost+=len(slots);rev.extend(slots)
    audit(lines,'back',sorted(set(rev)))
    for i,rows in enumerate(calls):
        for k,seq in [('h',[f'compare({u},{z})' for u,z in rows]),
                      ('b',[f'compare({heads[i]},{u})' for u,z in rows])]:
            lines.append('read '+k+str(i)+' = '+arr(seq))
        lines.append(f'read f{i} = other(h{i},change(h{i},b{i}))')
    eq=[int(max(p)>0) for p in cases]
    lines.append('read split = '+arr(eq))
    old='f1'
    for i in range(2,N):
        lines.append(f'read or{i} = other(other({old},f{i}),change({old},f{i}))');old=f'or{i}'
    hits=arr('h'+str(i) for i in range(N));fs=arr('f'+str(i) for i in range(1,N))
    lines+=['prove covers('+old+',split)','prove force('+old+',0,split,0)','prove force('+old+',1,split,1)',
            'refute covers('+hits+',split)','prove derive('+fs+',split)']
    for i in range(1,N):lines.append('refute covers('+arr('f'+str(j) for j in range(1,N) if j!=i)+',split)')
    lanes=count3(lines,['f'+str(i) for i in range(N)],cases)
    out=a.lang('Sweep'+bank,'\n'.join(lines))
    checkcount(out,lanes,cases)
    assert all(v==sense(bank,D['clique'][0]) for v in signatures(out,'back'))
    assert out[old]==eq
    H=[out['h%d'%i] for i in range(N)]
    F=[out['f%d'%i] for i in range(N)]
    firsts=[tuple(int(x not in p[:i]) for i,x in enumerate(p)) for p in cases]
    assert list(zip(*F))==firsts
    records=a.classes(list(zip(*H)))
    # Core accepts 512 cases. Deduplicate exactly by each request's full input and output.
    select=list(dict.fromkeys(firsts))
    assert len(select)==64
    target=[eq[firsts.index(k)] for k in select]
    fit=a.core(bank+'sweep',records=[0]*len(select),targets=target,probes=list(map(list,zip(*select)))[1:])
    assert fit['repair']['minimum']==6
    decoded=a.runprog(bank+'sweepout',fit['repair']['decoder'],fit['repair']['record_ids'])
    assert [decoded[select.index(k)] for k in firsts]==eq
    reduced=list(dict.fromkeys(zip(records,eq)))
    assert 'collision' in a.core(bank+'blind',records=[i for i,j in reduced],targets=[j for i,j in reduced])['current']
    assert len(set(firsts))==64
    print(bank,'partitions',len(cases),'unique expressions',len(mem),'restored slots',cost,'distinct undo expressions',len(set(rev)),'first masks',len(set(firsts)))
    return [list(p) for p in cases]
def counter(bank,apply,setup,refs,heads):
    lines=setup[:]
    # Directly reusing a fixed head, a repeated silent offer, and a hidden mirror.
    z=refs[0];actor=apply(0,z)
    lines+=['firstAct = '+actor, f'y = turn(firstAct,{z})','againAct = '+apply(0,'y'),
            'stall = turn(againAct,y)',f'repeatFixed = turn({heads[0]},y)',
            'secondAct = '+apply(1,'y'),'freshAct = '+apply(1,z),
            'repeatAct = '+apply(1,'y')]
    col(lines,'arrivals',['y',z,'y','stall'])
    for i in range(2):lines.append(f'read a{i} = compare({heads[i]},arrivals)')
    lines+=['read observed = '+arr(f'compare({heads[1]},{u})' for u in ['secondAct','freshAct','repeatAct','secondAct']),
            'read origin = [0,1,1,0]','refute covers([a0,a1,observed],origin)',
            'refute force(observed,1,origin,0)','prove force(observed,1,origin,"free")']
    audit(lines,'revisit',['stall','repeatFixed','y'])
    r=a.lang('Controls'+bank,'\n'.join(lines))
    assert r['observed']==[1,0,1,1]
    assert signatures(r,'revisit')==[sense(bank,D) for D in (Kmap[bank][1],Kmap[bank][0],Kmap[bank][1])]
def main():
    previous['form']()
    doc={};counts=collections.Counter()
    for bank in 'EU':
        D,apply,setup,refs,heads=compile_bank(bank)
        Kmap[bank]=D['clique']
        ps=sweep(bank,D,apply,setup,refs,heads)
        single(bank,ps)
        counter(bank,apply,setup,refs,heads)
        doc[bank]=D
    assert doc['E']['station']==doc['U']['station'] and doc['E']['table']==doc['U']['table']
    assert doc['E']['expr']==doc['U']['expr']=='other(d,produce(z,other(v,turn(d,z))))'
    for p in ps:counts[max(weights(p))]+=1
    print('Sharp productive deadlines',dict(sorted(counts.items())))
    a.save('generated/install.json',doc)
    a.save('generated/partitions.json',[[p,weights(p)] for p in ps])
    a.save('evidence/core.json',a.corelog);a.save('evidence/native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
Kmap={}
if __name__=='__main__':main()

