# Agent-written, 2026-12-24. Run in this folder: python3 -I all_pairs.py <path to obelisk-lang>. About one second.
import glob,subprocess,re,itertools,os
import sys,tempfile
B=sys.argv[1]; T=tempfile.mkdtemp()+'/'
def run(src,n):
    open(T+n,'w').write(src); return subprocess.run([B,'run',T+n],capture_output=True,text=True)
tot=c=0
for f in sorted(glob.glob('1[0-3]-*.obl')):
    L=open(f).read().split('\n')
    for i,l in enumerate(L):
        m=re.match(r'(prove|refute) (.*)',l)
        if m: M=L[:]; M[i]=('refute ' if m[1]=='prove' else 'prove ')+m[2]; tot+=1; c+=run('\n'.join(M),'s.obl').returncode!=0
print('claims turned round',tot,'refused',c)
# every ordered pair of the ten lines, in all four directions: compose is accepted in some direction exactly when they share one port
head=open('10-When.obl').read().split('case lines')[0]; P='ABCDE'; L=[a+b for a,b in itertools.combinations(P,2)]; s=head; n=0; exp=0
for x in L:
    for y in L:
        any_=0
        for u in (x,x[::-1]):
            for v in (y,y[::-1]):
                ok=u[1]==v[0] and u[0]!=v[1]; any_|=ok; s+=('prove' if ok else 'refute')+f' compose(l_{u.lower()}, l_{v.lower()})\n'; n+=1
        assert bool(any_)==(len(set(x)&set(y))==1); exp+=any_
r=run(s,'all.obl'); print('compose, all',n,'directions of 100 pairs: as said',r.returncode==0,r.stderr[:200],'| pairs that can act',exp)
s=head+'case lines = ['+', '.join(l.lower() for l in L)+']\nread none = [0,0,0,0,0,0,0,0,0,0]\n'; n=0
for x in L:
    k=x.lower(); s+=f'case t_{k} = ['+', '.join(f'turn({k}, {y.lower()})' for y in L)+']\n'
    r_=[''.join(sorted(set(x)^set(y))).lower() if len(set(x)&set(y))==1 else y.lower() for y in L]; s+=f'case c_{k} = ['+', '.join(r_)+']\n'
    for y in L: s+=f'prove force(none, 0, other(compare({y.lower()}, t_{k}), compare({y.lower()}, c_{k})), 0)\n'; n+=1
r=run(s,'t.obl'); print('turn gives the composed line, or leaves the target, for all 10 actors on all 10 targets, seen by all 10 probes:',r.returncode==0,n,r.stderr[:200])
# 11: the condition in the file against the comparison itself, for all 16 rules
Bf=lambda u,v:(u[0]&v[1])^(u[1]&v[0]); X=[(0,0),(1,0),(0,1),(1,1)]; a=(1,0); ok=True
for i in range(16):
    f=dict(zip(X,[i>>3&1,i>>2&1,i>>1&1,i&1])); st=lambda x:(x[0]^(a[0]&f[x]),x[1]^(a[1]&f[x]))
    ok&=all(Bf(st(x),st(y))==Bf(x,y) for x in X for y in X)==(f[X[0]]==0 and f[X[1]]==0 and f[X[2]]==f[X[3]])
print('the condition in 11 is the same as keeping all comparisons, for all 16 rules:',ok)
