"""Replay expanded policies on physical slots and compile constant-time transitions."""
from world import *
from struct import pack
motion=[[ (T(a,x),B(a,x)&coc(a,x)) for x in V] for a in E]
def parse(name):
    trees={}; data={};labels={}
    for line in (D/(name+'.txt')).read_text().splitlines():
        f,r,p,*args=line.split()
        v=tuple(map(int,args[:10]))
        if len(args)>10:trees[int(f)]=json.loads(args[10])
        data[int(f)]=(int(r),list(map(int,p)),v)
        labels[v]=int(f)
    assert len(data)==len(labels) and labels[start]==0
    return data,trees,labels
def check(name,write=False):
    data,trees,labels=parse(name)
    totals=Counter(); matrix={}; posts=Counter()
    codes=bytearray();ends=bytearray();entries=bytearray()
    index={f:i for i,f in enumerate(data)}
    allnodes=0
    for f,(r,p,v) in data.items():
        assert sorted(p)==list(range(8))
        perm=[sum(E[p[i]] for i in range(8) if x>>i&1) for x in V]
        assert tuple(sorted(perm[x] for x in data[r][2]))==v
        cap=5+(f==0); endpoints=Counter()
        cost=Counter();masks=set()
        def walk(tree,frame,s,h,basis,t,b,post):
            nonlocal allnodes
            assert s and t<=cap and b<=19
            allnodes+=1
            pos=len(codes)//4
            if tree is None:
                assert s.bit_count()==1 and len(h)==16 and len(basis)==4
                g=L[s.bit_length()-1]
                assert g==h-{0}
                # For each possible incoming sign vector these 16 bit patterns
                # are just XOR-translated by the four entry slot signs.
                decoder={sum((A[x][i]//2^z)<<j for j,(x,z) in enumerate(basis)):i for i in G[g]}
                assert len(decoder)==16 and s not in masks
                masks.add(s)
                order=sorted(range(10),key=lambda k:frame[k][0])
                dest=labels[tuple(frame[k][0] for k in order)]
                assert dest>0
                endpoints[dest]+=1;cost[b,t]+=16;posts[post]+=16
                if write:
                    codes.extend(pack('<I',(len(ends)//44)<<8))
                    ends.extend(pack('<H10B16H',index[dest],*(k+16*frame[k][1] for k in order),*(decoder[j] for j in range(16))))
                return
            x=tree[0]
            if x<0:
                a=p[-x-1];assert len(tree)==2
                if write:codes.extend(pack('<I',32+a))
                step=motion[a]
                nxt=[(step[u][0],z^step[u][1]) for u,z in frame]
                walk(tree[1],nxt,s,h,basis,t+1,b,post+(len(h)==16))
            else:
                u=perm[x]
                assert u not in h and len(tree)==3
                k=[g for g,z in frame].index(u)
                yes=s&hits[u];assert yes
                if write:codes.extend(bytes(4))
                if s!=yes:walk(tree[1],frame,s^yes,h,basis,t,b+1,post)
                else:assert tree[1] is None
                if write:codes[4*pos:4*pos+4]=pack('<I',((len(codes)//4-pos)<<8)+k+1)
                walk(tree[2],frame,yes,grow(h,u),basis+[(u,frame[k][1])],t,b+1,post)
        if write:entries.extend(pack('<I',len(codes)//4))
        walk(trees[r],[(x,0) for x in v],allS,empty,[],0,0,0)
        assert len(masks)==270 and cost[19,cap]==16 and sum(b*n for (b,t),n in cost.items())==49680
        matrix[f]=dict(sorted(endpoints.items()))
        totals[sum(n*t for (_,t),n in cost.items())]+=1
        if f==0:print('cold',sum(n*t for (_,t),n in cost.items()),'turns')
    reachable={0}
    while True:
        s=reachable.union(*(matrix[i] for i in reachable))
        if s==reachable:break
        reachable=s
    print(name,len(trees),'templates',len(data),'charts',4320*len(data),'cases',allnodes,'nodes',len(reachable),'reachable incl cold')
    print('post',sorted(posts.items()),'turn totals',sorted(totals.items()))
    if write:
        save('matrix.json',matrix)
        print('bytes',len(entries),len(codes),len(ends))
        (D/'run.bin').write_bytes(pack('<III',len(entries),len(codes),len(ends))+entries+codes+ends)
        (D/'bank.bin').write_bytes(b''.join(A.get(i,bytes(4320)) for i in V))
if __name__=='__main__':
    check('small',True)
    check('full')
