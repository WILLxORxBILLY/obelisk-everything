from inventory import *
import itertools
def letta():
 a=json.load(open('../GrandFinal/letta.json'))
 for i in range(279,288):
  q=[]
  for j,l in enumerate(open(a[i]['file']),1):
   x=json.loads(l)
   if x['kind'] in ('user','assistant'):q.append([j,x.get('timestamp'),f'L{i}.{j}',x['kind'],x.get('text','')])
  assert len(q)==len(a[i]['rows'])
  yield 'L'+str(i),q
def allowed(i,k):
 return not (i==18 and k>162 or i==21 or i==22 and k>=47 or i==67 and 115<=k<=118 or i in(133,135) and 54<=k<=62 or i==136)
def main():
 records={};audit=[];D=P('history')
 for i,q in itertools.chain(pull(),hermes(),letta()):
  lines=[];olds=[];rows=[];extras=[]
  for n,(o,t,l,r,s) in enumerate(q,1):
   hdr=f'{n} {l} {r} '
   prev=isinstance(i,int)and (i in red or int(l.split('.')[0])in red or re.search(r'cryptanaly|cryptograph|ECDLP|ECDH|ML-KEM|break.*RSA|RSA.*attack|factoring integers|P vs NP|sk-[\w-]{20,}|BEGIN PRIVATE KEY',s,re.I))
   if isinstance(i,int):olds.append(hdr+('[withheld]'if prev else s)+'\n')
   body=protect(s) if allowed(i,n)else '[excluded]'
   status='excluded' if body=='[excluded]'else 'private token removed' if body!=s else 'restored'if prev else 'complete'
   lines.append(hdr+body+'\n')
   rows.append([n,l,r,sha(s),len(s),status])
   if prev and status=='restored':extras.append(lines[-1])
  if isinstance(i,int):assert sha(''.join(olds))==A[i-1]['hash'],i
  txt=''.join(lines);p=D/str(i)
  if i in (9,12,13):
   if extras:(D/('add'+str(i))).write_text(''.join(extras))
  elif p.exists()and p.read_bytes()==txt.encode():pass
  else:p.write_bytes(txt.encode())
  records[i]=dict(name=A[i-1]['title'] if isinstance(i,int)else str(i),hash=sha(txt),rows=rows)
  print(i,len(q),len(txt),dict(collections.Counter(r[-1]for r in rows)),flush=True)
 P('positions.json').write_text(json.dumps(records,ensure_ascii=False))
if __name__=='__main__':main()
