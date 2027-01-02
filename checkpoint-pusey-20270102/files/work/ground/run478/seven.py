import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
from links import *
from multiprocessing import Pool
def look(a):
    R=rings(a)
    if not R: return None
    A=Q.bits(a); allR=all(silent_all(A,x) for x in R)
    if not allR: return ('no',S.ellis(a),None)
    P=left(a)[2]; return ('turn' if all(silent_all(A,x) for x in P) else 'no',S.ellis(a),a)
if __name__=='__main__':
    L=list(S.linked(7)); print('linked starts of 7',len(L),flush=True)
    with Pool(4) as p: r=p.map(look,L,chunksize=8)
    c={}; ex=[]
    for x in r:
        k=('no even ring',) if x is None else x[:2]; c[k]=c.get(k,0)+1
        if x and x[0]=='turn' and x[1]: ex.append(x[2])
    print(c); print('examples',ex[:3])
