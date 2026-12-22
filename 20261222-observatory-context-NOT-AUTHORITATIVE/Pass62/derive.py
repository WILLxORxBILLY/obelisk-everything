from check import *
import re
def build(r):
 n=r['n'];s=Path(r['path']).read_text()
 def expand(names,values,prefix):
  nonlocal s
  out=[]
  for j,k in enumerate(names):
   col=[x[j] for x in values]
   if max(col)<=1:out.append(k);continue
   for i in range(max(col).bit_length()):
    name=prefix+str(j)+'b'+str(i)
    s+=kernel.col(name,[(z>>i)&1 for z in col])+'\n'
    out.append(name)
  return out
 keys=expand(r['recordColumns'],r['records'],'entryReading')+['extraBit'+str(i)for i in range(r['width'])]
 answers=expand(r['targetColumns'],r['answers'],'answerReading')
 s+=kernel.col('allCases',[1]*len(r['records']))+'\n'
 for j,b in enumerate(answers):
  s+=f'decoder{j} = derive([{",".join(keys)}],{b})\n'
 v,h=kernel.run(s,'.');terms=[]
 for j,b in enumerate(answers):
  o=v[f'decoder{j}'];exp=o['expr']
  exp=re.sub(r'read\((\d+)\)',lambda m:keys[int(m[1])],exp)
  exp=exp.replace('bit(0)','other(allCases,allCases)').replace('bit(1)','allCases')
  terms.append(dict(target=b,formula=exp,cost=o['tree_change_cost']))
  s+=f'read prediction{j} = {exp}\nprove force(allCases,1,other(prediction{j},{b}),0)\n'
 p=Path(f'decoders/{n}.obl');p.write_text(s);result=run(p);assert result
 return dict(n=n,keys=keys,terms=terms,**result)
Path('decoders').mkdir(exist_ok=True);a=[]
for r in json.load(open('repairs.json')):
 try:a.append(build(r))
 except Exception as e:print(r['n'],str(e)[:120])
Path('derived.json').write_text(json.dumps(a,indent=1))
print('decoded',len(a),sum(len(r['terms'])for r in a))
