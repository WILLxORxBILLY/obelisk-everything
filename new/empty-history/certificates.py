from history import *
import subprocess
from collections import Counter
pairs=list(it.combinations(X,2))
def mask(g):return sum(1<<pairs.index(t)for t in edges(g))
def main():
 root=tally['tree'];d={root:0};Q=[root]
 for i in Q:
  for a,k,j,_ in T[i]['edges']:
   if j not in d:Q.append(j);d[j]=d[i]+1
 assert [i for i in Q if d[i]>=9]==[0]
 txt=str(mask(G))+'\n'+''.join(f"{mask(g['rows'])} {d[i]}\n"for i,g in enumerate(T))
 r=subprocess.check_output([os.getenv('SOLVER','./certificates')],input=txt.encode())
 out=[]
 for l in r.decode().splitlines():
  n,k,c,m=map(int,l.split())
  out.append(dict(size=n,forced=k,count=c,probes=[t for i,t in enumerate(pairs)if m>>i&1]))
 save('certificates',dict(frontier=out,radius=Counter(d.values())))
 print(r.decode())
if __name__=='__main__':main()
