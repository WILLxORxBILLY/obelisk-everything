"""Emit straight-line rooted return programs. The interpreter validates the word.
Role names, fault columns and challenge settings describe the harness only."""
from prices import *
from resident import vec,emit,combine,diff,extract,read,native,profile
from functools import lru_cache

def run(n,request=None,assignment=None):
    B,E,U=bank(n);I=inv(B);u=apply(I,(1<<n)-1)
    pol=lambda a,b:dot(apply(B,a),b)
    specs=json.loads(Path('prices.json').read_text())[n//2-3]['rows']
    tables=[{int(v):w for v,w in t.items()} for t in [specs[n//2-1]['window'][0],*specs[-1]['window'][:2]]]
    if assignment is not None:tables[0]=assignment
    # Normalize the public chart via data axes. Four different address banks have
    # identical header comparisons in pairs. Root/decoy distinction is operational.
    names=['v'+str(v)for v in E]+[s+str(i)for s in 'abcd' for i in range(n)]
    V=E+E+E+U+U
    z=['model Pulse {',' port '+vec(names),' compare = '+vec(vec(pol(a,b)for a in V)for b in V),'}','zero = other(v1,v1)']
    def expr(e):return emit(z,e)
    def turn(v,w):return expr(f'turn({v},{w})')
    def delta(v,w):return expr(diff(v,w))
    def plus(*terms):return expr(combine(terms))
    @lru_cache(None)
    def val(v):return expr(profile(v,E)) if v else 'zero'
    def invfeed(a):return plus(*(delta(val(v),a)for v in I))
    def bridge(v):return next(i for i in range(1,1<<n)if pol(i,v) and pol(i,u))
    def convert(bit,v):
        if not v:return 'zero'
        if v==u:return bit
        if not pol(v,u):bit=delta(val(bridge(v)),bit)
        return delta(val(v),bit)
    def mul(a,b):return delta(a,delta(val(bridge(u)),b))
    def encode(a,k):
        # For any odd primitive or zero, delta_u(delta_a(J^-1 e_i)) is its i-th bit times u.
        bit=[delta(val(u),delta(a,val(v)))for v in I]
        W=tables[k]
        terms=[convert(b,apply(I,W[e])) for b,e in zip(bit,E)]
        for v in U[:4]:
            i,j,h=[j for j,e in enumerate(E) if e&v]
            c=W[v]^add(W[e]for e in E if e&v)
            if c:terms.append(convert(mul(bit[i],mul(bit[j],bit[h])),apply(I,c)))
        return plus(*terms)
    @lru_cache(None)
    def expectation(r,k):return encode(r,k)
    zero='zero';rows=[];ans=[];sent=[];got=[];errors=[];base={};seals=[]
    def trial(F,name,k=0,feed=None):
        X,Y=(0,0) if name in ('zero','omit','noLaunch','silentOp') else (17,2)
        if request:F0,X,Y,Z=request
        if feed:Y=base['result']
        x=val(apply(I,X));y=invfeed(feed) if feed else val(apply(I,Y))
        S=('ab' if F==E else 'cd')
        if name=='relocate':S=S[::-1]
        roots=[s+str(i)for s in S for i in range(n)];t=roots.copy()
        packets=[];launch=[];rest=[];ref=[]
        for i,r in enumerate(roots[:n]):
            g=zero if name=='noLaunch' and i==0 else val(u)
            first=turn(g,r)
            m=plus(first,r);launch.append(plus(m,val(u)))
            active=delta(r,m)
            t[i]=turn(g,first);rest.append(plus(t[i],r))
            p=encode(active,k)
            # The signal is a difference of two versions of a dirty wire.
            dirt=val((i*13+29)%((1<<n)-1)+1)
            packets.append(plus(plus(dirt,p),dirt))
            ref.append(expectation(r,k))
        # A swap can hit both roots. Find one by examining the test fixture.
        H=[[dot(tables[k][a],d)for d in F]for a in F]
        ij=next(((i,j) for i,j in combinations(range(n),2)if H[i][j] and H[j][i]),(0,1))
        attacks=[]
        for i,p in enumerate(packets):
            j=i
            if name=='swap' and i in ij:j=ij[1] if i==ij[0] else ij[0]
            if i==0:
                if name=='omit':continue
                if name=='alias':j=1
                if name=='decoy':j=n
                if name in ('old','wrap','replay'):p=base['word']
                if name=='forge':p=expectation(roots[i],k)
            attacks.extend([(p,j)]*(3 if name=='extra' and i==0 else 1))
        for p,j in attacks:t[j]=turn(p,t[j])
        undo=list(reversed(attacks))
        if name=='early':
            for p,j in undo:t[j]=turn(p,t[j])
            undo=[]
        ds=[plus(t[i],roots[i])for i in range(n)]
        for p,j in undo:t[j]=turn(p,t[j])
        rest.extend(plus(a,b)for a,b in zip(t,roots))
        expected=[plus(a,b)for a,b in zip(ds,ref)]
        recovered=[delta(r,d)for r,d in zip(roots,ds)]
        payload=plus(*recovered)
        terms=[zero if name=='silentOp' and j==0 else delta(delta(r,x),y) for j,r in enumerate(recovered)]
        result=plus(*terms)
        if not request:
            # Same captured operands supply an optional one-bit test of the E/U type.
            seals.append(plus(*(delta(delta(r,val(I[0])),val(I[1]))for r in recovered)))
        sent.append(payload);ans.append(result);got.extend(ds)
        errors.append(launch+expected+rest)
        if name in ('honest','prior'):
            base.update(word=packets[0],result=product(F,X,Y))
        # The following meta-fields are proof variables. The gates use no such labels.
        rows.append(dict(frame='E'if F==E else 'U',trial=name,x=X,y=Y,setting=k,
                         valid=name in ('honest','zero','again','prior','silentOp'),
                         exactWord=name in ('honest','zero','again','prior'),
                         targets=[j for p,j in attacks],words=[tables[k][a]for a in F]))
        return result
    if request:
        trial(request[0],"honest")
    else:
      for F in E,U:
        a=trial(F,'honest')
        trial(F,'again',feed=a)
        for name in ('zero','noLaunch','omit','silentOp','swap','decoy','alias','early','replay','forge','extra','relocate'):
            trial(F,name)
        trial(F,'prior',1)
        trial(F,'old',2)
        trial(F,'wrap',1)
    read(z,'data',ans,B);read(z,'full',sent,B);read(z,'seen',got,B)
    z+=['read ones = '+vec([1]*len(rows))]
    def every(bits):
        if len(bits)==1:return bits[0]
        j=len(bits)//2
        return 'change('+every(bits[:j])+','+every(bits[j:])+')'
    flags=[]
    for i,col in enumerate(zip(*errors)):
        l='test'+str(i)
        read(z,l,list(col),B)
        cond=every([f'other(ones,{l}b{j})'for j in range(n)])
        z+=['read ok'+str(i)+' = '+cond];flags.append('ok'+str(i))
    annotated=lambda key:vec(int(row[key])for row in rows)
    exterior=('replay','forge','extra','relocate','wrap')
    z+=['read pass = '+every(flags),'read authentic = '+annotated('valid'),'read exact = '+annotated('exactWord'),
        'read admissible = '+vec(int(row['trial']not in exterior)for row in rows),
        'prove force(admissible,1,other(pass,authentic),0)','refute covers(pass,authentic)',
        'prove force(pass,1,authentic,"free")','prove force(authentic,1,exact,"free")']
    if request:
        # Expose only the admission and one scalar. Drop the logical annotations.
        z=z[:next(i for i,t in enumerate(z) if t.startswith("read authentic ="))]
        z+=['read scalar = compare('+profile(apply(I,request[3]),E)+',data)','read release = change(pass,scalar)']
        raw='\n'.join(z)+'\n'
        o=native(raw)
        assert o['pass']==[1] and extract(o,'data',n)==[product(*request[:3])]
        return o['release'][0],raw
    z+=['case chartcheck = '+vec(seals),'read typeU = compare('+val(I[2])+',chartcheck)']
    # val() may have declared a new axis expression. It precedes the case and is reusable.
    z+=['read supply = '+vec(int(r['frame']=='U')for r in rows),
        'read authorizedU = change(pass,typeU)','read authorizedE = change(pass,other(ones,typeU))',
        'prove force(pass,1,other(typeU,supply),0)']
    t='\n'.join(z)+'\n'
    save(f'Root{n}.obl',t)
    out=native(t)
    checks=[extract(out,'test'+str(i),n)for i in range(len(flags))]
    assert all(not any(r) for r in checks[2*n:])
    V=extract(out,'seen',n)
    for i,r in enumerate(rows):
        a=extract(out,'data',n)[i];b=extract(out,'full',n)[i]
        passed=out['pass'][i];d=[apply(B,v)for v in V[n*i:n*i+n]]
        F=E if r['frame']=='E'else U
        hits=[dot(w,v)for w,v in zip(d,F)]
        assert b==add(v for v,h in zip(F,hits)if h)
        assert a==product([v for v,h in zip(F,hits)if h],r['x'],r['y'])
        assert passed==(r['valid'] or r['trial'] in exterior),(r,passed)
        assert passed==(r['words']==d and r['trial']!='noLaunch')
        if passed:assert out['typeU'][i]==int(F==U)
        assert out['authorizedU'][i]==int(passed and F==U)
        assert out['authorizedE'][i]==int(passed and F==E)
        if passed:assert a==product(F,r['x'],r['y'])
        if r['trial']=='swap':assert all(hits)
        r.update(typeU=out["typeU"][i] if passed else None,delta=d,hits=hits,product=a,accepted=bool(passed))
    print(n,len(rows),'cases',len(z),'lines',t.count('turn('),'turn occurrences',len(t.encode()),'bytes')
    for r in rows[:len(rows)//2]:
        i=rows.index(r);s=rows[i+len(rows)//2]
        print(r['trial'],'accepted',int(r['accepted']),'all E/U hits',int(all(r['hits'])),int(all(s['hits'])),'products',r['product'],s['product'])
    return rows
if __name__=='__main__':
    save('cases.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
