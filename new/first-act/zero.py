"""Test a response on inputs with identical one- and two-register marginals."""
from probes import *
def main():
 span={0};basis=[]
 for g in Z:
  if g not in span:
   basis.append(g);span|={x^g for x in span}
 assert len(basis)==8 and len(span)==256
 tests=[[B(g,x)for x in V]for g in basis]
 # The calibrated grades must exclude post-composition by a nontrivial hidden sign.
 req=dict(op='finite',input=dict(records=[0]*256,targets=list(V),probes=tests))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==8
 witnesses=[]
 for g in basis:
  a,=[x for x in V if all(B(x,y)==(y==g)for y in basis)]
  assert np.array_equal(J[a]@J[g]@J[a].T,-J[g])
  witnesses.append(a)
 h=['model Calibration { case 256 }','read label = '+vec(V)]
 names=['g'+str(g) for g in basis]
 for n,v in zip(names,tests):h.append('read '+n+' = '+vec(v))
 checks('Calibrate',h,[(True,'covers('+vec(names)+',label)')]+[(False,'covers('+vec(y for y in names if y!=n)+',label)')for n in names])
 # Decode three correlated sign sectors with entirely mixed lower marginals.
 # Sparse signed matrices verify the identity and partial trace for each basis grade.
 u,v,w=np.indices((16,16,16)).reshape(3,-1)
 dst=256*(u^v^w)+16*(u^v)+(u^w)
 lane=np.abs(J).argmax(axis=1);sign=J.sum(axis=1)
 for g in [0]+Z:
  x,y,z=lane[g,u],lane[g,v],lane[g,w]
  val=sign[g,u]*sign[g,v]*sign[g,w]
  for a,b,c,r,s,t in [(u,v,w,x,y,z),(w,u,v,z,x,y),(v,w,u,y,z,x)]:
   partial=np.zeros((256,256),dtype=np.int64)
   mask=(a==r)
   np.add.at(partial,(16*s[mask]+t[mask],16*b[mask]+c[mask]),val[mask])
   if g:assert not partial.any()
   else:assert np.array_equal(partial,16*np.eye(256))
  # Output after discarding two transformed address registers.
  src=dst;tar=dst[256*x+16*y+z]
  mask=(src%256==tar%256)
  assert mask.all()
  out=np.zeros((16,16),dtype=np.int64)
  np.add.at(out,(tar//256,src//256),val)
  assert np.array_equal(out,256*J[g])
 # Role of omitted occurrence: two hits restore the grade. Keep a separate birth bit.
 h=base+['case x = [p1,turn(p0,p1),turn(p0,turn(p0,p1))]',
  'read seen = compare(p1,x)','read started = [0,1,1]','read zero = [0,0,0]']
 checks('Return',h,[(True,'force(seen,1,started,1)'),(False,'force(seen,0,started,0)'),
   (False,'force(seen,0,started,1)'),(False,'covers([seen],started)'),(False,'covers([zero],started)')])
 save('marginals',dict(axes=basis,omitted_witnesses=witnesses,partial_blocks=3*(1+len(Z)),decoded=1+len(Z),core=dict(request=req,reply=reply)))
 print('PASS',basis,witnesses)
if __name__=='__main__':main()
