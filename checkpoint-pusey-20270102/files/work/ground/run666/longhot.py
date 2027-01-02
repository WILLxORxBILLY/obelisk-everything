import sys; sys.path.insert(0,'.'); sys.dont_write_bytecode=True
from multiprocessing import Pool
import EachOnceScan as E
if __name__=='__main__':
    J=[('B',201,6000,1),('C',202,6000,1),('A',203,6000,1),('B',204,6000,0)]
    with Pool(4) as p:
        for j,(c,e) in zip(J,p.imap(E.run,J)): print(j,'mean',round(c[0],4),'cost',[round(x,4) for x in c[1:]],'+-',[round(float(x),4) for x in e[1:]],'ratio',round(c[2]/c[1],2),flush=True)
