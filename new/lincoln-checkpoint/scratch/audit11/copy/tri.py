import numpy as np
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit11/copy/size.py').read().split("S,P=fam(1)")[0])
S,P=fam(1); rng=np.random.default_rng(5); worst=0; tri=True
for _ in range(60):
    x0=rng.integers(0,9,3).astype(float)
    if (x0>0).sum()<2: continue
    z,x,e,v=crit(x0,P); a,b,c=v; tri&=a<b+c and b<a+c and c<a+b
    cos=np.array([(b*b+c*c-a*a)/(2*b*c),(a*a+c*c-b*b)/(2*a*c),(a*a+b*b-c*c)/(2*a*b)]); worst=max(worst,abs(x-cos/2).max())
print('one pair: big-item shares are the sides of a triangle:',tri,'| amounts at the critical weight = half the cosines of its angles, worst error',worst)
# is K(v) ever singular on two pairs? and: by size, equal limit only from an equal start
S,P=fam(2); low=1; eq=0
for t in range(12):
    x0=rng.integers(0,7,15).astype(float); 
    try: z,x,e,v=crit(x0,P)
    except Exception as ex: print('skip',ex); continue
    low=min(low,abs(np.linalg.eigvalsh(K(v,P))).min()/abs(np.linalg.eigvalsh(K(v,P))).max()); eq+=v.max()/v.min()<1+1e-6
print('two pairs, 12 unequal starts: smallest relative eigenvalue of K(v)',round(low,4),'| equal limit from an unequal start:',eq)
