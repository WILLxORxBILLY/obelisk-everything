"""Test the stronger all-productive-pairs closure and its native signed image."""
from compiler import *
def literal(x):
    return ''.join('IXZJ'[(x>>i&1)+2*eta(x,1<<i)] for i in range(8))
def experiment(bank):
    x,y=a.cfg['roots'][bank][:2];assert a.B(x,y)
    # Native pair production ordered both ways and literal signed multiplication.
    s=a.model(bank)+[f'xx = word("{literal(x)}")',f'yy = word("{literal(y)}")',
       'r = produce(p0,p1)','s = produce(p1,p0)','left = produce(s,p1)','right = produce(p1,r)',
       'xy = enact(xx,yy)','yx = enact(yy,xx)','l = enact(yx,yy)','rgt = enact(yy,xy)',
       'xxs = enact(xx,xx)','yys = enact(yy,yy)',
       'case refs = [left,right, p0]','read g = compare(p1,refs)',
       'read positive = [compare(p0,p1),compare(p1,p0),compare(s,p1),compare(p1,r)]',
       'read hit = [compare(left,right),compare(p0,p0)]',
       'read site = [0,1]','read launch = [enact(xy,"sign"),enact(yx,"sign")]',
       'read final = [enact(l,"sign"),enact(rgt,"sign")]',
       'read route = [compare(p0,s),compare(p0,p1)]',
       'refute covers(hit,site)','refute covers(final,site)','prove covers(launch,site)',
       'prove force(hit,0,site,"free")','prove force(final,0,site,"free")']
    # Fully determined first 12 hot live commands in either execution.
    vals=[['xy','xx'],['xy','xx','xx']];calls='AL LA AL LA AL LA AR RA AR RA AR RA'.split()
    visible=[[],[]]
    for j,c in enumerate(calls):
        for i,V in enumerate(vals):
            u,v=[0 if k=='A' else 1 if not i or k=='L' else 2 for k in c]
            node=f'w{i}j{j}'
            s+=[f'{node} = enact({V[u]},{V[v]})']
            visible[i].append([V[u],V[v],node]);V[v]=node
    for i,V in enumerate(vals):s.append(f'read final{i} = '+arr(f'enact({v},"sign")' for v in [V[0],V[1],V[-1]]))
    s+=['read returned = other(final0,final1)','read slot = [0,1,1]','refute covers(returned,slot)']
    r=a.lang('Creation'+bank,'\n'.join(s))
    assert r['xxs']==r['yys'] and r['xxs']['phase']==2
    assert r['g']==[1]*3 and r['positive']==[1]*4 and r['hit']==[0,0]
    assert r['l']==r['rgt']==r['xx'] and r['returned']==[0]*3
    for t,u in zip(*visible):
        assert [r[i] for i in t]==[r[i] for i in u]
        assert int(r[t[0]]['x'][::-1],2)!=int(r[t[1]]['x'][::-1],2)
    for V in vals:assert r[V[0]]==r['xy'] and all(r[v]==r['xx'] for v in V[1:])
    # One full joint chart at the selected named terminals cannot identify their derivation.
    readings=[r['hit'],r['final']]
    h=a.core(bank+'formation',records=list(zip(*readings)),targets=r['site'],probes=[r['launch']])
    assert h['current']['collision']==[0,1] and h['repair']['minimum']==1
    print(bank,'positive derivations',r['positive'],'internal signs',r['launch'],'same final signed word',r['l'],'12 signed replies checked')
def closed(n):
    counts=[0,1]
    for i in range(2,n+1):counts.append(sum(counts[j]*counts[i-j] for j in range(1,i)) if i%4 else 0)
    # Independent direct DP enumerates legal tree multiplicities by (grade,sign).
    for bank in 'EU':
        x,y=a.cfg['roots'][bank][:2];d={}
        for i in range(1,n+1):
            for start,root in enumerate([x,y]):
                q=Counter()
                if i==1:q[root,0]+=1
                for j in range(1,i):
                    for (l,f),c in d[start,j].items():
                        for (r,g),e in d[(start+j)%2,i-j].items():
                            if a.B(l,r):q[l^r,f^g^eta(l,r)]+=c*e
                assert sum(q.values())==counts[i] and len(q)<=1
                d[start,i]=q
    print('raw legal bracketings n=1..15',counts[1:16],'n=127 bits',(counts[127]-1).bit_length())
    a.save('generated/formation.json',counts)
if __name__=='__main__':
    for tag in 'EU':experiment(tag)
    closed(128)
    a.save('evidence/formation-core.json',a.corelog);a.save('evidence/formation-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
