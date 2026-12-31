"""Current-shot receipts and positive panel native tests. The instrument is separate from the decoder."""
from excess import *
def main():
    C=json.loads(Path('data/excess.json').read_text())
    lists=subsets()
    Q=sorted(set(tuple(t) for v in C['cost'] for t in v['panel'])|{(1,2,52)})
    K=sorted(set(tuple(t) for v in C['cost'] for t in v['residual'][2]))
    N=[f'{a}{i}' for a in 'ab' for i in range(6)]+[f'{a}{i}' for a in 'ef' for i in range(14)]
    def pair(i,j):
        if i<12 and j<12:return dot(E[i%6],B[E[j%6]])*int(i//6==j//6)
        return int(min(i,j)>=12 and abs(i-j)==14)
    S=['model Active {',' port '+word(N),' compare = '+word(word(pair(i,j) for j in range(40)) for i in range(40)),'}','nil = other(a0,a0)']
    def profile(bank,v):return add([bank+str(j) for j in bits(v)])
    for bank in 'ab':
        done={v:bank+str(i) for i,v in enumerate(E)}
        for i in range(8):
            for a,b in combinations(list(done),2):
                if dot(a,B[b]) and a^b not in done:
                    done[a^b]=bank+'v'+str(a^b)
                    S.append(f'{done[a^b]} = produce({done[a]},{done[b]})')
        assert sorted(done)==pop()
        for a,v in done.items():S.append(f'{bank}pos{a} = {v}')
    S.append('unit = '+profile('a',B.index(63)))
    def difference(h,y):return f'other(turn({h},{y}),{y})'
    runs=[]
    def scenario(W,mode='full',disable=0):
        k='r'+str(len(runs));M=len(W);A=(1<<M)-1
        for i,v in enumerate(W):
            S.append(f'{k}a{i} = other(apos{v},e{i})')
            S.append(f'{k}b{i} = other(bpos{v},f{i})')
            S.append(f'{k}m{i} = turn({k}a{i},unit)')
            act=f'turn({k}b{i},{k}m{i})' if not disable>>i&1 else f'{k}m{i}'
            S.append(f'{k}h{i} = {act}')
        S.append(k+'h = '+add([k+'h'+str(i) for i in range(M)]))
        def read(name,z,V):
            S.append('case '+k+name+'c = '+word(V))
            S.append(f'read {k}{name} = compare({z},{k}{name}c)')
        for i in range(6):read(f'data{i}',profile('b',B.index(1<<i)),[k+'h'])
        for i in range(M):read(f'tag{i}',f'e{i}',[k+'h'])
        for j,(x,y,z) in enumerate(Q+K):
            p=k+'p'+str(j);X='bpos'+str(x);Y='bpos'+str(y)
            parts=[];d=[]
            for i in range(M):
                f=k+'h'+str(i);a=p+'a'+str(i);b=p+'b'+str(i)
                S.append(a+' = '+difference(f,X))
                S.append(b+' = '+('nil' if mode=='drop' else difference(a,Y)))
                parts.append(b);d.append(a)
            S.append(p+'d = '+add(d));S.append(p+'s = '+add(parts))
            V=p+'s'
            if j>=len(Q):
                S.append(p+'w = '+add([difference(profile('b',B.index(e)),V) for e in E]))
                S.append(p+'k = '+add([V]+[difference(a,p+'w') for a in d]))
                V=p+'k'
            read('q'+str(j),'bpos'+str(z),[V])
            if j==0:
                for i in range(M):read(f'used{i}',f'e{i}',[p+'d',p+'s'])
                read('wantX',X,[k+'h'+str(i) for i in range(M)])
                read('wantY',Y,[k+'h'+str(i) for i in range(M)])
        runs.append(dict(k=k,W=W,mode=mode,disable=disable))
    for W in lists:scenario(W)
    scenario(lists[2],'kernel',15)
    W=E+[1,1]
    scenario(W,'duplicate')
    scenario(W,'bothAbsent',192)
    scenario(lists[0],'drop')
    scenario(lists[1],'drift')
    path=Path('native/Active.obl')
    src='\n'.join(S)+'\n'
    if '--write' in sys.argv:path.write_text(src)
    assert src==path.read_text()
    R=run(S)
    for a in runs:
        W=a['W'];k=a['k'];m=len(W)
        current=[v for j,v in enumerate(W) if not (a['disable']>>j&1)]
        tag=pack(R[k+'tag'+str(i)][0] for i in range(m))
        u=pack(R[k+'data'+str(i)][0] for i in range(6))
        assert tag==((1<<m)-1)^a['disable'] and u==total(current)
        obs=[R[k+'q'+str(j)][0] for j in range(len(Q+K))]
        expect=[dot(B[z],fn(current,B[x],B[y])) for fn,L in [(mul,Q),(defect,K)] for x,y,z in L]
        assert obs==(expect if a['mode']!='drop' else [0]*len(obs))
        x,y=R[k+'wantX'],R[k+'wantY']
        ok=all(R[k+'used'+str(i)]==[p,p&q] for i,(p,q) in enumerate(zip(x,y)))
        a.update(unit=u,tag=tag,used=ok,bits=obs)
        assert ok==(a['mode']!='drop')
    assert runs[-3]['bits']==runs[-4]['bits'] and runs[-3]['tag']!=runs[-4]['tag']
    assert runs[-5]['unit']==63 and runs[-5]['tag']!=255
    for v in C['cost']:
        A=runs[:v['n']]
        for L,offset,probes in [(Q,0,v['panel']),(K,len(Q),v['residual'][2])]:
            signatures=[tuple(a['bits'][offset+L.index(tuple(t))] for t in probes) for a in A]
            assert not set(signatures[:2])&set(signatures[2:])
    print('Active',len(runs),'current shots',len(Q),'direct',len(K),'repeat',src.count('turn('),'turns')
    Path('data/active.json').write_text(json.dumps(dict(Q=Q,K=K,runs=runs),separators=(',',':'))+'\n')
if __name__=='__main__':main()
