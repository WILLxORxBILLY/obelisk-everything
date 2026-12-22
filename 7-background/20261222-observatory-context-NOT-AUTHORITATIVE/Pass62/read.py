from review import *
import sys,hashlib
L=json.load(open('lineage.json'))['records']
def get(n):
 r=L[int(n)-1];return ([(r['parent'][:8],z) for z in rows(r['parent'])[:r.get('inherited',0)]] if r.get('inherited') else [])+[(r['id'][:8],z) for z in rows(r['id'])]
if __name__=='__main__':
 n=sys.argv[1];s=get(n)
 print(L[int(n)-1]['name'],len(s))
 for i,(k,(u,r,j,l,t,b)) in enumerate(s,1):
  if len(sys.argv)>2 and not int(sys.argv[2])<=i<=int(sys.argv[3]):continue
  print(i,k,u,r,l,b)
