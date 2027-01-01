"""Independent finite carrier synthesizer. Enumerate all words through the deadline."""
from experiment import *
def label(w,mode,graph):
    S=tuple(sorted(w))
    if mode=='history':return (S,w)
    if mode=='effect':return (S,0)
    return (S,sum((x>y and (y,x) in graph)for x,y in it.combinations(w,2))%2)
def law(n,levels,d,N):
    a=[levels[k]*(N if k==n else d) for k in range(n+1)]
    layers=list(it.accumulate(a))
    assert sum(layers)==sum((n+1-i)*v for i,v in enumerate(a))
    return dict(levels=levels,layers=layers,external=sum(a),clock=sum(layers))
def sizes(n,mode,G):
    a=[0]*(n+1)
    for k in range(n+1):
        for S in it.combinations(range(n),k):
            if mode=='history':a[k]+=fac(k)
            elif mode=='effect':a[k]+=1
            else:a[k]+=1+int(any(e in G for e in it.combinations(S,2)))
    return a
def machine(n,mode,G,clock):
    L=[sorted({label(w,mode,G)for w in it.permutations(range(n),t)})for t in range(n+1)]
    widths=list(map(len,L));assert widths==sizes(n,mode,G)
    # Make one permutation per symbol. No per-tick switches from outside.
    P=[{label(w,mode,G):w for w in it.permutations(range(n),t)}for t in range(n+1)]
    if clock:
        layers=[];dead=[];good={}
        k=0
        for t in range(n+1):
            count=sum(widths[:t+1])
            layers.append(list(range(k,k+count)))
            dead.append(layers[-1][len(L[t]):])
            good.update(zip(L[t],layers[-1]));k+=count
        D=k
    else:
        good={v:i for i,v in enumerate(sum(L,[]))}
        D=len(good)
    perms=[]
    for u in range(n+1):
        arr=[None]*D;used=set()
        def assign(i,j):
            assert arr[i] is None and j not in used
            arr[i]=j;used.add(j)
        for t in range(n):
            for v in L[t]:
                if u<n and u not in v[0]:
                    assign(good[v],good[label(P[t][v]+(u,),mode,G)])
            if clock:
                targets=iter(dead[t+1])
                for i in layers[t]:
                    if arr[i] is None:assign(i,next(targets))
        for i in range(D):
            if arr[i] is None:
                j=next(j for j in range(D) if j not in used)
                if not clock:assert j<=i or sum(widths[:next(t+1 for t in range(n+1) if i<sum(widths[:t+1]))])>j
                assign(i,j)
        assert sorted(arr)==list(range(D))
        perms.append(arr)
    # Explicit reachability and inversion including every repetition and bad letter.
    valid=set(good[v]for v in L[-1]);tested=0;reach=set()
    for t in range(n+1):
        for w in it.product(range(n+1),repeat=t):
            s=0;tested+=1
            for u in w:s=perms[u][s]
            reach.add(s)
            if clock:assert s in layers[t]
            if n not in w and len(set(w))==t:assert s==good[label(w,mode,G)]
            assert (s in valid)==(tuple(sorted(w))==tuple(range(n)))
            for u in reversed(w):s=perms[u].index(s)
            assert s==0
    assert len(reach)==D
    return dict(perms=perms,valid=sorted(valid),tested=tested,width=D)
def discriminate(m,a,b):
    # lambda_plus^(1/2)/lambda_minus^(1/2)=a/b, exact squared amplitudes
    den=a*a+(m-1)*b*b
    c=F(a*a-b*b,den)
    p=F((a+(m-1)*b)**2,m*den)
    q=(1+c)/2
    marker=[a+(m-1)*b]+[a-b]*(m-1)
    assert sum(v*v for v in marker)==m*den
    assert sum(x*y for x,y in zip(marker,marker[1:]+marker[:1]))==c*m*den
    chord=1-F(m-1,m)*c
    assert p>=chord and (p==chord)==(a==b or b==0)
    if m==2:assert (2*p-1)**2+(2*q-1)**2==1
    return dict(m=m,a=a,b=b,c=str(c),order=str(p),phase=str(q),flagged=str(chord))
def gram(n):
    # Check the prescribed good isometries exactly. Bad directions are orthogonal complements.
    for k in range(n):
        W=list(it.permutations(range(n),k))
        def g(v,w):return 1 if v==w else F(3,5) if set(v)==set(w) else 0
        for a in range(n):
            for v,w in it.product([z for z in W if a not in z],repeat=2):
                assert g(v,w)==g(v+(a,),w+(a,))
def run():
    sample={};tot=0;machines=0
    for n in range(1,5):
        E=list(it.combinations(range(n),2))
        for i in range(1<<len(E)):
            G={e for j,e in enumerate(E)if i>>j&1}
            for mode in (['sign','history','effect'] if len(G)==len(E)else ['sign']):
                for clock in [False,True]:
                    R=machine(n,mode,G,clock);tot+=R['tested'];machines+=1
                    if n==2:sample[str(i)+mode+str(int(clock))]=R
        gram(n)
    print('machines',machines,'replayed histories',tot)
    save('machines',sample)
    cases={}
    for n in range(2,9):
        G=set(it.combinations(range(n),2))
        cases[str(n)]={m:law(n,sizes(n,m,G),1,1)for m in ['effect','sign','history']}
        print(n,*[u['clock']for u in cases[str(n)].values()])
    save('prices',cases)
    P=[discriminate(fac(n),i,j) for n in range(2,7)for i in range(1,10)for j in range(i+1)]
    assert discriminate(2,2,1)['order']=='9/10'
    assert discriminate(2,3,1)['order']=='4/5'
    save('points',P)
    data=json.loads(Path('data/packet.json').read_text())
    prices={}
    for n,N in [(6,64),(8,195)]:
        prices[n]=[dict(d=r['d'],full=law(2,[1,2,2],r['d'],N)['clock'],
                        aligned=law(2,[1,2,1],r['d'],N)['clock'])for r in data[str(n)]['metrics']]
    save('joint',prices)
    print(prices)
if __name__=='__main__':run()
