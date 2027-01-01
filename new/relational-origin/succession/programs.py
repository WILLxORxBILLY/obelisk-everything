"""Original interpreter, eight declared operands. Named alternatives are audit cases.
No claim of a mutable port cast or of the physical origin of a generated word."""
from gates import *
from switch import run,emit,vec,ports

def coords(x):
    return (''.join(str(B[x][r])for p,r in P),''.join(str(B[x][p])for p,r in P))
def spell(x):return ''.join('IXZJ'[B[x][r]+2*B[x][p]]for p,r in P)
def names(n):return ['r'+str(i)for i in range(n)]
def script(t,w,ten,hit,name=None):
    roots=ROSTER[t]
    z=ports(J,names(8),roots)
    put=lambda e:emit(z,e)
    plus=lambda x,y:put(f'other({x},{y})')
    cat=lambda x,y:put(f'enact({x},{y})')
    bit=lambda x:put(f'enact({x},"sign")')
    check=lambda x,y:put(f'compare({x},{y})')
    negative=put('word("-IIII")')
    raw=[put(f'word("{spell(x)}")')for x in roots]
    test=[];terms={};profiles={};proof=[];responses=[];expected=[]
    for fault in [0,1]:
        L,T,Q=gate(t,w,ten,fault,hit)
        G=names(8);S=raw[:];before=roots[:];done=False
        for op,I,out,grades,m,b,d,sig,k,n in L:
            if op.startswith('open'):
                i,j=I
                G.append(put(f'produce({G[i]},{G[j]})'));S.append(cat(S[i],S[j]))
                responses.append(check(G[i],G[j]));expected.append(1)
            elif op.startswith('close'):
                i,j,h=I
                proof.append(plus(bit(S[h]),bit(cat(S[i],S[j]))))
                profiles[plus(G[h],put(f'produce({G[i]},{G[j]})'))]=0
                G.pop();S.pop()
            elif op=='central':
                S[7]=cat(S[7],negative)
            elif op in ('sample','relative'):
                if n==7:
                    first=bit(S[7])
                else:
                    if fault:S[7]=cat(S[7],negative)
                    if op=='sample':obs=plus(first,bit(S[7]))
                    else:
                        i,j,l=I
                        r=cat(negative,S[i]) if C[before[i]][before[i]] else S[i]
                        rel=cat(r,cat(S[j],S[l]))
                        terms[rel]=(0,int(bool(Q)))
                        obs=bit(rel)
                    test.append(obs);done=True
            else:
                i,j=I
                responses.append(check(G[i],G[j]))
                expected.append(int(op not in ('cross','uncross','refusal')))
                G[j]=plus(G[i],G[j])if op in ('cross','uncross')else put(f'turn({G[i]},{G[j]})')
                if op!='refusal':
                    y=cat(S[i],negative)if op in ('undo','uncross')and C[before[i]][before[i]]else S[i]
                    S[j]=cat(S[j],y)
            for u,v,x,h in zip(G,S,grades,sig,strict=True):
                if u not in names(8):profiles[u]=x
                terms[v]=(x,h)
            before=grades
        assert done
        proof.extend(plus(bit(a),bit(b))for a,b in zip(S,raw))
    z+=['read decision = '+vec(test),'read expect = '+vec([signs(w),signs(w)^1]),
        'read residual = '+vec(proof),'read requests = '+vec(responses),
        'read demanded = '+vec(expected),'read blank = other(residual,residual)',
        'prove force(decision,0,expect,0)','prove force(decision,1,expect,1)',
        'prove force(requests,0,demanded,0)','prove force(requests,1,demanded,1)',
        'prove force(blank,0,residual,0)','refute covers(other(decision,decision),decision)']
    ans=run(z,name)
    for v,(x,h)in terms.items():
        a=ans[v];assert (a['x'],a['z'])==coords(x) and a['sign']==h
    for v,x in profiles.items():assert ans[v]['answers']==[B[u][x]for u in roots]
    assert ans['decision']==[signs(w),signs(w)^1] and not any(ans['residual'])
    return len(terms),len(profiles)
def controls(t):
    X=ROSTER[t];F,ins=pin(t)
    z=ports(J,names(8),X)
    put=lambda s:emit(z,s)
    cat=lambda a,b:put(f'enact({a},{b})')
    cmp=lambda a,b:put(f'compare({a},{b})')
    plus=lambda a,b:put(f'other({a},{b})')
    sb=lambda a:put(f'enact({a},"sign")')
    G=names(8);S=[put(f'word("{spell(x)}")')for x in X]
    minus=put('word("-IIII")')
    blank=put('word("IIII")')
    zero=plus(G[0],G[0])
    G.append(put('produce(r0,r1)'));S.append(cat(S[0],S[1]))
    G[8]=plus(G[8],G[6]);S[8]=cat(S[8],S[6])
    for i,j in ins:
        G[j]=put(f'turn({G[i]},{G[j]})');S[j]=cat(S[j],S[i])
    A=[F.index(h)for h in H]
    W=cat(S[7],S[A[0]])
    trials=['bound','omit','duplicate','actorCopy','witnessCopy','staleReturn','split','actorMinus','witnessMinus']
    readings=[];grades=[];payments=[];paid=[];closures=[];responses=[];bound=[]
    # Use the positive return so that even the original signed X is an eligible lookalike.
    for mode in trials:
        y,x=S[7],G[7]
        for n,a in enumerate(mainwords[1]):
            if n==4:
                for j in range(0 if mode=='omit' else 2 if mode=='duplicate' else 1):
                    responses.append(cmp(G[A[4]],x))
                    x=put(f'turn({G[A[4]]},{x})')
            i=A[a];u=G[i];v=S[i]
            if not n and mode=='actorCopy':
                u=plus(u,zero);v=cat(v,blank)
            if not n and mode=='actorMinus':v=cat(v,minus)
            x=put(f'turn({u},{x})');y=cat(y,v)
        if mode=='staleReturn':y,x=S[7],G[7]
        a=cat(W,blank) if mode=='witnessCopy' else cat(W,minus) if mode=='witnessMinus' else W
        # q(164)=0, hence the inverse is the same word.
        r=cat(a,cat(y,S[A[0]]))
        readings.append(sb(r));grades.append(x);payments.append(sb(y))
        closures.append(r)
        # Audit ground truth. A genuine physical phase change at one use is a fault.
        paid.append(int(mode=='bound'))
        bound.append(int(mode in ('bound','actorMinus','witnessMinus')))
    z+=['read relativeX = '+vec(readings),'read resultX = '+vec(payments),
        'read answer = '+vec(paid),'read routed = '+vec(bound),
        'read refuses = '+vec(responses),'refute covers(relativeX,answer)',
        'prove force(relativeX,0,answer,"free")','refute covers(resultX,answer)',
        'refute covers(relativeX,routed)','prove force(relativeX,1,answer,0)']
    ans=run(z,'Shadows'+t)
    assert ans['relativeX']==[0]*7+[1,1] and not any(ans['refuses'])
    assert len(set(ans['resultX'][:7]))==1
    assert all(ans[v]['x']==ans[v]['z']=='0000' for v in closures)
    assert all(v=='r7'or ans[v]['answers']==[B[i][128] for i in X]for v in grades)
    print(t,trials,'terminal readings',ans['relativeX'],'target signs',ans['resultX'])
def main():
    a=b=0
    for t,w,ten,hit in product(ROSTER,WIDE,range(2),range(2)):
        name=None
        if (t,letters(w),ten,hit)in [('E','ABCDDABC',1,1),('U','ABCDDCBA',1,0),('E','ABBACDDC',0,0),('U','ABCDDABC',0,1)]:
            name=('Terminal'if ten else 'Temporal')+t
        x,y=script(t,w,ten,hit,name)
        a+=x;b+=y
    print('352 native programs, two sign alternatives each, signed terms and computed profiles checked',a,b)
    for t in ROSTER:controls(t)
if __name__=='__main__':main()
