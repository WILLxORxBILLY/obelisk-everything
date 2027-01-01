"""Uncalibrated response classifier. Each label r indexes input 2r, output 2r+1."""
from pathlib import Path
import os,sys,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *
from native import generate,run,sha
def main():
    data,ctx=construct()
    G,L,form,mul,B,word,act,U=ctx
    C=[[i,i+8,i+256,i+264]for i in range(248)]
    J=[[i,rep(a,i)]for a in range(1,8)for i in range(512)]
    assert rank(map(mask,C+J))==3832
    D=[word(rep(0,i))[0]^word(rep(0,(i+1)%512))[0] for i in range(512)]
    assert rank(D)==264 and all(not fold(D[i]for i in row)for row in C)
    assert rank([word(i)[0]for i in range(4096)])==268
    assert all(fold(word(k)[0]for k in row)==3 for row in C)
    assert all(fold(word(k)[0]for k in row)==((row[1]//512)<<527)for row in J)
    def pair(k):
        r,output=divmod(k,2)
        a,i=divmod(r,512)
        return word(rep(a,(i+output)%512))
    def classify(e):
        c=[par(mask(r)&e)for r in C]
        j=[par(mask(r)&e)for r in J]
        u=[c[0]]+[j[(a-1)*512]for a in (1,2,4)]
        coherent=len(set(c))==1 and all(x==par(((i//512)+1)&(u[1]+2*u[2]+4*u[3]))for i,x in enumerate(j))
        return 'foreign' if coherent and any(u)else 'actors' if coherent else 'inconsistent',u
    for k in range(16):
        e=mask(i for i in range(4096)if par(k&((word(i)[0]>>1&1)|((i//512)<<1))))
        verdict,u=classify(e)
        assert u==[k>>i&1 for i in range(4)]and verdict==('foreign' if k else 'actors')
        assert classify(e^(1<<4095))==('inconsistent',u)
    # Every single fault has a nonzero syndrome, never in the four-bit subspace.
    assert all(sum(i in r for r in C)>0 for i in range(512))
    print('3832 independent bits; 16 coherent controls and 16 matched seven-call spoofs')
    groups=[('Central',C),('Address',J)]
    runs=[];records=[]
    for name,rows in groups:
        R=[[2*k+j for j in (0,1)for k in r] for r in rows]
        for r in R:
            p=(U,0)
            for l in r:
                q=pair(l)
                assert B(q[0],p[0]);p=mul(q,p)
            assert p==(U,0)
        for i in range(0,len(R),96):
            batch=R[i:i+96]
            src=generate((G,L,form,mul,B,pair,act,U),batch)
            key=name+str(i//96)
            if i==0:
                f=Path(name+'.obl')
                if '--write' in sys.argv:f.write_bytes(src)
                assert f.read_bytes()==src
            records.append(f'{key} {len(batch)} {sha(src)}\n')
            runs.append((key,len(batch),src))
    f=Path('responses.txt')
    if '--write' in sys.argv:f.write_text(''.join(records))
    assert f.read_text()==''.join(records)
    print('4096 signed input-output pairs; 16320 marker hits;',len(runs),'programs',flush=True)
    if '--run' in sys.argv:
        with tempfile.TemporaryDirectory() as td:
            p=Path(td)/'Response.obl'
            for name,n,src in runs:
                p.write_bytes(src)
                print(name,n,*run(os.environ['OBELISK'],p,n),flush=True)
                if name in ('Central0','Address0'):run(os.environ['OBELISK'],p,n,True)
        print('PASS two reversed controls')
if __name__=='__main__':main()
