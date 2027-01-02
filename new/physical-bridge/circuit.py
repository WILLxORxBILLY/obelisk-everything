"""Generate a transient wave model. Each G pair realizes one lossless gyrator."""
from bridge import *
import tempfile
plan=next(plans())
launch=np.array([-1,0,-1,0,1,0,1]+[0]*9)
assert not (np.array(bank(E),int)@launch).any()
loss=np.sqrt(13/14)
def build(groups,tag):
 lines=['Obelisk | equal-delay reflection test | '+tag,'.options reltol=1e-8 abstol=1e-12 vntol=1e-10']
 for i,x in enumerate(launch):
  lines.append(f'V{i} p{i} 0 PULSE(0 {x} 1n 0.5n 0.5n 3n 1000n)')
 for k,g in enumerate(groups):
  M=np.array(bank(g),int)
  for i in range(16):
   u=f'{k}_{i}'
   a=f'v(l{k-1}_{i})' if k else f'(v(p{i})+{loss:.16f}*v(l{len(groups)-1}_{i}))'
   lines.extend([f'Ba{u} a{u} 0 v=2*{a}',f'Rin{u} a{u} x{u} 1'])
   for j,h in enumerate(M[i]):
    if h:lines.append(f'G{u}_{j} x{u} 0 x{k}_{j} 0 {-h/2:g}')
   lines.extend([f'Bout{u} o{u} 0 v=2*v(x{u})-v(a{u})',f'Rout{u} o{u} t{u} 1',
                 f'T{u} t{u} 0 l{u} 0 Z0=1 TD=10n',f'Rend{u} l{u} 0 1'])
 nodes=' '.join(f'v(a0_{i})' for i in range(16))
 lines+=['.control','set wr_singlescale','set numdgt=15',f'tran 0.1n {13*len(groups)*10+6}n',
         'wrdata waves.txt '+nodes,'quit','.endc','.end']
 path=Path(tag+'.cir');path.write_text('\n'.join(lines)+'\n')
 return path.resolve()
def trace(groups,tag):
 path=build(groups,tag)
 with tempfile.TemporaryDirectory() as tmp:
  r=subprocess.run([os.getenv('NGSPICE','ngspice'),'-n','-b',str(path)],cwd=tmp,capture_output=True)
  assert r.returncode==0 and b'aborted' not in r.stderr,(r.stderr[-400:],r.stdout[-300:])
  Y=np.loadtxt(Path(tmp)/'waves.txt')
 v=launch.astype(float);U=np.array(route(groups),float)
 out=[]
 for j in range(14):
  t=j*len(groups)*10+3
  a=Y[np.argmin(abs(Y[:,0]*1e9-t)),1:]/2
  assert np.max(abs(a-v))<1e-6,(tag,j,a,v)
  yy=(a@J[L]@a)/(a@a)
  out.append([j,round(a@a/4,6)]+np.round(yy+0.,6).tolist())
  v=loss*U@v
 return out
if __name__=='__main__':
 result={k:trace(g,k) for k,g in [('One',[E]),('Three',plan)]}
 assert result['One'][1][2]==1 and result['Three'][1][2]==0.58213
 (data/'spice.json').write_text(json.dumps(result).replace('-0.0,','0.0,').replace('-0.0]','0.0]')+'\n')
 print('ngspice | 28 frames × 16 voltage comparisons passed')
