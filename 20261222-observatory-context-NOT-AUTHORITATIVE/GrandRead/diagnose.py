from agency import *
A=json.load(open('visible.json'))
def walk(X,word):
 codes=[()for x in X]
 for a in word:codes=[r+(b,)for r,b in zip(codes,probe(X,a))];X=step(X,a)
 return X,codes
def halfpaths(X,d,back=False):
 D={(X,(0,)*len(X)):()}
 for _ in range(d):
  new={}
  for (v,c),p in D.items():
   for a in range(4):
    seen={}
    bits=probe(v,a)
    w=step(v,a)
    if back:w=step(w,a)
    t=tuple(seen.setdefault((i,b),len(seen))for i,b in zip(c,bits))
    new.setdefault((w,t),p+(a,))
  D=new
 return D
def diagnosis(X,Y):
 for n in range(24):
  back={}
  for (v,c),s in halfpaths(Y,n//2,True).items():
   back.setdefault(v,[]).append((c,s))
  for (v,c),p in halfpaths(X,n-n//2).items():
   for d,t in back.get(v,[]):
    if len(set(zip(c,d)))==len(X):return p+t[::-1]
 raise ValueError()
def study(z):
 Y=tuple(tasks[z['i']]['menu'])
 X,c=walk(Y,z['prefix']);rows=[]
 for r,(to,paths)in enumerate(z['tails']):
  sub=lambda x:tuple(v for v,b in zip(x,c)if b[-1]==r)
  W=sub(Y);Z,_=walk(sub(X),to)
  for a in acts(z['mask']):
   T=intervened(Z,a);p=diagnosis(T,W);V,codes=walk(T,p)
   assert V==W and len(set(codes))==len(W)
   print(r,a,len(p),p)
   rows.append(dict(branch=r,act=a,worlds=W,received=T,word=p,rows=codes))
 return rows
if __name__=='__main__':
 rows=study(A[136]);Path('diagnostics.json').write_text(json.dumps(rows,indent=1))
