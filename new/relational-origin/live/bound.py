"""Native checks of the eight-row lowering, and separately of conditional Graph snapshots."""
from model import *
from native_mark import ports,vec,emit,combine
from resident import native
import subprocess,os
def run(z,name=None):
    s='\n'.join(z)+'\n'
    if name:save(name+'.obl',s)
    return native(s)
def names(n):return ['r'+str(i)for i in range(n)]
def rows(X):
    return [sum(B[a][b]<<j for j,b in enumerate(X))for a in X]
def lower(f,w,short=False,name=None):
    _,t,h,path,final,j,prep,O,r=f
    log,rr,obs,seen=exercise(f,w,short)
    cut=len(fast[t]if short else launch(t,h))
    d=packing(f,log)[0]if not short else next((i for i in [8]+bits(log[cut-1][5]) if all(row[5]>>i&1 for row in log[cut-1:len(log)-cut])),None)
    assert d is not None
    reg=names(8);P=R[t]
    z=ports(J,reg,P)
    put=lambda s:emit(z,s)
    k=0;hole=8;checks=[];reads=[];expected=[];status=[];cuts=[];trace=[];steps=0
    def cell(i):
        assert i!=hole
        return hole if i==8 else i
    def get(i):
        if i!=hole:return reg[cell(i)]
        assert k>>i&1
        return put(combine(reg[cell(l)]for l in bits(k)if l!=i))
    def eq(a,b):
        checks.append(put('other('+a+','+b+')'))
    for n,(p,i,l,h2,X,k2,delta,v)in enumerate(log):
        if d!=8 and n in (cut,len(log)-cut):
            reg[d]=get(hole)
            hole=d if hole==8 else 8
        a,b=get(i),get(l)
        reads.append(put(f'compare({a},{b})'));expected.append(h2)
        if p in ('open','close'):
            u=put(f'produce({a},{b})')
            if p=='open':k=k2
            eq(u,get(8))
            k=k2
        else:
            op='other' if 'fuse'in p else 'turn'
            u=put(f'{op}({a},{b})')
            if l!=hole:reg[cell(l)]=u
            k=tick(k,i,l) if p!='miss' else k
            assert k==k2
            if l==hole:eq(u,get(l))
            if p=='test':
                steps+=1
                if steps in (2,6):
                    for ix in rr:cuts.append(put(f'compare({get(ix)},{get(l)})'))
            if p in ('test','miss'):trace.append(u)
        assert k==k2
        for a0,y in enumerate(X):status.append((get(a0),[B[x][y]for x in P]))
    for u,v in zip(reg,names(8)):eq(u,v)
    z+=['read contacts = '+vec(reads),'read requested = '+vec(expected),
        'read cuts = '+vec(cuts),'case alarms = '+vec(checks)]
    for ix,v in enumerate(names(8)):
        z+=['read residual'+str(ix)+' = compare('+v+',alarms)']
    z+=['prove force(contacts,1,requested,1)','prove force(contacts,0,requested,0)',
        'prove covers(contacts,requested)','refute covers(other(contacts,contacts),requested)']
    for ix in range(8):z+=[f'prove force(other(residual{ix},residual{ix}),0,residual{ix},0)']
    a=run(z,name)
    assert a['contacts']==expected and a['cuts']==obs
    assert all(not any(a['residual'+str(ix)]) for ix in range(8))
    for u,x in status:
        if u in names(8):assert x==[B[b][P[names(8).index(u)]]for b in P]
        else:assert a[u]['answers']==x
    assert [a[u]['answers']for u in trace]==[[B[b][v]for b in P]for v in seen[1:]]
    return len(reads),len(status)
def mirror(f,name=None):
    # Conditional on a supplied 9-port model. Graph results are never cast to model Space.
    _,t,h,path,final,j,prep,O,r=f
    X0=R[t]+[h]
    z=ports(J,names(9),X0)
    check={};raw=[];want=[];values=[];miss=0;cuts=[];old=[];OO=[];sig=[];alt=[]
    put=lambda s:emit(z,s)
    P=names(9);X=X0[:];M=names(9);g='compare'
    def step(i,l,must):
        nonlocal g,miss
        actual=B[X[i]][X[l]]
        assert actual==must
        values.append(put(f'compare({M[i]},{M[l]})'));want.append(actual)
        raw.append(put(f'compare({P[i]},{P[l]})'));old.append(B[X0[i]][X0[l]])
        if actual!=old[-1]:miss+=1
        g=put(f'turn({P[i]},{P[l]},{g})')
        M[l]=put(f'turn({M[i]},{M[l]})')
        X[l]^=X[i]*actual
        check[g]=rows(X)
    for i,l in path:step(i,l,1)
    assert X==final
    actors=[X.index(x)for x in O]
    if prep:step(X.index(prep),j,1)
    before=X[:]
    rr=readers(X,j,O)
    for w in strict:
        sig.append(sign(w))
        calls=[];ab=[]
        for n,c in enumerate(w[:4]+(4,)+w[4:]):
            step(actors[c],j,int(c!=4))
            if n in (1,6):
                for i in rr:calls.append(put(f'compare({M[i]},{M[j]})'))
                i,l=actors[:2]
                step(i,l,1)
                ab.append(put(f'compare({M[l]},{M[j]})'))
                step(i,l,1)
        assert X==before
        cuts.append(put(combine(calls)))
        alt.append(put(combine(ab)))
    if prep:step(X.index(prep),j,1)
    for i,l in reversed(path):step(i,l,1)
    assert X==X0
    z+=['read staticRow = '+vec(raw),'read currentRow = '+vec(values),
        'read changed = other(staticRow,currentRow)','read fixedPay = '+vec(cuts),
        'read pairPay = '+vec(alt),'read declared = '+vec(sig),
        'prove force(fixedPay,1,declared,1)','prove force(fixedPay,0,declared,0)',
        'prove force(pairPay,0,declared,0)','prove force(pairPay,1,declared,1)',
        ('refute' if miss else 'prove')+' covers(other(changed,changed),changed)']
    ans=run(z,name)
    assert ans['fixedPay']==ans['pairPay']==sig
    assert ans['currentRow']==want and ans['staticRow']==old and sum(ans['changed'])==miss
    assert all(ans[k]['adjacency']==x for k,x in check.items())
    return len(check),miss
def negative():
    z=ports(J,names(8),E)
    s='\n'.join(z+['fusion = other(r5,r6)','bad = turn(fusion,r7,compare)'])+'\n'
    save('NoCast.obl',s)
    r=subprocess.run([os.environ['B'],'run','NoCast.obl'],capture_output=True,text=True)
    assert r.returncode==2 and 'cannot implicitly cast Profile to Port' in r.stderr
    print('Rejected',r.stderr.strip())
    z=ports(J,names(8),E)
    z+=['child = produce(r4,r5)','tip = turn(r6,child)','mobile = other(r4,tip)',
        'still = turn(r4,tip)','nothing = produce(r4,tip)','direct = other(r5,r6)',
        'falseAxis = other(direct,other(r0,other(r3,r2)))','axis = turn(r2,mobile)',
        'case inputs = [mobile,direct,still,nothing,axis,falseAxis]',
        'read sep = compare(r7,inputs)','case worlds = [axis,axis,falseAxis,still]',
        'read byrow = compare(r7,worlds)','read delivered = [1,0,0,0]',
        'read shifted = [0,0,1,0]','refute covers(byrow,delivered)',
        'prove force(byrow,0,delivered,"free")','prove force(byrow,1,delivered,0)',
        'refute covers(other(byrow,byrow),shifted)']
    a=run(z,'Control')
    assert [a[k]['coord']for k in ('mobile','direct','still','nothing','axis','falseAxis')]==[96,96,112,0,100,109]
    print('Native values for fused, direct, turn, produce, axis, shifted', [a[k]['coord']for k in ('mobile','direct','still','nothing','axis','falseAxis')], 'row 128',a['sep'])
    # Reproduce the specific earlier conditional native negative control.
    X=R['E']+[9];z=ports(J,names(9),X);g='compare';chk=[]
    for i in (7,3,1,6,7,7,6,1,3,7):
        g=emit(z,f'turn(r{i},r8,{g})');X[8]^=X[i]
        assert B[X[8]][X[i]]
        chk.append((g,rows(X)))
        if len(chk)==5:z.append('stale = compare(r0,r8)')
    z+=['read oldRow = [stale,stale]','read spread = [0,1]','refute covers(oldRow,spread)']
    a=run(z,'Stale')
    assert all(a[g]['adjacency']==x for g,x in chk)
    assert a['stale']==0 and chk[4][1][8]&1
    print('9→67 and inverse, static',a['stale'],'actual g5 adjacency',chk[4][1])
def main():
    negative()
    total=[0]*4;perfect=[]
    for ix,f in enumerate(fixtures()):
        label,t,h=f[:3]
        for si,w in enumerate(words):
            name=('Entry'+t+('Neg' if si==0 else 'Pos'))if label=='axis' and h==96 else None
            n,l=lower(f,w,name=name)
            total[0]+=n;total[1]+=l
            if label=='axis'and h==100:lower(f,w,True,('Fast'+t)if si==0 else None)
        n,l=mirror(f,'Graph' if ix==2 else None)
        total[2]+=n;total[3]+=l
        if not l:perfect.append((label,t,h))
    print('560 eight-port packed programs, contacts and role values',total[:2],'+ four wider 100 controls')
    print('280 conditional nine-port native Graph programs × 16 windows with borrow/read/undo, graph masks and immutable disagreements',total[2:])
    print("Mistaken static comparison passes every requested contact",perfect)
if __name__=='__main__':main()
