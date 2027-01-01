"""Native checks on the same initial eight inputs as Origin 73.
Ground truth for route predicates is provided separately for the negative tests."""
from check import *
from programs import names,ports,J,spell,coords,run,emit,vec
def control(t):
    roots=ROSTER[t]
    z=ports(J,names(8),roots)
    put=lambda e:emit(z,e)
    cross=lambda a,b:put(f'compare({a},{b})')
    times=lambda a,b:put(f'enact({a},{b})')
    bit=lambda a:put(f'enact({a},"sign")')
    xor=lambda a,b:put(f'other({a},{b})')
    m=put('word("-IIII")')
    G=names(8);S=[put(f'word("{spell(x)}")')for x in roots]
    G.append(put('produce(r0,r1)'));S.append(times(S[0],S[1]))
    G[D]=xor(G[D],G[A]);S[D]=times(S[D],S[A])
    for i,j in pin(t)[1]:
        G[j]=put(f'turn({G[i]},{G[j]})');S[j]=times(S[j],S[i])
    G.append(put(f'produce({G[X]},{G[A]})'));S.append(times(S[X],S[A]))
    signs=[];fresh=[];link=[];flow=[];used=[];hits=[];profiles={};signed={}
    # All calculations start at exactly the same scope. Writes are SSA terms.
    for f in (False,True):
        for w in [direct,direct*5,relay,late]:
            g=G[:];s=S[:];v=start(t)
            if f:s[A]=times(s[A],m);v[A]=(36,v[A][1]^ALL)
            for i,j in w:
                hits.append(cross(g[i],g[j]))
                g[j]=put(f'turn({g[i]},{g[j]})');s[j]=times(s[j],s[i])
                v=trace(v,[(i,j)])
                profiles[g[j]]=v[j][0]
                signed[s[j]]=v[j]
            decision=bit(times(S[W],s[X]))
            if f:fresh.append(decision)
            else:
                signs.append(decision)
                link.append(int((A,X)in w));flow.append(int(incoming(w)[0]));used.append(int(any(i==A for i,j in w)))
                assert v==trace(start(t),direct)
    for label,words in [('terminal',signs),('perturbed',fresh),('contacts',link),('ancestry',flow),('actor',used),('paid',hits)]:
        z.append('read '+label+' = '+vec(words))
    z+=['read empty = other(paid,paid)',
        'prove force(empty,0,paid,1)',
        'prove force(terminal,0,actor,1)',
        'refute covers(terminal,contacts)',
        'prove force(terminal,0,contacts,"free")',
        'refute covers(terminal,ancestry)',
        'prove force(terminal,0,ancestry,"free")',
        'prove covers(perturbed,ancestry)',
        'prove force(perturbed,0,ancestry,0)',
        'prove force(perturbed,1,ancestry,1)',
        'refute covers(perturbed,contacts)']
    ans=run(z,'Path'+t)
    for g,x in profiles.items():assert ans[g]['answers']==[B[x][u]for u in roots]
    for s,(x,h) in signed.items():
        a=ans[s];assert (a['x'],a['z'])==coords(x)and a['sign']==(h&1)
    assert ans['terminal']==[0]*4 and ans['perturbed']==[1,1,1,0]
    print(t,len(profiles),'turns and',len(signed),'products. Relative sign',ans['terminal'],'after separate A flip',ans['perturbed'])
if __name__=='__main__':
    for t in ROSTER:control(t)
