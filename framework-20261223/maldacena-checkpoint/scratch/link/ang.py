from mean import EU
from base import *
for d in (0,7.5,15,22.5,30):
    q=.02*np.array([cos(d*pi/180),sin(d*pi/180)]); s=slow(EU(q),q); st=sorted([x for x in s if x[0]<=.3],key=lambda x:x[1])[:2]; print("mean order, direction",d,"stream and the fourth:",[round(float(x[1]),4) for x in st])
