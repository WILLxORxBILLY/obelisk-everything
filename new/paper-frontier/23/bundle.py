import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
from check import *
from contextlib import redirect_stdout
import io,numpy as np
with redirect_stdout(io.StringIO()):data=compute()
C0=np.array(C);S=np.linalg.cholesky(C0)
M=np.eye(8)
for a in S:M=M@(np.eye(8)-np.outer(a,a))
val,U=np.linalg.eig(M)
def mode(j):
 i=np.abs(val-np.exp(2j*np.pi*j/30)).argmin()
 assert abs(val[i]-np.exp(2j*np.pi*j/30))<1e-8
 u=U[:,i]
 v=u*S[0].dot(u).conjugate()/abs(S[0].dot(u))
 return v.real*2**.5,v.imag*2**.5
p=np.stack([*mode(1),mode(7)[0]],axis=1)
assert np.allclose(p.T@p,np.eye(3))
data['project']={x:np.round(np.array(y)@S@p,8).tolist() for x,y in r.items()}
data['G']=rows
data['scaling']={m:[float(F(alt(m,i),2**(m*(m-1)//2))) for i in range(m//2+1)] for m in range(2,33)}
data['windows']=[int(l.split()[3]) for l in read('windows.txt').splitlines() if l.startswith('total')]
data['perf']=[list(map(int,l.split('|')[0].split())) for l in read('perfect.txt').splitlines() if '|' in l]
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')
page=Path('atlas.html')
page.write_text('\n'.join(x.rstrip() for x in page.read_text().split('\n')))
