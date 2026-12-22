from study import *
def adaptive(T,mode):
 @lru_cache(None)
 def can(t,c,k):
  if sum(x>=0 for x in c)<2:return ''
  if k==0:return None
  for j in range(4):
   vals,succ=zip(*(M[w][j] for w in t))
   child={}
   for r in ([0,1,2] if mode=='erase' else [0,1]):
    cc=tuple(max(-1,a-int(u!=r)*(1 if r==2 or mode=='flip' else 2)) for u,a in zip(vals,c))
    if max(cc)<0:continue
    child[r]=can(succ,cc,k-1)
    if child[r] is None:break
   else:return [j,child]
  return None
 for k in range(14):
  result=can(T,(1,)*4,k)
  if result is not None:
   can.cache_clear()
   return k,result
if __name__=='__main__':
 z={}
 for p,b in product(['12','21'],range(2)):
  for mode in ['erase','flip']:
   result=adaptive(checkpts(p,b),mode);print(p,b,mode,result[0],flush=True);z[p+str(b)+mode]=result;dump('adaptive.json',z)

