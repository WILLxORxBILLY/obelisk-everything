import sys; sys.path.insert(0,'.'); sys.dont_write_bytecode=True
from multiprocessing import Pool
import numpy as np, EachOnceScan as E
for b in (.35,.42,.45,.48): E.W['b%s'%b]=lambda F,b=b: 1+2*b*np.cos(F)
if __name__=='__main__':
    J=[('b%s'%b,300+i,1000,0) for i,b in enumerate((.35,.42,.45,.48))]
    with Pool(4) as p:
        for j,(c,e) in zip(J,p.imap(E.run,J)): print(j[0],'mean',round(c[0],3),'cost',[round(x,3) for x in c[1:]],'+-',[round(float(x),3) for x in e[1:]],'ratio',round(c[2]/c[1],2))
