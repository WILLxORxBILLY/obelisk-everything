"""A clock-free grade rule, unrolled for testing. Signed branch is an independent
fixed-word audit, compared against the rule at each cut. No physical write."""
from core import *
from gate import ports,names,J,run,emit,vec,spell,coords
def exercise(t,d):
    roots=names(8);z=ports(J,roots,ROSTER[t]);memo={}
    def put(s):
        if s not in memo:memo[s]=emit(z,s)
        return memo[s]
    def op(f,a,b):return put(f'{f}({a},{b})')
    xor=lambda a,b:op('other',a,b)
    cmp=lambda a,b:op('compare',a,b)
    cat=lambda a,b:op('enact',a,b)
    bit=lambda a:cat(a,'"sign"')
    turn=lambda a,b:op('turn',a,b)
    pulse=lambda a,b:xor(turn(a,b),b)
    checked=[];err=[];hits=[]
    def step(u,v,prod=False,rev=False):
        a,b,x=u;c,g,y=v
        assert dot(x,y)
        hits.append(cmp(a,c))
        if prod:q=op('produce',a,c),cat(b,g),mul(x,y)
        else:q=turn(a,c),cat(g,cat(cat(b,b),b)if rev else b),mul(y,x,rev)
        checked.append(q)
        return q
    v=[(p,put(f'word("{spell(g)}")'),(g,s))for p,g,s in zip(roots,ROSTER[t],SIG)]
    orig=v.copy()
    for m in d['seq']:
        i,j=map(int,m);v[j]=step(v[i],v[j])
    L=[v[i]for i in d['order']]
    L.append(reduce(lambda a,b:step(a,b,True),L))
    x,y=v[d['x']],v[d['y']]
    A=[a for a,b,c in L];H=d['H'];one=cmp(A[0],A[1])
    def same(a,b):err.extend(xor(cmp(p,a),cmp(p,b))for p in roots)
    def local(a,e):
        terms=[]
        for r,h in enumerate(d['rows']):
            k=d['W'][r-e];m=d['guards'][e][r]
            m=next(p for p in range(128)if p.bit_count()==2 and (p&H[k]).bit_count()==1 and all((p&(s^h)).bit_count()%2 for s in d["rows"]if s!=h and hit(s,k)) and not any(H[j]&p for j in bits(p)))
            i,j=bits(m)
            assert (H[k]&m).bit_count()==1 and not hit(H[i],j)
            assert all((m&(h^s)).bit_count()%2 for s in d['rows']if s!=h and hit(s,k))
            val=pulse(A[k],pulse(xor(A[i],A[j]),a))
            if not (h&m).bit_count()%2:val=xor(val,A[k])
            terms.append(pulse(val,a))
        return reduce(xor,terms)
    def tick(a,b):
        # At each committed cut the local candidate is hot. The shared
        # comparison gates its displacement directly, with opposite polarities.
        u=local(a,0);v=local(b,1)
        return xor(a,pulse(u,pulse(a,b))),xor(b,xor(v,pulse(v,pulse(b,a))))
    a,b=x[0],y[0];actual=[];wants=[];sx=x;sy=y
    pairs=[];fs=[]
    for c in d['cuts']:
        pairs.append((a,b));fs.append(c['d'])
        actual.append(cmp(a,b));wants.append(1-c['owner'])
        a,b=tick(a,b)
        if c['owner']:sy=step(L[c['k']],sy)
        else:sx=step(L[c['k']],sx)
        same(a,sx[0]);same(b,sy[0])
    for s,start in [(sx,x),(sy,y)]:
        same(s[0],start[0]);err.append(xor(bit(s[1]),bit(start[1])))
    for c in reversed(d['cuts']):
        if c['owner']:sy=step(L[c['k']],sy,rev=True)
        else:sx=step(L[c['k']],sx,rev=True)
    for s,start in [(sx,x),(sy,y)]:
        same(s[0],start[0]);err.append(xor(bit(s[1]),bit(start[1])))
    # Dirty single lap. A duplicate of a real write and its actual inverse.
    r=y
    for k in d['V']:r=step(L[k],r)
    same(y[0],r[0]);err.append(xor(one,xor(bit(r[1]),bit(y[1]))))
    actor=L[d['W'][0]];xx=step(actor,x)
    for rev in [False,True]:
        q=step(actor,xx,rev=rev);same(q[0],x[0])
        e=xor(bit(q[1]),bit(x[1]));err.append(e if rev else xor(one,e))
    for m in reversed(d['seq']):
        i,j=map(int,m);v[j]=step(v[i],v[j],rev=True)
    for s,start in zip(v,orig):
        same(s[0],start[0]);err.append(xor(bit(s[1]),bit(start[1])))
    for name,col in [('grant',actual),('want',wants),('err',err),('hot',hits)]:
        z.append('read '+name+' = '+vec(col))
    z+=['prove force(grant,0,want,0)','prove force(grant,1,want,1)',
        'prove force(other(err,err),0,err,0)','prove force(other(hot,hot),0,hot,1)']
    # Shared contact determines owner, insufficient for actor or future.
    z.append('read next = '+vec(actual[1:]+actual[:1]))
    z.append('refute covers(grant,next)')
    z.append('prove force(grant,1,next,"free")')
    z.append('case left = '+vec(a for a,b in pairs))
    z.append('case right = '+vec(b for a,b in pairs))
    for label in ['left','right']:
        for i in bits(d['raw']):z.append(f'read {label}{i} = compare({A[i]},{label})')
        p=vec(label+str(i)for i in bits(d['raw']))
        z.append(f'refute covers({p},want)')
    z.append('prove covers('+vec(label+str(i) for label in ['left','right'] for i in bits(d['raw']))+',next)')
    out=run(z,'Joint'+t)
    assert out['grant']==wants and not any(out['err']) and all(out['hot'])
    for a,w,(g,s)in checked:
        assert out[a]['answers']==[B[g][p]for p in ROSTER[t]]
        assert (out[w]['x'],out[w]['z'])==coords(g)and out[w]['sign']==s&1
    print(t,'49 coupled calls, 49 inverse calls,',len(hits),'hits,',len(err),'zero discrepancies,',len(z),'lines')
if __name__=='__main__':
    for t,d in json.load(open('pair.json')).items():exercise(t,d)
