"""Exhaust all partitions of (p,q) and all four-layer p/q menus, with runnable rules."""
from localrounds import *
states=[(t,k,f)for t,rows in json.load(open('relay.json')).items()for k,f in enumerate(rows)]
initial=[labels(None,t,k==0)for t,k,_ in states]
def observe(H,V,i,m):
    x,p,q,_=gather(H,V,i,'pq')
    return x,tuple((c,m[int(c in p)+2*int(c in q)])for c in sorted(set(p)|set(q))
                   if m[int(c in p)+2*int(c in q)]!='0')
def enc(q):return json.dumps(q,separators=(',',':'))
def refine(V,m):
    d={}
    W=[[d.setdefault(enc(observe(f['H'],v,i,m)),len(d))for i in P]for v,(_,_,f)in zip(V,states)]
    return W,d
def score(V,states=states):
    A=defaultdict(dict)
    for a,(v,(_,_,f))in enumerate(zip(V,states)):
        for i in P:
            for j in bits(f['H'][i]):A[v[i],v[j]][(i,j)==(f['src'],f['dst'])]=(a,i,j)
    return sorted(k for k,v in A.items()if True in v),[tuple(d[s]for s in [True,False])for d in A.values()if len(d)>1]
def fixed(m):
    V=initial;old=2;arr=[];first=None;witness=None
    for j in range(1,25):
        V,d=refine(V,m);g,u=score(V)
        arr.append([len(d),len(u)])
        if not u:
            first=j;break
        if old==len(d):
            witness=[]
            for a,i,h in u[0]:
                t,k,f=states[a]
                witness.append([t,k,i,h,V[a]])
            break
        old=len(d)
    assert witness or first
    return dict(depth=first,stats=arr,witness=witness)
P0='0101';Q0='0011';D0='0123';G0='0012'
def schedules(prefix,V,acc):
    if len(prefix)==4:
        if not score(V)[1]:acc.append(prefix)
        return
    for c,m in zip('pqD',(P0,Q0,D0)):
        schedules(prefix+c,refine(V,m)[0],acc)
def compile4(name,modes):
    V=initial;tables=[]
    for m in modes:
        V,d=refine(V,m);tables.append(d)
    grants,u=score(V)
    assert not u and len(grants)==118
    data=dict(modes=modes,books=tables,gate=grants)
    save(name+'.json',enc(data)+'\n')
    print(name,len(grants),'grants',list(map(len,tables)),'widths',[(len(d)-1).bit_length()for d in tables])
    return json.load(open(name+'.json'))
def play(t,program):
    G,e=setup(t);seq=[];grants={tuple(p)for p in program['gate']}
    for step in range(209):
        # Relabel anew. No round or service index in any response.
        p=[((2,4,5,7,8,1)[step%6]*j+(step*7)%9)%9 for j in P]
        H=gram([G[j]for j in p]);V=[int(step==0 and j in e)for j in p]
        for m,d in zip(program['modes'],program['books']):
            V=[d[enc(observe(H,V,i,m))]for i in P]
        (a,b),=[(p[i],p[j])for i in P for j in bits(H[i])if (V[i],V[j]) in grants]
        seq.append((a,b));G[b]=hot(G[a],G[b])
    W=[(f['src'],f['dst'])for u,_,f in states if u==t]
    assert seq==W+W[9:] and G==start(t)
def partitions(k='0'):
    if len(k)==4:yield k
    else:
        for i in range(int(max(k))+2):yield from partitions(k+str(i))
if __name__=='__main__':
    tests={m:fixed(m)for m in partitions()}
    assert len(tests)==15
    for m,d in tests.items():print(m,d['depth'],d['stats'][-1])
    assert {m:d['depth']for m,d in tests.items()if d['depth']}=={'0012':4,'0112':4,'0122':6,'0123':4}
    good=[];schedules('',initial,good)
    assert len(good)==39 and [g for g in good if 'D'not in g]==['qpqp','qpqq']
    save('alphabet.json',enc(dict(tests=tests,good=good))+'\n')
    print('39/81, single reply per layer',*[g for g in good if 'D'not in g])
    for name,modes in [('guard',[G0]*4),('alternate',[Q0,P0,Q0,P0])]:
        machine=compile4(name,modes)
        for t in D:play(t,machine)
        print('E & U, 209 choices per bank, both signed returns')
