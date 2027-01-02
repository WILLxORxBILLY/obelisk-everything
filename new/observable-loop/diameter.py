from gate import *
def run():
 hot=[{a for a in range(1,256) if B(a,x)} for x in range(256)]
 def mask(it):return sum(1<<i for i in it)
 reach=[mask([x]+[x^a for a in U if a in hot[x]]) for x in range(256)]
 allgrades=(1<<256)-2;setU=mask(U)
 assert all(not(reach[x] & (allgrades^setU if x in U else setU)) for x in range(1,256))
 def join(m,N):
  s=0
  while m:
   a=m&-m;s|=N[a.bit_length()-1];m^=a
  return s
 count=Counter()
 for w in range(1,256):
  if w in U:continue
  N=[v|(1<<(x^w) if w in hot[x] else 0) for x,v in enumerate(reach)]
  for x in range(1,256):
   q=join(N[x],N)
   assert q!=allgrades or w in hot[x]
   assert join(q,N)==allgrades
   count[0]+=1;count[1]+=N[x].bit_count()-1
   count[2]+=q.bit_count()-N[x].bit_count();count[3]+=255-q.bit_count()
 print('all 135 extensions, directed distances',count)
 assert sum(count.values())==135*255*255
 save('distances.json',count)
if __name__=='__main__':run()
