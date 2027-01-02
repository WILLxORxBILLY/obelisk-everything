import itertools
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
st={'a':(1,0),'b':(0,1),'c':(2,0),'d':(0,2),'e':(3,0)}; txt={'a':'XI','b':'ZI','c':'IX','d':'IZ','e':'XX'}; par=lambda v:bin(v).count('1')&1
mul=lambda p,q:(p[0]^q[0],p[1]^q[1],p[2]^q[2]^par(p[1]&q[0])); val=lambda t:(*st[t],0) if isinstance(t,str) else mul(val(t[0]),val(t[1])); oth=lambda p,q:par(p[0]&q[1])^par(p[1]&q[0]); tw=lambda t:(t[1],t[0]); sh=lambda t:t if isinstance(t,str) else f'[{sh(t[0])}, {sh(t[1])}]'
D0=list('abcde'); D1=[(x,y) for x in D0 for y in D0 if oth(val(x),val(y))]; al=D0+D1; D2=[(x,y) for x in al for y in al if oth(val(x),val(y)) and (x in D1 or y in D1)]; found=[]
print(len(D1),len(D2)); 
for q in D1:
    Q2=[t for t in D1+D2 if t not in (q,tw(q)) and val(t)[:2]==val(q)[:2]]
    if not Q2: continue
    for p,r_,s_ in itertools.product(al,al,al):
        if len({p,r_,s_})==3 and not {p,r_,s_}&{q,tw(q)} and all(oth(val(x),val(y)) for x,y in ((p,q),(q,r_),(r_,s_),(s_,p))): found.append((q,p,r_,s_,Q2))
print('rings',len(found),sorted({sh(f[0]) for f in found})); take=[]
if not found:                                                     # then q of depth 2, with another thing of the same meaning
    for q in D2:
        for q2 in D1+D2:
            if q2 in (q,tw(q)) or val(q2)[:2]!=val(q)[:2] or q2[0] in (q[0],q[1]) : continue
            c=[(p,r_,s_) for p,r_,s_ in itertools.product(al,al,al) if len({p,r_,s_})==3 and all(oth(val(x),val(y)) for x,y in ((p,q),(q,r_),(r_,s_),(s_,p)))]
            if c: take.append((q,*c[len(c)//2],[q2])); break
        if len(take)>=40: break
    take=take[::max(1,len(take)//4)][:4]
else: take=found[::max(1,len(found)//4)][:4]
assert len(take)==4,len(take)
L=['# Step 342. Two linked pairs as signed words, with e = a + c. A ring of four links between p, q, r, s. If the two links at q meet in the same thing q, then to turn q inside changes nothing: the sign of the ring is the four orders, and squares. If one link has another thing q2 of the same meaning in place of q, the sign turns with q inside. So that ring has one comparing more in it: q with q2.','model Two {\n  port [a, b, c, d]\n  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]\n}\nread nil = [0]']+[f'word w{k} = word("{v}")' for k,v in txt.items()]; name={}; n=0
def put(t):
    if isinstance(t,str): return 'w'+t
    if t not in name: a,b=put(t[0]),put(t[1]); name[t]=f'm{len(name)+1}'; L.append(f'{name[t]} = enact({a}, {b})')
    return name[t]
for q,p,r_,s_,Q2 in take:
    q2=Q2[0]
    for kind,qq in (('the same thing',None),('another thing',q2)):
        sg=[]
        for Qx,w in ((q,'as it is'),(tw(q),'turned inside')):
            ring=[(p,Qx),((Qx if qq is None else qq),r_),(r_,s_),(s_,p)]; v=(0,0,0)
            for t in ring: assert oth(val(t[0]),val(t[1])); v=mul(v,val(t))
            assert v[:2]==(0,0); n+=1; A,B_,C,D=[put(t) for t in ring]; L+=[f'# p = {sh(p)}, q = {sh(q)}, r = {sh(r_)}, s = {sh(s_)}; '+(f'q2 = {sh(q2)}; ' if qq else '')+f'{kind} at q; q {w}',f'x{n} = enact({A}, {B_})',f'y{n} = enact({C}, {D})',f'read r{n} = [enact(enact(x{n}, y{n}), "sign")]',f'prove force(nil, 0, r{n}, {v[2]})']; sg.append(v[2])
        assert (sg[0]==sg[1])==(qq is None)
open(G+'keep338/obl/s342_same_place.obl','w').write('\n'.join(L)+'\n'); print('judgments',n,[(sh(t[0]),sh(t[4][0])) for t in take])
