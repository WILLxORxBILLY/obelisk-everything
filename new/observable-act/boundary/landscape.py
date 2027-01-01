"""Derive a passive realization. Exact checking is standard library only.
Run with --search to solve the discovery LP again (optional SciPy)."""
from synthesis import *
db=json.load(open('data/policy.json'))
masks=[i for i in range(1,256) if i.bit_count()<=2]
coefficients={
 'Plus':[-4,5,5,-5,-5,5,5,5,0,5,1,-3,0,0,0,-18,3,0,0,5,-4,8,4,2,2,2,2,4,-18,3,5,0,0,-4,-16,4],
 'Minus':[0,4,2,-10,-6,9,4,2,-2,9,11,5,0,4,0,-2,5,-5,7,0,2,-1,1,2,-6,2,0,-2,-2,5,0,7,-5,2,-9,-2]}
def pack(z):return sig(z[0]^128)|(sig(z[1])<<4)
def twice(z,key):return sum(c*dot(pack(z),m) for c,m in zip(coefficients[key],masks,strict=True))
def contacts(key):
 v=db[key]
 # Preserve first occurrence in canonical prefix order.
 for z,menu in {tuple(z):m for z,m in zip(v['states'],v['menus'])}.items():
  for a in V:
   yield z,a,transition(z,a),int(a in menu)
def inequalities(both):
 ms=[i for i in range(1,512 if len(both)==2 else 256) if i.bit_count()<=2]
 for key in both:
  bit=256*int(key=='Minus')
  for z,a,t,ok in contacts(key):
   if t!=z:
    # row * c >= ok, after scaling to minimum grant drop 1
    yield [(2*ok-1)*(dot(pack(z)|bit,m)-dot(pack(t)|bit,m)) for m in ms],ok,[key,z,a,t]
def discover():
 import numpy as np
 from scipy.optimize import linprog
 for key in coefficients:
  rows,ys,_=zip(*inequalities([key]));A=-np.array(rows);b=-np.array(ys)
  n=len(masks);M=np.hstack([A,-A])
  r=linprog(np.ones(2*n),M,b,M[b==-1],b[b==-1])
  assert r.success
  print(key,'candidate twice-energy coefficients',np.round(2*(r.x[:n]-r.x[n:]),6))
 rows,ys,_=zip(*inequalities(list(coefficients)))
 r=linprog(np.ones(len(ys)),A_eq=np.vstack((np.array(rows).T,ys)),b_eq=[0]*len(rows[0])+[1])
 assert r.success
 print('joint obstruction',[(i,float(v)) for i,v in enumerate(r.x) if v>1e-6])
def run():
 # Dual certificate against any single quadratic on (p,w,desired sign).
 allrows=list(inequalities(list(coefficients)))
 weights={5:2,16:2,41:2,47:1,50:1,57:2,73:2,93:2,119:2,120:2,144:2,147:4,150:2,166:1,169:1,171:2,178:4,185:2,224:2,227:2}
 assert all(sum(w*allrows[i][0][j] for i,w in weights.items())==0 for j in range(45))
 assert sum(w*allrows[i][1] for i,w in weights.items())==34
 result=dict(masks=masks,twice=coefficients,dual=[[i,w,*allrows[i]] for i,w in weights.items()])
 cases=[]
 for key in coefficients:
  def drop(z,a):return twice(z,key)-twice(transition(z,a),key)
  def descend(z):
   choices=[a for a in V if drop(z,a)>0]
   if not choices:return ['']
   return [a+r for a in choices for r in descend(transition(z,a))]
  words=descend(start)
  assert sorted(words)==sorted(db[key]['words'])
  edge=[]
  for z,a,t,ok in contacts(key):
   d=drop(z,a)
   assert (d==2 if ok else d<=0)
   edge.append([z,a,t,ok,d])
   cases.append((int(key=='Minus'),ord(a)-65,twice(z,key)-twice(start,key)+18,d,ok))
  hist=Counter(i[-1] for i in edge)
  print(key,'twice-drop histogram',sorted(hist.items()),'origin',twice(start,key))
  result[key]=dict(edges=edge,routes=words,origin=twice(start,key))
 sign,actor,level,drops,grant=map(list,zip(*cases))
 code=ids(drops)
 core('slope',code,grant)
 native('Slope',dict(target=sign,actor=actor,level=level,slope=code,grant=grant),[
  (0,'covers([target,level,actor],grant)'),(1,'covers(slope,grant)'),
  (1,'force(slope,'+str(code[drops.index(2)])+',grant,1)'),
  (1,'force(slope,'+str(code[drops.index(0)])+',grant,0)')])
 result['slopeCode']={v:d for v,d in zip(code,drops)}
 save('energy.json',result)
if __name__=='__main__':
 if '--search' in sys.argv:discover()
 run()
