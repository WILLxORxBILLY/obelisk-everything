"""A radial perturbation preserving both null spaces and all first-order contacts."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'kernel'))
import check as k
from fractions import Fraction as Q
def perturbed(e):
    K=k.inputs()
    def add(n,i,j,v):
        K[n][i,j]=K[n].get((i,j),k.ZERO)+e*v
    i0,i1,i2=[(0,0,j) for j in range(3)]
    d={'A':Q(-1,3),'B':Q(-4,3),'C':Q(25,3),'D':Q(2),'E':Q(2)}
    add('G',i2,i2,Q(9,5))
    for name,lev,scale,left,right in k.maps():
        if lev or name not in d:continue
        w=int(name=='E')
        p=(0,0,w)
        add(name,p,p,d[name])
        def feature(L):
            for n,c,j in L:
                if n=='T':yield (1,1,w+j),Q(3*c,2)
                else:yield (0,0,w+j),Q(c)
        for i,a in feature(left):
            for j,b in feature(right):
                add('G',i,j,-scale*d[name]*a*b)
    return K
def check(e,K):
    for axis in range(3):k.contact(K,axis,e)
    blocks=k.blocks(K)
    a=('I',0,0,2)
    blocks[0][a,a]-=e*Q(9,5)
    for level,block in sorted(blocks.items()):k.positive(level,block)
def write(e,K,path):
    if not path:return
    out={'K':{},'shift':str(e)}
    for n,T in K.items():
        fs=sorted(set(x for pair in T for x in pair))
        out['K'][n]=[fs,[[fs.index(x),fs.index(y),str(v.a),str(v.b)] for (x,y),v in T.items() if x<=y]]
    Path(path).write_text(json.dumps(out))
if __name__=='__main__':
    e=Q(sys.argv[2])
    K=perturbed(e)
    check(e,K)
    write(e,K,sys.argv[3] if len(sys.argv)>3 else None)
