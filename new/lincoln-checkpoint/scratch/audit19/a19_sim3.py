import importlib.util,sys
src=open('a19_sim2.py').read().split("print('allowed up to")[0]; exec(src)
def onehand2(N,fix):
    B1=lambda a,b:int(a!=b and a and b); f=F([1,2],B1); e=f.make(0,1); news=lambda:B1(3,f.W)
    ph='A'; hand=e; p=0; r=None; far=0
    for n in range(N):
        if p>=len(f.L): return 'fell off at %d'%n, f
        u=f.L[p]; far=max(far,p)
        if r is None:
            r=news()
            if ph=='A': f.act(hand,u)
            elif ph=='B': f.act(0,u)
            else: f.act(1,u)
        else:
            same = news()==r; r=None
            if same:
                if ph!='A' or fix: f.act(hand,u); f.act(u,hand)
                p+=1
            else:
                p=0
                if ph=='A': hand=u; ph='B'
                elif ph=='B': hand=u; ph='C'
                else: hand=e; ph='A'
    return 'ran', f
def name(f,t):
    return 'xy'[t] if f.pa[t] is None else '['+name(f,f.pa[t][0])+','+name(f,f.pa[t][1])+']'
B1=lambda a,b:int(a!=b and a and b)
for fix in (0,1):
    s,f=onehand2(200000,fix); 
    D=[0,1]
    for _ in range(3): D=list(dict.fromkeys(D+[f.make(a,b) for a in D for b in D if B1(f.M[a],f.M[b])]))
    miss=[name(f,t) for t in D if t not in f.on]; print('fix',fix,s,len(D),'missing',miss)
    # deeper: everything whose makers are both among the first n places must be there
    pos={t:i for i,t in enumerate(f.L)}
    for n in (20,60,120): 
        bad=[(i,j) for i in range(n) for j in range(n) if B1(f.M[f.L[i]],f.M[f.L[j]]) and f.make(f.L[i],f.L[j]) not in f.on]; print('  pairs missing among the first',n,'places:',len(bad),bad[:4])
