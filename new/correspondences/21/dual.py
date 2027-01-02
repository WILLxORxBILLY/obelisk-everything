import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from both import *
def seek(alph):
 start=(1,2,1,2)*2;goal=(1,2,2,1)*2
 seen=[{start:()},{goal:()}];Q=[[start],[goal]]
 for d in range(1,30):
    j=(d-1)%2;F=[]
    for z in Q[j]:
        for a in alph:
            l=a or 1;r=a or 2
            v=e[l][z[0]],e[l][z[1]],e[r][z[2]],e[r][z[3]],u[l][z[4]],u[l][z[5]],u[r][z[6]],u[r][z[7]]
            if v in seen[j]:continue
            seen[j][v]=seen[j][z]+(a,)
            if v in seen[1-j]:return seen[0][v]+seen[1][v][::-1]
            F.append(v)
    Q[j]=F
    if not F:return
    print(d,len(F),flush=True)
COMMON=(4,16,32,16,0,4,1,0,16,32,16)
if __name__=="__main__":
 assert seek([0]+[2**i for i in range(8)])==COMMON
 print(COMMON)
