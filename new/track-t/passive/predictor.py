"""Slow panels only. Compute the rank budget in PREDICT.md."""
from residual import inverse, section, panels, np, smith, here, json
from mirror import bar

def compare(n):
 assert n==64  # the documented precision and machine-size fixture
 a=n.bit_length()-1
 q=2*a+9
 m=2**q
 E=np.eye(n,dtype='int64')
 S,T,P=bar(n,q+a+2,0)
 B,V,D=bar(n,q+a+2)
 k=np.arange(1,n+1)[:,None];w=k&-k
 cuts=np.vstack([np.diff(E,axis=0),E[-1:]])
 Z=cuts@S//w
 L=T@inverse(Z,m*n)%(m*n)
 assert not (L%w.T).any()
 L=L//w.T@cuts%m
 assert not ((L@S-T)%m).any()
 W=((V-T)//n-L@((B-S)//n))%m
 U,_,_=section(W,q)
 assert not ((W@U-4*E)%m).any()
 A=W@D@U%m
 assert (A%4==0).all()
 L=L*4%m
 # physical V = B+S_I
 G=4*D%m
 R,_,_=panels(n,q,True)
 Wall=(R[:,n:]+B)%m
 project=E.copy();project[-1]-=1
 J=E[::-1]
 U2=U%(m//4)
 # T_j=(Wall@G^j) U/(16n), diff after predictor
 v0=Wall@U2%m
 W1=Wall@G%m
 v1=W1@U2%m
 p0,p1=E*0,E
 r=E
 stack=[]
 # top n rows
 top=(v1-L@v0)%(64*n*n)
 b=4*n
 for j in range(2,n+2):
  r=r@A%m
  p0=(L@p0-r@L)%m
  p1=(L@p1+r)%m
  W1=W1@G%m
  dw=project@(W1@U2-p0@v0-p1@v1)%(64*n*n)
  f=np.hstack([(project@z-J@project@z@J)@cuts[:-1].T for z in [p0,p1]])%b
  if not (f.any() or dw.any()):continue
  stack.append((f,dw))
 c=np.vstack([f for f,_ in stack])
 d=np.vstack([top]+[d for _,d in stack])
 R=np.hstack((np.vstack((np.zeros_like(stack[0][0]),16*n*c)),d))
 ans=dict(n=n,commutator=smith(c,b),wall=smith(d,64*n*n),
          together=smith(R,64*n*n),nonzero_blocks=len(stack))
 print(ans)
 (here/'predictor.json').write_text(json.dumps(ans,indent=1)+'\n')

if __name__=='__main__':
 compare(64)
