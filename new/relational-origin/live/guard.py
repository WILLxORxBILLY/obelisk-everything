"""Build the level-dependent 5-color update, with no address/ordinal input to the tag."""
from version import *
from bound import run,ports,names,emit,vec,combine
def generate():
    f=list(fixtures())[2]
    label,t,h,path,final,j,prep,O,r=f
    assert label=='axis' and t=='E' and h==96
    a=names(8)
    z=ports(J,a,E)
    op=lambda f,x,y:emit(z,f'{f}({x},{y})')
    a.append(op('other',a[4],op('turn',a[6],op('produce',a[4],a[5]))))
    for i,l in path:a[l]=op('turn',a[i],a[l])
    actors=[a[final.index(x)]for x in O]
    cases=[]
    for w in wide:
        hist=[a[j]]
        for v in w[:4]+(4,)+w[4:]:
            hist.append(op('turn',actors[v],hist[-1]))
        cases.append(hist)
    def read(e):
        n='u'+str(len(z))
        z.append('read '+n+' = '+e)
        return n
    both=lambda i,j:read(f'change({i},{j})')
    plus=lambda l:read(combine(l)) if l else zero
    obs=[];status=[];alerts=[]
    for ix,cut in enumerate(zip(*cases)):
        c='w'+str(ix)
        z.append('case '+c+' = '+vec(cut))
        rr=[read(f'compare({x},{c})')for x in actors]
        if ix==0:
            initial=rr
            one=initial[0]
            zero=read('other('+one+','+one+')')
            state=[one,zero,zero,zero,zero]
        level=[one]
        for k in range(4):
            x=plus([rr[k],rr[4],initial[k]])
            y=plus([one,x])
            level=[plus(([both(x,level[u-1])] if u else [])+
                        ([both(y,level[u])] if u<len(level) else []))for u in range(len(level)+1)]
        if ix>0:
            new=[[]for _ in range(5)]
            for u in range(5):
                for v in range(5):
                    if abs(u-v)>1 or (u==v and u%2):continue
                    gate=both(last[u],level[v])
                    P=F5[u] if u==v else P5[v] if v<u else list(range(5))
                    for col,d in enumerate(P):new[d].append(both(gate,state[col]))
            state=[plus(x)for x in new]
        last=level
        alerts.append(plus([one]+state))
        status.append((state,level,rr))
        # Compare equal grades on all five chart readings and compare round colors.
        for old,prev in obs:
            eq=one
            for x,y in zip(rr,old):eq=both(eq,plus([x,y,one]))
            same=plus([both(x,y)for x,y in zip(state,prev)])
            alerts.append(both(eq,same))
        obs.append((rr,state))
    # OR of alarms, not their parity.
    bad=zero
    for x in alerts:bad=plus([bad,x,both(bad,x)])
    z+=[f'prove force({zero},0,{bad},0)',f'prove covers({zero},{bad})',
        f'refute covers({zero},{status[2][2][0]})']
    ans=run(z,'Colors')
    for k,w in enumerate(wide):
        L=pattern(w)
        colors=tag(L,P5,F5)
        for i,(states,levels,rr)in enumerate(status):
            assert [ans[x][k]for x in states]==[int(a==colors[i])for a in range(5)]
            assert [ans[x][k]for x in levels]==[int(a==L[i])for a in range(5)]
    assert not any(ans[bad])
    print('E96 eight-port native level and tag on 44 × 10 presentations. All 1980 pair checks passed.')
if __name__=='__main__':generate()
