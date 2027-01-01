from fixed import *
def double(r):
 Q,A,gg,P,_=run([r],10)
 cases=[]
 for x in A:
  if not all((x&g).bit_count()==2 for g in gg[0]):continue
  def choices(pos,a,t):
   if not a:
    cases.append(pos);return
   for i in a:
    k=Q[i][0]
    if k<=0 or (k in [1,7] and Q[i][1]!=4):k=0
    if k and k<t:continue
    choices(pos+[i],a-{i},k or t)
  choices([],{i for i,v in enumerate(Q)if x>>i&1},0)
 m=' '.join(map(str,[len(P),10]+[a for b,j,v in P for a in (2*j+b,v)]+sum(cases,[])))
 out=subprocess.check_output([os.environ['CLOSURE']],input=m.encode()).split()
 print('closure',len(cases),len(out))
 if out:print([Q[i]for i in cases[int(out[0])]])
 return len(cases),len(out)
if __name__=='__main__':save('double',[double(L[i]['final']) for i in (1,6)])
