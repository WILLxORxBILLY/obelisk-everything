"""Replay the installed bank from eight roots and the actual factor pair of 81."""
from synth import held,star,forward,installed,name
from compiler import reverse
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'residual'))
from carry import *
from programs import J,names,ports,run,emit,spell,vec,coords
algos={'bridge':held,'spokes':star,'forward':forward,'gate':installed}
def move(v,p):
    i,j,r=p
    if not dot(v[i],v[j]):return 0
    v[j]=mul(v[j],v[i],r)
    return 1
def sim(v,w):
    out=v.copy()
    for p in w:move(out,p)
    return out
def actual(bank):
    u=start(bank);a=[u[i]for i in port(bank)]
    X0=u[X];q=a[4];r=mul(inv(q),X0)
    init=(q,r)
    todo=deque([init]);seen={init:''};rows=[];gen=Counter();hits=Counter();squares=set()
    while todo:
        l,r=todo.popleft()
        assert not dot(l,r)
        for i,g in enumerate(a[:4]):
            v=[g,l,r];x=mul(l,r)
            b=dot(g,l);d=dot(g,r);label=str(b)+str(d)
            dst=v.copy()
            if b!=d:
                move(dst,(0,1 if b else 2,0))
                assert mul(*dst[1:])==mul(x,g)
                z=tuple(dst[1:])
                if z not in seen:
                    seen[z]=seen[l,r]+'ABCD'[i];todo.append(z)
            assert len(set([0,g[0],l[0],r[0],x[0],g[0]^l[0],g[0]^r[0],g[0]^x[0]]))==8
            gen[i,label]+=1; squares.add((label,tuple(C[m][m] for m,s in v)))
            def frame(u):
                return dict(roles=list(map(literal,u)),edges=[dot(u[a],u[b])for a,b in [(0,1),(0,2),(1,2)]],x=literal(mul(u[1],u[2])))
            row=dict(history=seen[l,r],actor='ABCD'[i],bits=label,initial=frame(v),wanted=frame(dst),modes={})
            for key,w in algos.items():
                live=v.copy();steps=[]
                for j,p in enumerate(w):
                    did=move(live,p)
                    err=sim(v,w[:j]+w[j+1:])!=dst
                    assert err==bool(did)
                    steps.append(dict(cmd=name(p),hit=did,**frame(live)))
                assert live==dst and sim(live,reverse(w))==v
                hits[key,label,sum(s['hit'] for s in steps)]+=1
                row['modes'][key]=steps
            rows.append(row)
    assert len(seen)==60 and len(rows)==240 and len(gen)==16
    for hist in WIDE:
        case,_=carry(bank,hist)
        for z in case['cuts']:
            assert any([z['l'],z['r']]==list(map(literal,t))for t in seen)
    assert squares=={('10',(0,b,1))for b in range(2)}|{('01',(0,1,b))for b in range(2)}|{(k,(0,b,1-b))for b in range(2) for k in ('11',)}|{('00',(0,1,b))for b in range(2)}
    print('comparison and square rows',sorted(squares))
    print(bank,'60 states, 240 offers, all triple grades independent, 256 root assignments, each deletion fails iff the omitted contact hits')
    print('offers by actor and row',sorted(gen.items()))
    print('modes, row, actual hits, multiplicity',sorted(hits.items()))
    return rows

def native(bank):
    z=ports(J,names(8),ROSTER[bank]);memo={}
    def put(s):
        if s not in memo:memo[s]=emit(z,s)
        return memo[s]
    cat=lambda a,b:put(f'enact({a},{b})')
    cmp=lambda a,b:put(f'compare({a},{b})')
    bit=lambda a:put(f'enact({a},"sign")')
    xor=lambda a,b:put(f'other({a},{b})')
    def times(u,v,r):
        if r:v=cat(cat(v,v),v)
        return cat(u,v)
    def add(u,v,op='produce'):
        return put(f'{op}({u[0]},{v[0]})'),cat(u[1],v[1]),mul(u[2],v[2])
    declared=[];expected=[];checked={};defects=[];hits=[]
    def advance(a,y,r=0):
        # The only grade update term is turn. A separate, unrolled signed
        # audit uses the predicted hit, verified in declared vs expected.
        h=dot(a[2],y[2]);declared.append(cmp(a[0],y[0]));expected.append(h)
        u=(put(f'turn({a[0]},{y[0]})'),times(y[1],a[1],r) if h else y[1],
           mul(y[2],a[2],r) if h else y[2])
        checked[u[:2]]=literal(u[2]);return u
    t=names(8);v=[(p,put(f'word("{spell(x)}")'),(x,s)) for p,x,s in zip(t,ROSTER[bank],SIG)]
    v.append(add(v[0],v[1]));v[-1]=add(v[-1],v[6],'other')
    for i,j in pin(bank)[1]:v[j]=advance(v[i],v[j])
    v.append(add(v[X],v[A]));a=[v[i]for i in port(bank)];q=a[4];x=v[X]
    pack=bridge([i[2]for i in a],x[2],mul(inv(q[2]),x[2]),0,True)
    for i in pack:x=advance(a[i],x)
    init=[q,x];rows=set();both=[];old=[]
    # All offers at all five cuts of a real four-hit prefix, from the original bank.
    for k in range(5):
        for g in a[:4]:
            b,d=[dot(g[2],leg[2])for leg in init]
            rows.add((b,d));ref=[g]+init
            if b!=d:ref[1 if b else 2]=advance(g,init[0 if b else 1])
            both.append(cmp(g[0],init[0][0]));old.append(cmp(g[0],init[1][0]))
            for key,w in algos.items():
                u=[g]+init
                for i,j,rev in w:u[j]=advance(u[i],u[j],rev)
                for l,r in zip(u,ref):
                    defects.append(xor(bit(l[1]),bit(r[1])))
                    defects.extend(xor(cmp(p,l[0]),cmp(p,r[0]))for p in t)
                    assert l[2]==r[2]
        if k<4:
            i=0 if dot(a[k][2],init[0][2])else 1
            init[i]=advance(a[k],init[i])
    assert len(rows)==4
    for label,vs in [('actual',declared),('expected',expected),('error',defects),('left',both),('right',old)]:z.append('read '+label+' = '+vec(vs))
    z+=['prove force(actual,0,expected,0)','prove force(actual,1,expected,1)',
        'prove force(other(error,error),0,error,0)','refute covers(left,right)','refute covers(right,left)']
    out=run(z,'Contact'+bank)
    assert out['actual']==expected and not any(out['error'])
    for (p,w),num in checked.items():
        assert out[p]['answers']==[B[abs(num)][v]for v in ROSTER[bank]]
        assert (out[w]['x'],out[w]['z'])==coords(abs(num))and out[w]['sign']==int(num<0)
    print(bank,'native steps',len(expected),'checked terms',len(checked),'zero differences',len(defects))

if __name__=='__main__':
    data={}
    for t in ROSTER:
        data[t]=actual(t);native(t)
    save('cases.json',json.dumps(data,separators=(',',':'))+'\n')
