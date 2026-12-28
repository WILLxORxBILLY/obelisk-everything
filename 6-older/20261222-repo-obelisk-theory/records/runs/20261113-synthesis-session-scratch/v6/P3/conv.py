import math
def rep(name,ns,vs):
    d=[vs[i+1]-vs[i] for i in range(len(vs)-1)]
    r=[d[i]/d[i+1] for i in range(len(d)-1)]
    print(name,'diffs',['%.3g'%x for x in d],'ratios',['%.3f'%x for x in r],'orders',['%.2f'%math.log2(x) if x>0 else 'na' for x in r])
    v1,v2=vs[-2],vs[-1]
    print('   R2 (2nd order, last two):%.6f  R1 (1st order):%.6f'%(v2+(v2-v1)/3, v2+(v2-v1)))
    if len(vs)>=3:
        a,b,c=vs[-3:]; q=(b-a)/(c-b)
        print('   Aitken last three: %.6f (ratio %.3f)'%(c+(c-b)/(q-1),q))
    # quadratic fit a+b h + c h^2 through last three
    if len(vs)>=3:
        hs=[1/n for n in ns[-3:]]; ys=vs[-3:]
        # solve
        import itertools
        A=[[1,h,h*h] for h in hs]
        def det(M): return (M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
        D=det(A); M0=[[ys[i],A[i][1],A[i][2]] for i in range(3)]
        print('   a+bh+ch^2 fit last three: %.6f'%(det(M0)/D))
rep('J1 file LG',[6,12,24,48,96],[3.754964,3.751418,3.750673,3.750499,3.750457])
rep('J2 file LG',[6,12,24,48,96],[8.566882,8.623714,8.638108,8.641688,8.642577])
rep('J1 round LG',[6,12,24,48],[3.742302,3.748234,3.749875,3.750300])
rep('J2 round LG',[6,12,24,48],[8.116131,8.393385,8.522207,8.583646])
for k,v in {'U':[6.68525,6.6946,6.69696],'Uc':[2.77487,2.7748,2.77478],'Mc':[.369606,.369864,.369929],'M':[.78917,.789515,.789602],'Lam':[15.6415,15.6792,15.6887]}.items(): rep('J1 lit12 '+k,[24,48,96],v)
for k,v in {'U':[23.5006,23.4986,23.4981],'Uc':[10.6408,10.6333,10.6314],'Mc':[.371147,.371353,.371405],'M':[.769,.769125,.769158],'Lam':[51.4393,51.4609,51.4666],'take':[10.0831,10.0808,10.0803],'made':[104.085,104.075,104.073]}.items(): rep('J2 lit12 '+k,[24,48,96],v)
rep('acr fitted',[6,12,24,48],[559.34,629.16,651.99,669.84])
rep('acr fitted 24,36,48 n/a',[24,36,48],[651.99,663.42,669.84])
rep('acr written',[6,12,24,48],[16.213,149.68,378.31,525.14])
rep('bal6 fitted',[6,12,24,48],[.25736,.29048,.31426,.32862])
rep('bal6 written',[6,12,24,48],[.18497,.23546,.27843,.30775])
rep('bal24 written',[6,12,24,48],[.19833,.2767,.36945,.46052])
rep('J1 mid12',[6,12,24,48,96],[0.0276629,0.0199372,0.0168466,0.0156634,0.0152807])
rep('J2 mid12',[6,12,24,48,96],[2.81538,2.8723,2.88719,2.891,2.89196])
rep('alwayson',[12,24],[1.3751,1.5575])
# order from 24,36,48 for acr fitted
f=lambda p:(24**-p-36**-p)/(36**-p-48**-p)-(663.42-651.99)/(669.84-663.42)
lo,hi=0.01,3
for _ in range(100):
    m=(lo+hi)/2
    if f(lo)*f(m)<=0: hi=m
    else: lo=m
p=m; print('acr fitted order from 24/36/48',p)
c=(669.84-663.42)/(36**-p-48**-p); print(' limit',669.84+c*48**-p)
