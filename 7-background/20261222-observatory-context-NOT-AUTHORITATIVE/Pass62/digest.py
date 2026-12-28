from read import *
for i,(k,(u,r,j,l,t,b))in enumerate(get(int(sys.argv[1])),1):
 s=' '.join(b.split())
 print(i,k,u,r,l,(s if len(s)<1000 else s[:500]+' … '+s[-420:]) if r!='C' else s[:65])
