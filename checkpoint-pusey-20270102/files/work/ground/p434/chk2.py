import numpy as np, agree as A
# the share that agrees among all things drawn without the demand, found from their trees, next to the share from the numbers
import types
src=open('agree.py').read().replace("return agree,out","return agree,out,pool,names"); m=types.ModuleType('m'); exec(compile(src,'m','exec'),m.__dict__)
for D in (3,4,5,6):
    hit=tot=0; L=[]
    for s in range(3):
        _,o,pool,names=m.run((False,400,D,50+s)); _,p,_,_=m.run((True,400,D,70+s)); L.append(p[-1][3]-o[-1][3]); inv={v:k for k,v in names.items()}
        def walk(i,pos,seen,nx):
            if (i,pos) in seen or i==0: return
            seen.add((i,pos)); a,b,t=inv[i]; nx.setdefault((a,pos),set()).add((i,pos)); walk(a,pos,seen,nx); walk(b,pos+t,seen,nx)
        for x in pool:
            nx={}; walk(x[2],0,set(),nx); tot+=1; hit+=all(len(v)==1 for v in nx.values())
    print('depth at most',D,': share that agrees, from the trees %.2f'%(hit/tot),', from the numbers %.2f'%(10**np.mean(L)))
