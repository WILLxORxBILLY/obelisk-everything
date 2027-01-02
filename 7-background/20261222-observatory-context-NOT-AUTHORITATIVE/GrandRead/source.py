from inventory import *
D=json.load(open('corpus.json'))
def whole(k):
 b=(P('history')/k).read_bytes()
 extra=P('history/add'+k)
 if k in ['1','2','3']:b+=extra.read_bytes()
 if k in ['9','12','13']:
  a=extra.read_bytes()
  matches=list(re.finditer(rb'(?m)^\d+ \d+\.\d+\.\d+ [UAC] ',a))
  for j,m in enumerate(matches):
   old=m.group(0)+b'[withheld]\n'
   assert b.count(old)==1
   b=b.replace(old,a[m.start():matches[j+1].start()if j+1<len(matches)else len(a)])
 assert sha(b)==D[k]['hash'],k
 s=b.decode();i=0;v=[]
 for n,key,r,h,size,status in D[k]['rows']:
  head=f'{n} {key} {r} ';assert s.startswith(head,i),(k,n)
  i+=len(head)
  if status=='excluded':size=len('[excluded]')
  part=s[i:i+size];i+=size
  assert s[i]=='\n' and (status=='excluded'or sha(part)==h),(k,n,status)
  v.append([key,r,part]);i+=1
 assert i==len(s)
 return v
if __name__=='__main__':
 for k in D:whole(k)
 print(len(D),sum(len(x['rows'])for x in D.values()))
