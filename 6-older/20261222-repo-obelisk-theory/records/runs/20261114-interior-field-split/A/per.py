import sys
L=[list(map(float,l.split())) for l in open(sys.argv[1])]
T=L[-1][0]
for t0,t1 in ((T*0.25,T*0.5),(T*0.75,T)):
    seg=[r for r in L if t0<=r[0]<t1]; v=[r[1] for r in seg]
    mx=[i for i in range(1,len(v)-1) if v[i]>v[i-1] and v[i]>=v[i+1]]
    print(sys.argv[1],"t %.0f-%.0f min %.4g max %.4g mean %.4g peaks %d"%(t0,t1,min(v),max(v),sum(v)/len(v),len(mx)), "peak times", [round(seg[i][0],1) for i in mx[:4]])
