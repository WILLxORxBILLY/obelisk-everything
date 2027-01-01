"""Joint false-bridge control on both actual rosters. Optional recoding, no port cast."""
from native_cut import *
def audit():
    S=positive({7,32,64,3});W=span(S);H=W-S-{0}
    def split(x):
        w,=[i for i in W if all(not B[i^x][y]for y in W)]
        return [w,x^w]
    ctrl=[]
    for x in [96,1,128,97]:
        V=positive(S|{x})
        ctrl.append([x,split(x),sum(B[x][i]for i in S),len(V),len(V&H)])
    print('Seed, [component, shift], hits, closure, true axes',ctrl)
    assert ctrl==[[96,[96,0],4,15,5],[1,[96,97],4,15,0],[128,[103,231],6,20,0],[97,[0,97],0,11,0]]
    panels=[]
    for F in bank(8)[1:]:
        stages=[]
        for j in [39,103,71,7]:
            # Only the 39,103 presentation is used for the bridge.
            hits=[(p,r)for p,r in permutations(F,2) if B[p][r]and not B[p][32]and B[r][32]
                and not B[j][p]and not B[j][r] and B[3][p] and B[3][r]]
            stages.append(hits)
        rows=[]
        for p,r in stages[1]:
            w=r^103;o=p^w
            rows.append([p,r,split(p),split(r),w,split(w),o,int(B[p][128]==B[r][128])])
        print('Rows before the final filter',rows)
        assert len(rows)==2 and sorted(row[-2]for row in rows)==[100,109]
        assert [row[-2]for row in rows if row[-1]]==[100]
        assert all(not B[9][i] for i in W) and B[9][128]
        assert all(B[p][r] and not B[p][103] and not B[r][103] for p,r,*_ in rows)
        panels.append(rows)
    assert all(B[i][96]==B[i][1] for i in W)
    save('enlist.json',json.dumps(dict(ctrl=ctrl,panels=panels),separators=(',',':'))+'\n')
def run():
    J,E,U=bank(8)
    names=lambda k:[k+str(i)for i in range(8)]
    z=ports(J,['x','t','dup','dupU','actual','fast','silent']+names('e')+names('u')+['v'+str(i)for i in E],
        (7,3,1,14,96,128,97)+E+U+E)
    z+=['zero = other(x,x)']
    put=lambda e:emit(z,e)
    def turn(a,v):return put(f'turn({a},{v})')
    plus=lambda *a:put(combine(a))
    d=lambda a,v:put(diff(a,v))
    def keep(p,*guards):
        for h in guards:
            if type(h)==tuple:p=plus(p,d(p,h[0]))
            else:p=d(p,h)
        return p
    tests=[];checks=[];demo=[];signals=[]
    for f,F in zip('eu',(E,U)):
        P=names(f)
        # Run the original proposal starting at actual preparations.
        y=turn(P[5],'x');u=turn(P[5],'t');a=plus('t',u)
        tests0=[plus(t,d('x',d(a,t))) for t in ['t',u]]
        v=plus(*[keep(p,'x',y,*tests0) for p in P])
        j=turn(v,y)
        t=plus(keep('t',(y,)),keep(u,(y,)))
        H=plus(*[keep(p,y,a,v,(t,)) for p in P])
        L=[keep(p,t,(j,),(a,)) for p in P]
        R=[keep(p,t,(j,),a) for p in P]
        def joint(p,r):
            return d(plus(p,d(p,H),d(p,d(r,H))),r)
        lp=[joint(p,r)for p,r in times(L,R)]
        rp=[joint(r,p)for p,r in times(L,R)]
        signals.extend(lp+rp)
        p,r=plus(*lp),plus(*rp)
        def update(p,r):
            w=plus(r,j)
            out=turn(p,w)
            back=plus(turn(p,out),j)
            return [p,r,w,out,plus(back,r)]
        tests.extend([j,H]+update(p,r))
        # Approval and physical operation remain separate. In U the off-path alias is r.
        demo.extend([update(p,r)[3],update('dup',r)[3] if f=='e' else update(p,'dupU')[3],
            update('v8',r)[3] if f=='e' else update(p,'u3')[3],j])
        checks.extend([plus(p,r),plus(turn(p,r),r)])
    for label,V in [('states',tests),('contributions',signals),('worlds',demo),('checks',checks)]:read(z,label,V,J)
    z+=['case sampler = [actual,v1,fast,silent]']
    for i in sorted(positive({7,3,32,64})):
        z.append(f'read observe{i} = compare('+combine('v'+str(j) for j in E if i&j)+',sampler)')
    z+=['read trusted = [1,0,0,0,1,0,0,0]','read edge = compare(v128,worlds)',
        'read local = compare(v4,worlds)','refute covers([local,edge],trusted)',
        'prove force(worldsb2,1,trusted,"free")','refute covers(local,edge)']
    q=store('Shift',z)
    out=extract(q,'states',8)
    assert out==[103,128,1,2,101,100,0,103,128,13,14,105,100,0],out
    G=extract(q,'contributions',8)
    assert [(i,x)for i,x in enumerate(G)if x]==[(1,1),(65,2),(136,13),(200,14)]
    assert extract(q,'worlds',8)==[100,100,109,103]*2
    hits=[sum(q[f'observe{i}'][k] for i in positive({7,3,32,64}))for k in range(4)]
    assert hits==[4,4,6,0] and all(q[f'observe{i}'][0]==q[f'observe{i}'][1] for i in positive({7,3,32,64}))
    print('Native [cut, filter, p, r, exposed, result, undo error]',out,'checked',len(G),'individual signals')
    print('Actual, copy, unequal shift, withheld',extract(q,'worlds',8),'hits on S',hits)
if __name__=='__main__':audit();run()
