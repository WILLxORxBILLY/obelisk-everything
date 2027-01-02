"""Compile a repeated value expression with no step index in its choice.
Compare to an independent ordered signed audit. No physical commit asserted."""
from bank import *
from gate import ports,names,J,run,emit,spell,vec,coords
def exercise(key,d):
    t=names(8);bank=d['bank'];z=ports(J,t,ROSTER[bank]);memo={}
    def put(expr):
        if expr not in memo:memo[expr]=emit(z,expr)
        return memo[expr]
    def op(f,a,b):return put(f'{f}({a},{b})')
    def cmp(a,b):return op('compare',a,b)
    def cat(a,b):return op('enact',a,b)
    def sgn(a):return put(f'enact({a},"sign")')
    def plus(a,b):return op('other',a,b)
    def turn(a,b):return op('turn',a,b)
    def pulse(a,b):return plus(turn(a,b),b)
    def ac(a,b,operation='produce',reverse=False):
        p,v,x=a;r,w,y=b;assert dot(x,y)
        if operation=='produce':return op(operation,p,r),cat(v,w),mul(x,y)
        return turn(p,r),cat(w,cat(cat(v,v),v)if reverse else v),mul(y,x,reverse)
    v=[(p,put(f'word("{spell(g)}")'),(g,s))for p,g,s in zip(t,ROSTER[bank],SIG)]
    orig=v.copy()
    for m in d['seq']:
        i,j=map(int,m);v[j]=ac(v[i],v[j],'turn')
    L=[v[i]for i in d['order']];L.append(reduce(ac,L))
    T=v[d['target']];idle=v[d['idle']]
    assert list(map(literal,[a[2]for a in L]))==d['actors']
    acts=[];wanted=[];defects=[];checked=[]
    def audit(p,w,x):
        checked.append((p,w,x))
    def same(p,u):
        defects.extend(plus(cmp(r,p),cmp(r,u))for r in t)
    for a in L:audit(*a)
    one=cmp(L[0][0],L[6][0])if dot(L[0][2],L[6][2])else cmp(L[0][0],L[1][0])
    assert any(dot(L[0][2],L[i][2])for i in [1,6])
    rep=None
    def body(x,probes):
        # Every arm sees the very same x. A positive displacement is first
        # filtered by a separating comparison and then by the ordinary hit.
        out=x;flags=[]
        for a,(reader,g)in zip(L,probes):
            i=a[0];val=pulse(i,pulse(reader,x))
            test=cmp(reader,x)
            if not g:
                val=plus(val,i);test=plus(test,one)
            flags.append(op('change',cmp(i,x),test))
            out=plus(out,pulse(val,x))
        return out,flags
    for e in d['tests']:
        if not e['good']:continue
        core=[];states=walk([a[2]for a in L],T[2],e['word'])
        for i,(m,b) in enumerate(e['guards']):
            if m.bit_count()==1:core.append((L[next(bits(m))][0],int(bool(b))))
            else:
                i0,l,wrong,cm,prod=e['rep'];assert i0==i
                m=next(a for a in range(128)if a.bit_count()==2 and all(
                    (a&(e['rows'][l]^e['rows'][u])).bit_count()%2 for u in wrong))
                j,k=bits(m)
                assert not dot(L[j][2],L[k][2]) and (d['H'][i]&m).bit_count()==1
                core.append((plus(L[j][0],L[k][0]),(e['rows'][l]&m).bit_count()%2))
                bank2=L.copy()
                for u,vv in prod:bank2.append(ac(bank2[u],bank2[vv]))
                paid=bank2[-1];audit(*paid)
                assert paid[2][0]==reduce(xor,(L[j][2][0]for j in bits(cm)))
                rep=e
        modes=[core]
        if e['rep']:
            i,l,wrong,_,_=e['rep']
            for a in ([paid,idle]if e['idleWorks']else [paid]):
                u=core.copy();u[i]=(a[0],dot(a[2],states[l]));modes.append(u)
        for probes in modes:
            x=T[0];r=T
            for l,i in enumerate(e['word']):
                x,flags=body(x,probes)
                acts+=flags;wanted.extend(int(j==i)for j in range(7))
                r=ac(L[i],r,'turn')
                same(x,r[0]);audit(x,r[1],r[2])
            assert r[2]==T[2];same(x,T[0]);defects.append(plus(sgn(r[1]),sgn(T[1])))
            for i in reversed(e['word']):r=ac(L[i],r,'turn',True)
            assert r[2]==T[2];audit(*r);same(r[0],T[0])
        # Deliberately reverse the cyclic order using forward commands only.
        r=T
        for i in reversed(e['word']):r=ac(L[i],r,'turn')
        same(r[0],T[0]);defects.append(plus(one,plus(sgn(r[1]),sgn(T[1]))))
    # Undo the preparation after retiring the derived terms.
    for m in reversed(d['seq']):
        i,j=map(int,m);v[j]=ac(v[i],v[j],'turn',True)
    for a,b in zip(v,orig):
        assert a[2]==b[2];audit(*a);same(a[0],b[0]);defects.append(plus(sgn(a[1]),sgn(b[1])))
    for name,col in [('moves',acts),('target',wanted),('err',defects)]:
        z.append('read '+name+' = '+vec(col))
    z+=['prove force(moves,0,target,0)','prove force(moves,1,target,1)',
        'prove force(other(err,err),0,err,0)']
    if rep:
        # Actual hot-cut fibre and the two-raw repair. Test all possible
        # single readers, including the actor. Alongside test a known collision.
        i,l,wrong,_,_=rep['rep'];r=T;xlist=[]
        for a in rep['word']:
            xlist.append(r[0]);r=ac(L[a],r,'turn')
        z.append('case hot = '+vec([xlist[u]for u in [l]+wrong]))
        z.append('read issue = '+vec([1]+[0]*len(wrong)))
        for j in range(7):
            z.append(f'read b{j} = compare({L[j][0]},hot)')
            z.append(f'refute covers(b{j},issue)')
        a,b=bits(rep['guards'][i][0])
        z.extend([f'prove force(b{a},{(rep["rows"][l]>>a)&1},issue,"free")',
              f'prove covers([b{a},b{b}],issue)'])
    result=run(z,'Mobile'+key)
    assert result['moves']==wanted and not any(result['err'])
    for p,w,(g,s) in checked:
        if p in t:assert g==ROSTER[bank][t.index(p)]
        else:assert result[p]['answers']==[B[g][r]for r in ROSTER[bank]]
        assert (result[w]['x'],result[w]['z'])==coords(g)and result[w]['sign']==s&1
    print(key,'feedback laps',len(acts)//49,'arm bits',len(acts),'zero discrepancies',len(defects),'signed checks',len(checked))

if __name__=='__main__':
    for k,d in json.load(open('banks.json')).items():exercise(k,d)
