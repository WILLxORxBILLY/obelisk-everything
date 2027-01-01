"""Join Correspondences 10's archived volume to the intrinsic square with actual roster tests."""
from native_cut import *
from loss import losses
def candidates():
    S=set(json.loads(Path('closure.json').read_text())['S'])
    W=span(S);D=204
    assert 96 in W and D not in W
    assert [x for x in W if all(B[i][x]==B[i][D] for i in W)]==[67]
    outside={u^D for u in W}
    ways=Counter()
    def charts(C):
        return [(u,u^140)for u in sorted(C) if u<u^140 and u^140 in C and B[u][D] and B[39][u] and B[103][u]]
    for i in sorted(outside):
        C=positive(S|{i})
        ways[len(C),len(charts(C))]+=1
        if i==D:assert not charts(C)
    assert ways=={(20,2):10,(15,0):5,(11,0):1}
    print('Additional seed in 204 + W, counts by (positive closure size, unordered anchored completions)',sorted(ways.items()))
    for roster,r in zip(bank(8)[1:],[8,11]):
        found=[]
        for k in range(3):
            for p in combinations(roster,k):
                if D in span(W|set(p)):
                    C=positive(S|set(p))
                    found.append([p,len(C),charts(C)])
        assert found==[[(r,128),36,[(32,172),(35,175),(43,167)]]]
        raw=[u for u in roster if B[u][3] and not B[u][39] and not B[u][64]]
        assert [u for u in raw if B[u][128]]==[r]
        print(roster,'one or two added values',found,'before final comparison',raw)
    assert all(B[1][i]==B[8][i] for i in W)
    assert all(B[2][i]==B[11][i] for i in W)
    assert B[128][1]==B[128][2]==0 and B[128][8]==B[128][11]==1
def bridge():
    taps=json.loads(Path('taps.json').read_text());bits=taps['bits']
    X=[x+64*bits[(i+1)%512]+128*bits[(i+3)%512]for i,x in enumerate(taps['X'])]
    losses(X)
    print("Distinct lifted inputs",len(set(X)))
    J,E,U=bank(8)
    names=lambda k:[k+str(j)for j in range(8)]
    z=ports(J,['start','aux']+names('e')+names('u'),(7,3)+E+U)
    z+=['zero = other(start,start)']
    put=lambda s:emit(z,s)
    plus=lambda *xs:put(combine(xs))
    def proj(v,*conditions):
        for w in conditions:
            if type(w)==tuple:v=plus(v,put(diff(v,w[0])))
            else:v=put(diff(v,w))
        return v
    def make(x,y):return put(f'produce({x},{y})')
    def turn(u,v):return put(f'turn({u},{v})')
    check=[];prices=[]
    for f,F in zip('eu',(E,U)):
        P=names(f)
        y=turn(P[5],'start');T=turn(P[5],'aux')
        a=make('aux',T)
        tests=[plus(t,proj('start',proj(a,t)))for t in ['aux',T]]
        v0=plus(*[proj(u,'start',y,*tests)for u in P])
        after=turn(v0,y)
        # The bridge itself reads y, after, and the two auxiliary endpoints, with the roster.
        # All its target inputs may instead be computed on the pending side.
        j0=len(z)
        v=make(y,after)
        t=plus(proj('aux',(y,)),proj(T,(y,)))
        bank1=[proj(u,y,a,v,(t,))for u in P]
        H=plus(*bank1)
        raw=[proj(u,t,(y,),(v,)) for u in P]
        bank2=[proj(u,H)for u in raw]
        R=plus(*bank2)
        d=plus(make(R,a),make(R,plus(t,a)))
        otherend=make(H,y)
        second=make(d,otherend)
        correction=make(second,a)
        base=plus(a,v);volume=plus(base,correction)
        prices.append({w:sum(line.count(w+'(')for line in z[j0:])for w in ['turn','other','produce']})
        pooled=plus(after,a,H,*raw)
        check.extend([a,v,t,H,R,d,otherend,second,correction,volume]+bank1+bank2)
        # The domain is explicitly paid replay data. The raw masks do not enter the proposal.
        expr={add(F[i] for i in range(8) if m>>i&1):combine(P[i] for i in range(8) if m>>i&1)for m in range(256)}
        assert len(expr)==256
        z+=['case panel'+f+' = '+vec(expr[x]for x in X)]
        for name,g in [('intrinsic',base),('fix',correction),('joined',volume),('pooled',pooled)]:
            z+=[f'read {name}{f} = compare({g},panel{f})']
        z+=[f'prove covers(pooled{f},joined{f})',f'prove force(pooled{f},1,joined{f},1)',f'prove covers(joined{f},other(intrinsic{f},fix{f}))',
            f'refute covers(intrinsic{f},joined{f})',f'prove force(intrinsic{f},1,joined{f},"free")',
            f'prove force(intrinsic{f},0,joined{f},"free")']
    # Inspect generated gate values in dual coordinates only after the computation.
    for i,u in enumerate(E):z.append('v'+str(u)+' = other(e'+str(i)+',zero)')
    read(z,'receipt',check,J)
    z+=['prove covers(joinede,joinedu)','prove force(joinede,1,joinedu,1)']
    q=store('Bridge',z)
    actual=extract(q,'receipt',8)
    expected=[]
    for F,r in [(E,8),(U,11)]:
        expected+=[32,64,3,128,r,43,167,140,172,204]+[u*(u==128) for u in F]+[u*(u==r) for u in F]
    assert actual==expected
    assert prices[0]==prices[1]
    for f in 'eu':
        assert q['pooled'+f]==q['joined'+f]==[B[204][x]for x in X]==[(51&x).bit_count()%2 for x in X]
        assert q['intrinsic'+f]==[B[96][x]for x in X]
        assert q['fix'+f]==[B[172][x]for x in X]
        assert q['joined'+f]==[a^b for a,b in zip(q['intrinsic'+f],q['fix'+f])]
    print('Bridge per bank, given 32 and retained endpoints, excluding reads and preparation',prices[0])
    print('Resident and product checks E',actual[:10],'U',actual[26:36])
    cells=Counter(zip(q['intrinsice'],q['joinede']))
    assert cells=={(0,0):118,(1,0):138,(0,1):138,(1,1):118}
    print('512 starts (intrinsic, archived)',sorted(cells.items()))
    save('bridge.json',json.dumps(dict(X=X,raw=q['intrinsice'],joined=q['joinede'],fix=q['fixe']),separators=(',',':'))+'\n')
if __name__=='__main__':candidates();bridge()
