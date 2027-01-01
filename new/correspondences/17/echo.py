"""Two black-box calls, four marker hits. Check whole grade schedule, issue signed hit paths."""
from pathlib import Path
import os,sys,json,tempfile,subprocess
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *
from native import vec,sign,product as prod,inv,sha
def verify(ctx):
    G,L,form,mul,B,word,act,U=ctx
    Y,A,F,d,_=carrier()
    q=lambda x:par(x&form(x))
    assert fold(word(i)[0] for i in bits(powdiff(263)))==12
    assert [i for i in range(527) if B(12,1<<i)]==[0,1]
    assert [i for i in range(527)if par(A[i]&row(1<<(2*d),d))]==[1]
    y=int('480000000000000000000000000000000000000000000000000000000000000038000010003003975abc76657c35e1e6aaad9993f8ad9394aaa1ffe1f4a1e1eaaa8463',16)
    assert par(row(y,d)&Y[0])
    z=y
    for a,f in zip(A,F):z^=a*par(f&z)
    assert z^y==Y[0]
    assert all(q(1<<i)for i in range(527))
    def step(x):
        hits=[]
        for i,g in enumerate(G[:527]):
            if par(g&x):hits.append(i);x^=1<<i
        return x,hits
    assert step(12)[0]==15 and step(15)[0]==12
    p,h0=step(1);r,h1=step(2)
    assert p^r==3 and h0==h1 and len(h0)==263
    grades=[1,p,r,2];M=8
    for x in grades:
        assert B(x,M)
        M^=x
    assert M==8
    # Probe and word basis for the missing action.
    print('Wall witness',hex(y),'R = 12, c = 3. Oracle calls on 1 and 2 in actor coordinates.')
    print('two advances',2*527,'effective',2*len(h0),'marker',4,'first and last hits',h0[:3],h0[-3:])
    return G,L,set(h0),grades+[8]
def build(G,L,hits,V):
    def name(j):return 'p'+str(j)
    def w(j):return 'w'+str(j)
    def lit(x,c):return ''.join(c if x>>i&1 else 'I'for i in range(527))
    ports=vec(map(name,range(5)))
    mat=[[par(fold(G[i]for i in bits(x))&y)for x in V]for y in V]
    lines=['model Echo { port '+ports+' compare = '+str(mat)+' }']
    for j in sorted(hits|{0,1,3}):lines.append(w(j)+' = word("'+lit(1<<j,'X')+'","'+lit(L[j],'Z')+'")')
    # External character control, anti-commutes only with the second raw actor.
    lines+=['dualprobe = word("'+lit(2,'Z')+'")','alt = enact(dualprobe,enact(w1,dualprobe))']
    ends=[];ws=[]
    for k in range(2):
        a=w(k)
        for j in sorted(hits):
            h='a'+str(k)+'x'+str(j)
            lines.append(h+' = '+prod(w(j),a))
            a=h
        ws.append(a)
    v='alt'
    for j in sorted(hits):
        h='b'+str(j);lines.append(h+' = '+prod(w(j),v));v=h
    g='p4';guards=[]
    for j,actor in enumerate(['p0','p1','p2','p3']):
        guards.append('compare('+actor+','+g+')')
        lines.append('m'+str(j)+' = turn('+actor+','+g+')')
        g='m'+str(j)
    lines+=['read gates = '+vec(guards),'read restored = '+vec('compare(other('+g+',p4),'+name(j)+')'for j in range(5))]
    for j,end in enumerate([ws[1],v]):
        a='w3'
        for z in ['w0',ws[0],end,'w1']:a=prod(z,a)
        lines.append('res'+str(j)+' = '+prod(inv('w3'),a))
    lines+=['read sealed = [0,0]','read echo = [enact(res0,"sign"),enact(res1,"sign")]','read owed = [0,1]',
            'prove force(gates,1,gates,1)','prove force(restored,0,restored,0)','refute covers(sealed,owed)','prove covers(echo,owed)']
    return ('\n'.join(lines)+'\n').encode()
def main():
    data,ctx=construct()
    G,L,hits,V=verify(ctx)
    src=build(G,L,hits,V)
    if '--write' in sys.argv:Path('Echo.obl').write_bytes(src)
    assert src==Path('Echo.obl').read_bytes()
    print('Echo',sha(src),len(src),flush=True)
    if '--run' not in sys.argv:return
    for rev in (False,True):
        code=src.replace(b'prove covers(echo',b'refute covers(echo') if rev else src
        with tempfile.TemporaryDirectory() as td:
            p=Path(td)/'Echo.obl';p.write_bytes(code)
            proc=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
            assert proc.stdout,(proc.returncode,proc.stderr[:240])
            info=json.loads(proc.stdout)['payload']
            assert info['input']['source_sha256']==sha(code)
            r=info['result'];v=r['values']
            assert r['all_satisfied']!=rev and sum(not j['satisfied']for j in r['judgments'])==int(rev)
            assert v['echo']==[0,1] and v['gates']==[1]*4 and not any(v['restored'])
            for i in (0,1):assert v['a'+str(i)+'x526']['x']==format(V[i+1],'0527b')[::-1]
            for i in (0,1):
                a=v['res'+str(i)]
                assert a['x']==a['z']=='0'*527 and a['phase']==2*i
            print('native',v['echo'],'gates',v['gates'],'reverse',rev,'leaves',r['occurrences']['total_leaf_occurrences'])
if __name__=='__main__':main()
