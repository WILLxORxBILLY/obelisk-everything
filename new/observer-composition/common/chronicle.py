from schedule import *
def orders():
    def extend(v):
        if len(v)==5:yield tuple(linear(A,j)for j in v);return
        for j in range(1,31):
            if dot(j,j) and all(not dot(i,j) for i in v):yield from extend(v+[j])
    return list(extend([]))
def hit(w,t):
    i,x,r=t
    return pair(x,w[i])*pair(r,w[i])
tests=[(0,1,2),(1,2,7),(2,1,19),(3,1,21)]
def effect(w,x):
    for v in w:x=turn(v,x)
    return x
def check_order():
    words=orders()
    assert len(set(words))==720 and tuple(A) in words
    sats=[w for w in words if all(hit(w,t)for t in tests)]
    assert sats==[tuple(A)]
    assert all(effect(w,x)==effect(A,x) and effect(w[::-1],effect(A,x))==x for x in axes(10)for w in words)
    shape=[sum(pair(a,x)<<i for i,a in enumerate(A))for x in [1,2,7,19,21]]
    assert shape==[13,11,7,4,14]
    pools=[[v for v in range(31)if dot(v,v) and pair(linear(A,v),x)*pair(linear(A,v),z)]for i,x,z in tests]
    assert pools==[[1,8,22],[1,2,28],[4,13,22],[4,8,19]]
    records=[]
    for w in words:
        now=11;path=[now]
        for a in w:now=turn(a,now);path.append(now)
        records.append(dict(word=w,read=[hit(w,t)for t in tests],path=path))
    # Unobserved swap across different uses, permanently invisible in the
    # product-only terminal language.
    p=A.copy();p[0],p[1]=p[1],p[0]
    assert effect(p,11)==effect(A,11) and p!=A
    slots=Counter(tuple(r['read'])for r in records)
    print('Prescribed order, actual records',slots[(1,1,1,1)],'of',len(records))
    return dict(words=records,tests=tests,options=pools)
def check_clock(t):
    # Prefix controller with an absorbing refusal on wrong or extra commands.
    # Event equality includes the operands, operator and target. It is a
    # physical premise that the events stand for the actual transitions.
    word=t.ops
    assert word==word[::-1]
    def advance(i,event):
        return i+1 if i<len(word) and word[i]==event else len(word)+1
    from itertools import permutations
    i=0
    for event in word:
        assert advance(i,('absent',))==len(word)+1
        i=advance(i,event)
    assert i==len(word) and advance(i,word[-1])==i+1
    # Verify all placements of the two rosters under all 720 role orders.
    # Only the acquisition prefix is needed; detached part reads no dock.
    for f in [E,U]:
        for p in permutations(f):
            vals=prefix(t,t.ports(p,0),t.phases['Orientation'])
            assert vals[t.author]==32 and [vals[i]for i in t.F]==f
    return len(word)+2
def prefix(t,ports,n):
    s=[0]+ports+[0]*(t.width-t.boot)
    for op in t.ops[:n]:
        kind,i,u,*r=op
        if kind=='T':s[i]=turn(s[u],s[i])
        if kind=='X':s[i]^=s[u]
        if kind=='C':s[i]^=pair(s[u],s[r[0]])*s[r[1]]
    return s
def crosscheck():
    # User-visible numerical index holds all future contraction replies and
    # the nonunit comparison. Refused histories stop.
    rows=Counter()
    for f in (E,U):
        for x in range(64):
            z=member(f,x,63)
            label=(dot(z,1),dot(z,40))
            assert z==x
            rows[label]+=1
    assert set(rows.values())=={32}
    t=Tape().program()
    n=check_clock(t)
    out=check_order()
    out['states']=n
    out['probes']=list(rows.values())
    # Synchronized countermodels. A send never supplies authority to observe
    # a subsequent permission. The request 'read' returns a value or refuses.
    p=t.ports(U,1554)
    def outcome(port):
        r=t.simulate(port)['samples']
        return r['sealed'],r['later'],r['blank']
    first=outcome(p)
    assert first[0][0]==32 and first[1][6]==32
    copies=outcome(p.copy())
    assert copies==first and first[2]==[0]*8
    # A fresh compulsory request and a numerical lookup have different futures.
    reply=(first[1][6]//32)
    permission=[{'command':'read','enabled':True,'reply':reply},
                {'command':'read','enabled':False,'reply':'refuse'}]
    assert permission[0]['reply']!=permission[1]['reply']
    out['permission']=permission
    # Correlated controller alternatives: every pair can use a common version.
    menus=[{0,1},{1,2},{0,2}]
    assert all(v&w for v,w in product(menus,repeat=2)) and not set.intersection(*menus)
    # For identical marginal releases, two incompatible bank decoders.
    assert all(member(E,x,63)==member(U,x,63)==x for x in range(64))
    assert dot(member(E,1,2),4)==0 and dot(member(U,1,2),4)==1
    out['sameNumerical']=[member(E,36,63),member(U,36,63)]
    # Erase authority on an effectively silent call. The formal operand
    # changed no value. Equality of all final registers is then automatic.
    for x in range(64):assert turn(x,x)==x
    Path('order.json').write_text(json.dumps(out,separators=(',',':'),sort_keys=True)+'\n')
    print('Both banks at all permutations, common controller states',n,'private counts',list(rows.values()))
if __name__=='__main__':crosscheck()
