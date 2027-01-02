import sys
sys.argv=['x']; exec(open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/p294/line.py').read().split("def worst")[0])
for nm,J,st in (('one pair',J2,[1,2]),):
    s,X,cuts=run(J,st,6_000_000,'line'); n=np.arange(1,len(s)+1); p=np.cumsum(s==3)/n; print(nm,'rounds end at',cuts)
    for a,b in ((12,92),(92,5084),(5084,len(s))):
        lo=max(a,b//4); print('  from',lo,'to',b,'things, share of x + y: lowest',round(float(p[lo-1:b].min()),4),'highest',round(float(p[lo-1:b].max()),4),'at the end',round(float(p[b-1]),4),'=',int((s[:b]==3).sum()),'/',b)
    for b in (92,5084): print('  whole round up to',b,': lowest',round(float(p[(12 if b==92 else 92)-1:b].min()),4),'highest',round(float(p[(12 if b==92 else 92)-1:b].max()),4))
s,_,_=run(J2,[2,1],6000,'line'); t,_,_=run(J2,[1,2],6000,'line'); print('the other order of the start gives the same share of x + y at every moment:',bool(((s==3)==(t==3)).all()))
