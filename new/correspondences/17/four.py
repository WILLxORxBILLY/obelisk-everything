"""All sixteen twists, two different query menus, exact positive readouts."""
from pathlib import Path
import sys,os,json,subprocess,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *
from native import product as prod,sha,vec,inv,sign
def make(ctx):
    G,L,form,mul,B,word,_,U=ctx
    fixed=[3]+[1<<i for i in range(527,530)]
    assert rank(fixed)==4
    def Phi(p,k):
        x,s=p
        s^=par(((x>>1&1)|((x>>527)<<1))&k)
        for j,g in enumerate(G[:527]):
            if par(x&g):s^=par(L[j]&x);x^=1<<j
        return x,s
    def lit(x,s):
        st=lambda x,c:''.join(c if x>>i&1 else 'I'for i in range(530))
        t='word("'+st(x,'X')+'","'+st(form(x),'Z')+'")'
        return prod('neg',t)if s else t
    decl={};payload=[];res=[];guards=[]
    def atom(p):
        if p not in decl:decl[p]='a'+str(len(decl))
        return decl[p]
    for mode in range(2):
        menu=([(1,0)]+[(1^j,0)for j in fixed] if not mode else
              [word(i)for i in [0,8,256,264,512,1024,2048]])
        grades=[x for x,s in menu]
        assert all(par(x&form(x))for x in grades)
        assert rank(grades)==len(menu)==rank(grades+fixed)
        for k in range(16):
            image=[Phi(p,k)for p in menu]
            for b in range(4):
                if mode and b==0:
                    run=menu[:4]+image[:4];seed=(U,0)
                else:
                    j=b+1+2*mode
                    run=[menu[0],image[0],image[j],menu[j]]
                    seed=word(1) if mode else (8,0)
                p=seed;r=atom(p)
                for w in run:
                    guards.append(B(w[0],p[0]))
                    p=mul(w,p);r=prod(atom(w),r)
                assert p==(seed[0],seed[1]^(k>>b&1))
                name='r'+str(len(res))
                payload.append(name+' = '+prod(inv(atom(seed)),r))
                res.append(name)
    assert all(guards)
    want=[i>>b&1 for mode in range(2)for i in range(16)for b in range(4)]
    a=['model Four { port [p,q] compare = [[0,1],[1,0]] }','neg = word("-'+'I'*530+'")']
    a+=[name+' = '+lit(*p)for p,name in decl.items()]+payload
    a+=['read observed = '+vec(map(sign,res)),'read expected = '+str(want),'prove covers(observed,expected)']
    return ('\n'.join(a)+'\n').encode(),want
def main():
    src,w=make(construct()[1])
    print('5 prepared / 7 roster, markers 16 / 20. 16 twists, 128 closed returns.',sha(src))
    if '--write' in sys.argv:Path('Four.obl').write_bytes(src)
    assert Path('Four.obl').read_bytes()==src
    if '--run' in sys.argv:
        r=subprocess.run([os.environ['OBELISK'],'run','Four.obl'],capture_output=True)
        assert r.stdout,r.stderr[:300]
        a=json.loads(r.stdout)['payload']
        assert a['input']['source_sha256']==sha(src)
        v=a['result']['values']
        assert a['result']['all_satisfied'] and v['observed']==w
        for j,b in enumerate(w):
            q=v['r'+str(j)]
            assert q['x']==q['z']=='0'*530 and q['phase']==2*b
        print('native all signs and both residual masks exact, leaves',a['result']['occurrences']['total_leaf_occurrences'])
if __name__=='__main__':main()
