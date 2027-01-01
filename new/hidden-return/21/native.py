"""Write two disjoint columns: native grade motion and literal signed word arithmetic.
Instruction lists selected by the Python driver. No conversion of a profile into a port."""
from resident import *
from collections import defaultdict
import subprocess,sys,hashlib
def vec(x):return '['+','.join(map(str,x))+']'
def spelling(x):
    return ''.join('IXZJ'[(x>>j&1)+2*(tri[x]>>j&1)]for j in range(8))
def write(k,fixed=False):
    d=setup[k];p,a,c,x,r,t=d['order'];initial=d['initial']
    lines=['model Read'+k+' { port '+vec(['p'+str(i) for i in range(8)])+' compare = '+json.dumps([[b(i,j) for j in initial] for i in initial])+' }']
    def let(s):
        w='v'+str(len(lines));lines.append(w+' = '+s);return w
    def m(*args):return let('enact('+','.join(args)+')')
    def inverse(s):return m(s,'"inv"')
    def tag(s):return m(s,'"sign"')
    checks=defaultdict(list)
    def save(name,e,v):checks[name].append((e,int(v)))
    Y=[let('word("'+spelling(i)+'")')for i in initial];F=['p'+str(i)for i in range(8)]
    test=[];recs=[];targets=[];cuts=[]
    def motion(V,J,S,path):
        for i,j,o in path:
            h=hit(V[i],V[j])
            save('admission','compare('+J[i]+','+J[j]+')',h)
            J[j]=let('turn('+J[i]+','+J[j]+')')
            if h:S[j]=m(S[j],inverse(S[i]) if o else S[i])
            V[j]=step(V,(i,j,o))
    for h1,h2 in ([(0,0),(1,1)] if fixed else product(range(2),repeat=2)):
        V=list(map(g,initial));J=F.copy();S=Y.copy()
        load=[(i,j,0)for i,j in d['steps']]
        motion(V,J,S,load);entry=S[x]
        save('childhit','compare('+J[p]+','+J[a]+')',1)
        J.append(let('turn('+J[a]+','+J[p]+')'));S.append(m(S[p],S[a]));V.append(W(V[p],V[a]))
        path=[]
        for l in range(2):
            if fixed:
                n=h1^l
                h=resident(k,[63,94][n])
                motion(V,J,S,h[:3*n])
                cuts.append(('compare('+J[p]+','+J[c]+')',n))
                motion(V,J,S,h[3*n:])
                path+=h
            else:
                u,w=program(k,[63,94][h1^l],[63,94][h2^l])
                # Sample the working first parent immediately before the line hit.
                q0=len(u)//2-1
                motion(V,J,S,u[:q0])
                cuts.append(('compare('+J[p]+','+J[a]+')',1-(h1^l)))
                motion(V,J,S,u[q0:]+w)
                path+=u+w
            if l==0:
                cuts.append(('compare('+J[8]+','+J[a]+')',1-h2))
        # P Q Q S R T = -P S R T. Keep only the five current operands.
        ref=m(m(S[p],S[c]),S[r],S[t])
        ans=tag(m(inverse(ref),S[8]))
        test.append(1-h2);recs.append(ans)
        targets.append(tag(m(inverse(entry),S[x])))
        for j in range(8):
            save('endpoint','compare('+F[j]+','+J[8]+')',b(initial[j],69))
            save('endpoint','compare('+F[j]+','+J[x]+')',b(initial[j],7))
        motion(V,J,S,rev(path))
        save('discharge',tag(m(inverse(m(S[p],S[a])),S[8])),0)
        motion(V,J,S,rev(load))
        for j in range(8):
            assert V[j]==g(initial[j])
            save('reset',tag(m(inverse(Y[j]),S[j])),0)
            for i in range(8):save('reset','compare('+F[i]+','+J[j]+')',b(initial[i],initial[j]))
    for u,v in cuts:save('seam',u,v)
    # Uniform width. Each row is an independently computed bit inside the program.
    for u,v in zip(recs,test):save('order',u,v)
    for u in targets:save('target',u,1)
    n=max(map(len,checks.values()));lines+=['read allcases = '+vec([1]*n)]
    jud=[]
    for key,col in checks.items():
        u,v=zip(*col)
        lines+=['read '+key+' = '+vec(list(u)+[u[-1]]*(n-len(u)))]
        jud+=['prove force(allcases,1,other('+key+','+vec(list(v)+[v[-1]]*(n-len(v)))+'),0)']
    if not fixed:lines+=['read substituted = '+vec([0,1,1,0]+[0]*(n-4))]
    if not fixed:jud+=['refute covers([target,order],substituted)']
    Path('native/'+('Resident'if fixed else 'Read')+k+'.obl').write_text('\n'.join(lines+jud)+'\n')
def audit(d):
    engine=Path(d,'work/fund/rust/target/debug/obelisk-lang')
    scratch=Path(d,'trial21.obl')
    for f in sorted(Path('native').glob('*.obl')):
        txt=f.read_text();props=[r for r in txt.splitlines()if r.startswith(('refute ','prove '))]
        assert len(props)==len(set(props)) and props
        for i in range(-1,len(props)):
            t=txt
            if i>=0:
                old=props[i];a,c=old.split(' ',1)
                t=t.replace(old,('prove'if a=='refute'else 'refute')+' '+c)
            scratch.write_text(t)
            z=subprocess.run([engine,'run',scratch],capture_output=True)
            assert z.stdout,z.stderr[:500]
            u=json.loads(z.stdout)['payload']['result']
            bad=[j for j,v in enumerate(u['judgments'])if not v['satisfied']]
            assert bad==([]if i<0 else [i])and(z.returncode==0)==(i<0),(bad,i,f)
            if i<0:
                verdict=[v['verdict']for v in u['judgments']]
                if f.stem.startswith('Read'):
                    assert u['values']['order'][:4]==[1,0,1,0]
            else:assert [v['verdict']for v in u['judgments']]==verdict
        print(f,'single flips',len(props),'turns',txt.count('turn('),'enact',txt.count('enact('),hashlib.sha256(txt.encode()).hexdigest())
if __name__=='__main__':
    for k in 'EU':write(k);write(k,True)
    audit(sys.argv[1])
