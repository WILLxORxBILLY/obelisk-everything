"""Model two accessible preparations with a silent middle request, and local tests on proposed cuts."""
from experiment import *
from programs import names,ports,J,spell,coords,run,emit,vec

def control(t):
    roots=ROSTER[t]
    z=ports(J,names(8),roots)
    put=lambda e:emit(z,e)
    cross=lambda a,b:put(f'compare({a},{b})')
    times=lambda a,b:put(f'enact({a},{b})')
    sign=lambda a:put(f'enact({a},"sign")')
    xor=lambda a,b:put(f'other({a},{b})')
    turn=lambda a,b:put(f'turn({a},{b})')
    G=names(8);S=[put(f'word("{spell(x)}")')for x in roots]
    hits=[cross(G[0],G[1])]
    cold=[]
    G.append(put('produce(r0,r1)'));S.append(times(S[0],S[1]))
    cold.append(cross(G[D],G[A]))
    G[D]=xor(G[D],G[A]);S[D]=times(S[D],S[A])
    for i,j in pin(t)[1]:
        hits.append(cross(G[i],G[j]))
        G[j]=turn(G[i],G[j]);S[j]=times(S[j],S[i])
    hits.append(cross(G[X],G[A]))
    G.append(put(f'produce({G[X]},{G[A]})'));S.append(times(S[X],S[A]))
    prof={};signed={};past=[];now=[];pred=[];answers=[];rows=[]
    for f,w in enumerate(reversed(mainwords)):
        h=G[:];a=S[:];v=twin(t)[f]
        for k,j in enumerate(w):
            if k==4:
                i=pin(t)[0].index(100)
                cold.append(cross(h[i],h[X]));h[X]=turn(h[i],h[X])
            i=pin(t)[0].index(H[j])
            hits.append(cross(h[i],h[X]))
            h[X]=turn(h[i],h[X]);a[X]=times(a[X],a[i])
        prof[h[X]]=128;signed[a[X]]=v[X]
        out=[]
        for label,p in scripts(t).items():
            g=h[:];s=a[:];u=v
            def sample():
                return [cross(g[W],g[i])for i in range(W)]
            r=sample()
            for i,j in p:
                hits.append(cross(g[i],g[j]))
                g[j]=turn(g[i],g[j]);s[j]=times(s[j],s[i])
                u=trace(u,[(i,j)])
                prof[g[j]]=u[j][0];signed[s[j]]=u[j]
                if not f:
                    q=sample()
                    past.extend(r);now.extend(q);r=q
            if label in ['detour','one','relay','shift','probe']:
                out.append(sign(times(S[W],s[X])))
                assert (u==trace(v,direct))==(label!='detour' or not f)
        answers.append(out)
    for p in scripts(t).values():
        cut=simulate(t,start(t),p)
        for u,v in zip(cut,cut[1:]):
            pred.extend(int(b<d)for b,d in zip(u['row'],v['row']))
    for name,values in [('oldrow',past),('newrow',now),('high',[1]*len(pred)),('expected',pred),
        ('positive',hits),('silent',cold),('evenX',answers[0]),('oddX',answers[1]),('path',[0,1,1,1,1])]:
        z.append('read '+name+' = '+vec(values))
    z+=['read rise = change(other(oldrow,high),newrow)',
        'prove force(rise,0,expected,0)','prove force(rise,1,expected,1)',
        'prove force(other(positive,positive),0,positive,1)',
        'prove force(other(silent,silent),0,silent,0)',
        'refute covers(evenX,path)','prove force(evenX,0,path,"free")',
        'prove covers(oddX,path)','prove force(oddX,0,path,0)','prove force(oddX,1,path,1)']
    ans=run(z,'Witness'+t)
    for g,x in prof.items():assert ans[g]['answers']==[B[x][u]for u in roots]
    for s,(x,h)in signed.items():
        a=ans[s];assert (a['x'],a['z'])==coords(x)and a['sign']==(h&1)
    assert ans['rise']==pred and ans['evenX']==[0]*5 and ans['oddX']==[0,1,1,1,1]
    print(t,len(signed),'checked signed values and profiles,',len(pred),'adjacent tests,',sum(pred),'rises')
    print('Relative X signs on detour, direct, relay, shifted, loop',ans['evenX'],ans['oddX'])

if __name__=='__main__':
    for t in ROSTER:control(t)
