"""Generate fixed native traces bound to the two current recipients. Comparisons audit the routes."""
from carry import *
from programs import J,names,ports,emit,run,spell,coords,vec
def fixture(t):
    z=ports(J,names(8),ROSTER[t]);memo={}
    def put(e):
        if e not in memo:memo[e]=emit(z,e)
        return memo[e]
    plus=lambda a,b:put(f'other({a},{b})')
    test=lambda a,b:put(f'compare({a},{b})')
    turn0=lambda a,b:put(f'turn({a},{b})')
    cat=lambda a,b:put(f'enact({a},{b})')
    bit=lambda a:put(f'enact({a},"sign")')
    def openp(u,v):return put(f'produce({u[0]},{v[0]})'),cat(u[1],v[1])
    def act(u,v):
        hits.append(test(u[0],v[0]))
        return turn0(u[0],v[0]),cat(v[1],u[1])
    def verify(u,expected):
        if u in check:assert check[u]==expected
        check[u]=expected
    hits=[];miss=[];check={};g=names(8)
    org=list(zip(g,[put(f'word("{spell(x)}")')for x in ROSTER[t]]))
    org.append(openp(org[0],org[1]))
    org[8]=plus(org[8][0],org[6][0]),cat(org[8][1],org[6][1])
    for i,j in pin(t)[1]:org[j]=act(org[i],org[j])
    org.append(openp(org[X],org[A]))
    ids=port(t);a=[org[i]for i in ids];q=a[-1];left=[];right=[];res=[];probeB=[];probeD=[];fee=[];answers=[]
    for w in WIDE:
        case,(entry,packed,exposed,ref)=carry(t,w)
        x=org[X]
        for i in w[:4]:x=act(a[i],x)
        miss.append(test(q[0],x[0]))
        x=turn0(q[0],x[0]),x[1]
        verify(x,literal(entry[X]));l=q;r=x
        for i in word(case['pack']):r=act(a[i],r)
        def observe(k):
            m=plus(l[0],r[0]),cat(l[1],r[1])
            # Audit shadows. The factor write path never reads these reference terms.
            miss.append(test(l[0],r[0]))
            res.append(plus(bit(m[1]),bit(x[1])))
            res.extend(plus(test(y,m[0]),test(y,x[0]))for y in g)
            c=case['cuts'][k];verify(m,c['x']);verify(l,c['l']);verify(r,c['r'])
        observe(0)
        if letters(w)=='ABCDDCBA':
            # Independent counterfactual at the packed mirror. A misses X
            # and hits both factors. Ungated right products reverse the sign.
            assert case['cuts'][0]['x'] in (228,-228)
            miss.append(test(a[0][0],x[0]))
            badL,badR=act(a[0],l),act(a[0],r)
            bad=cat(badL[1],badR[1]);bg=plus(badL[0],badR[0])
            flipped=plus(bit(x[1]),bit(bad))
            res.extend(plus(test(y,bg),test(y,x[0]))for y in g)
        for k,i in enumerate(w[4:]):
            left.append(test(a[i][0],l[0]));right.append(test(a[i][0],r[0]))
            use=case['routes'][k]=='L'
            fee.append(int(use))
            if use:l=act(a[i],l)
            else:r=act(a[i],r)
            x=act(a[i],x)
            observe(k+1)
        probeB.append(test(l[0],a[1][0]));probeD.append(test(l[0],a[3][0]))
        answers.append(bit(x[1]))
        # Paid direct uses from the new L into already occupied B or D, then restore.
        for i in (1,3):
            if not dot(packed[ids[4]],packed[ids[i]]):continue
            v=a[i];expected=packed[ids[i]]
            for _ in range(4):
                v=act(l,v);expected=mul(expected,packed[ids[4]]);verify(v,literal(expected))
            res.append(plus(bit(v[1]),bit(a[i][1])))
        for i in word(case['out']):r=act(a[i],r)
        verify(r,literal(exposed[X]))
        for i in word(case['release']):l=act(a[i],l)
        verify(l,literal(ref[ids[4]]))
        res.extend([plus(bit(r[1]),bit(x[1])),plus(bit(l[1]),bit(q[1]))])
    for label,xs in [('active',hits),('quiet',miss),('legsL',left),('legsR',right),
                     ('expectedL',fee),('defect',res),('oldSign',answers),('probeB',probeB),('probeD',probeD)]:
        z.append('read '+label+' = '+vec(xs))
    z+=['read common = change(legsL,legsR)','read sendL = other(legsL,common)',
        'read sendR = other(legsR,common)','read route = other(sendL,sendR)',
        'prove force(other(active,active),0,active,1)','prove force(other(quiet,quiet),0,quiet,0)',
        'prove force(other(defect,defect),0,defect,0)',
        'prove force(sendL,0,expectedL,0)','prove force(sendL,1,expectedL,1)',
        'prove force(other(route,route),0,route,1)','refute covers(oldSign,probeB)',
        'prove force(oldSign,0,probeB,"free")','prove force(oldSign,1,probeB,"free")',
        'refute covers(oldSign,probeD)','refute covers(probeB,probeD)','refute covers(probeD,probeB)']
    z.extend([f'read flip = [{flipped},{flipped}]','prove force(other(flip,flip),0,flip,1)'])
    out=run(z,'Rails'+t)
    for (u,v),expected in check.items():
        x=out[v]
        assert (x['x'],x['z'])==coords(abs(expected)) and x['sign']==int(expected<0)
        assert out[u]['answers']==[B[abs(expected)][r]for r in ROSTER[t]]
    assert out['sendL']==fee and len(fee)==176 and not any(out['defect'])
    print(t,len(check),'distinct profile / signed checks,',len(res),'zero residuals, 44 words, 176 paid routes, L uses',sum(fee))
if __name__=='__main__':
    for t in ROSTER:fixture(t)
