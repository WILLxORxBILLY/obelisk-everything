from decision import *
rows=[(2,b,15,1,0,1,1,0,p) for p,b in product([15,255],[4,1])]
p=D/'Pair.obl'
emit(rows,4,p)
view='left0,left1,left2,left3,local0,local1,local2,local3,credit,keyA,priceA,grant0,listen0,portOk0,live0'
menu=view+',offer1,keyB,priceB'
with p.open('a') as f:
 print(f'refute covers([{view}],select0)',file=f)
 print(f'prove covers([{menu}],select0)',file=f)
 print(f'refute covers([{menu}],next2)',file=f)
 for i in range(4):
  print(f'read fromA{i} = change(select0,next{i})',file=f)
  print(f'prove covers([{view},select0],fromA{i})',file=f)
v,h=run(p)
t={k:v[k] for k in outputs+['next'+str(z) for z in range(4)]}
assert t['select0']==[1,1,0,0] and t['next2']==[0,0,1,0]
(D/'pair.json').write_text(json.dumps(dict(rows=rows,result=t,sha=sha(p.read_bytes()),receipt=h),indent=1))
print(t)
