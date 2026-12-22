import sys; sys.path.insert(0,'.')
from chk_join1_model import *
res={}
for nn in [4,6,8,12]:
    for sh in ['file','true']:
        m=Model(nn, share=sh); m.build_green()
        arr,u,r,ok=lit_rest(m,6.0); me=m.measures(u)
        res[(nn,sh)]=me
        print(nn,sh,ok,'Uc',round(me['Uc'],5),'Lambda*n^2',round(me['Lambda']*nn**2,4),'Mc',round(me['Mc'],5),'U',round(me['U'],5),flush=True)
    d=res[(nn,'true')]['Uc']-res[(nn,'file')]['Uc']
    print('  diff',round(d,5),'diff*n^2',round(d*nn**2,4),flush=True)
m=Model(6,Rmax=9); m.build_green(); arr,u,r,ok=lit_rest(m,6.0); print('Rmax9',m.measures(u))
m=Model(6,Rmax=12); m.build_green(); arr,u,r,ok=lit_rest(m,6.0); print('Rmax12',m.measures(u))
m=Model(6,Rmax=3); m.build_green(); arr,u,r,ok=lit_rest(m,6.0); print('Rmax3',m.measures(u)); print('Rmax3 lg',least_gain(m)[0])
