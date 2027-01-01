"""Run the finite algorithm in the loop. No input word or target probes."""
import json,os,subprocess as sp,sys,tempfile
from pathlib import Path
from itertools import combinations
from functools import reduce
from operator import xor
sys.path.insert(0,str(Path.cwd()))
from trees import take,rank
peer='347f9d2ee272213deb9ced37c97aefb6d76c49f2:new/entropy-geometric-frontier-20261228/centre/hinge/Guard.obl'
raw=sp.check_output(['git','show',peer]).decode().splitlines()
header='\n'.join(raw[:39]+raw[11516:11547])+'\n'
assert header.endswith('enact(w7161,w7158)\n')
inst=[(['g14','g12','g9','g10'],'g7',['w16','w14','w11','w12'],'w9'),
      (['g3178','g3180','g3175','g3176'],'g3173',['w7160','w7162','w7157','w7158'],'w7155')]
tool=os.getenv('OBL','obelisk-lang')
if __name__=='__main__':core=sp.Popen([os.environ['CORE15']],stdin=sp.PIPE,stdout=sp.PIPE,text=True)
def ask(op,**d):
    core.stdin.write(json.dumps(dict(op=op,input=d))+'\n');core.stdin.flush()
    return json.loads(core.stdout.readline())
def native(s):
    with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR')) as d:
        f=Path(d)/'Probe.obl';f.write_text(s)
        z=sp.run([tool,'run',f],capture_output=True)
        if z.returncode:raise RuntimeError(z.stderr.decode()[:300]+z.stdout.decode()[:260])
        return json.loads(z.stdout)['payload']['result']
def arr(L):return '['+','.join(map(str,L))+']'
def bit(x,j):return (x>>j)&1
def parity(x):return x.bit_count()%2
def layers():
    s=header
    for h,(A,X,W,Y) in enumerate(inst):
        s+='case bank'+str(h)+' = '+arr(A+[X])+'\n'
        for i,a in enumerate(A+[X]):
            s+=f'read read{h}c{i} = compare({a},bank{h})\n'
    s+='prove covers(read0c0,read1c0)\n'
    v=native(s)['values']
    F=[[v[f'read{h}c{i}'] for i in range(5)] for h in range(2)]
    assert F[0]==F[1]
    audit=ask('comparison',comparison=[''.join(map(str,r)) for r in F[0]])
    assert audit['records']==[''.join(map(str,r)) for r in F[0]]
    rows=[sum(b<<i for i,b in enumerate(map(int,r))) for r in audit["records"]]
    # Core supplied actor incidence and initial permissions drive this closure.
    G=[x&15 for x in rows[:4]];P=rows[4]
    Q=[0]
    for x in Q:
        for i in range(4):
            y=x^(1<<i) if bit(P,i)^parity(x&G[i]) else x
            if y not in Q:Q.append(y)
    # Re-probe every live state on both installations before using the table.
    bank=header
    for h,(A,X,W,Y) in enumerate(inst):
        grades=[reduce(lambda x,a:'other('+x+','+a+')',[A[i] for i in range(4) if bit(b,i)],X) for b in Q]
        bank+=f'case live{h} = '+arr(grades)+'\n'
        for i,a in enumerate(A):bank+=f'read hit{h}c{i} = compare({a},live{h})\n'
    bank+='prove compile(live0,hit0c0,[turn(g14),turn(g12),turn(g9),turn(g10)],10)\n'
    witnessed=native(bank)
    audit['gradeCompile']=witnessed['judgments'][0]['evidence']
    for i in range(4):
        a,b=[witnessed['values'][f'hit{h}c{i}'] for h in (0,1)]
        assert a==b==[bit(P,i)^parity(x&G[i]) for x in Q]
        for x,h in zip(Q,a):live[x,i]=h
    return audit,G,P,Q
live={}
def act(x,i,G,P):
    h=live[x,i]
    return (x^(h<<i),h*parity(x&G[i]&(-2<<i)))
def run(x,w,G,P):
    z=0
    for i in w:x,b=act(x,i,G,P);z^=b
    return x,z
def disp(w):return ''.join('ABCD'[i] for i in w)
def data(G,P,Q):
    # Breadth-first half words. Repeated last calls cancel in both lifts.
    level=[()];bank=[];depth=[];loops=[];events=[]
    while True:
        bank+=level
        L=[[run(x,w,G,P) for x in Q] for w in bank]
        perm=[[x for x,b in r] for r in L]
        z=[sum(b<<i for i,(x,b) in enumerate(r)) for r in L]
        out=ask('finite',records=perm,targets=z)
        depth.append([len(level[0]),len(bank),len(set(out['record_ids'])),out['current'].get('collision')])
        if 'collision' in out['current']:break
        level=[w+(i,) for w in level for i in range(4) if not w or w[-1]!=i]
    ids=out['record_ids'];B={}
    # Every query asks for the next ambiguity on a grade map. Reduce answers
    # modulo the sign directions already bought. No desired word is built in.
    while True:
        def residue(x):
            for j in sorted(B,reverse=True):
                if bit(x,j):x^=B[j]
            return x
        a=[residue(x) for x in z]
        result=ask('finite',records=ids,targets=a)['current']
        if 'collision' not in result:break
        u,v=result['collision']
        j=(a[u]^a[v]).bit_length()-1
        # Ask the interpreter for a witness on the first ambiguous grade fibre.
        I=[i for i,k in enumerate(ids) if k==ids[u]]
        t=[bit(a[i],j) for i in I]
        s='model Query { case '+str(len(I))+' }\nread same = '+arr([0]*len(I))+'\nread demand = '+arr(t)+'\nrefute derive([same],demand)\nrefute force(same,0,demand,0)\n'
        ans=[q['evidence'] for q in native(s)['judgments']]
        i0,i1=ans[0]['least_twin']
        assert {i0,i1}=={ans[1]['least_false'],ans[1]['least_true']}
        h,l=I[i0],I[i1]
        w=bank[h]+bank[l][::-1]
        column=z[h]^z[l]
        assert take(B,column)
        assert [run(x,w,G,P) for x in Q]==[(x,bit(column,i)) for i,x in enumerate(Q)]
        loops.append([disp(w),column])
        events.append(dict(core=[u,v],cut=j,bank=[disp(bank[i]) for i in I],demand=t,answers=ans))
    return depth,events,loops
def solve():
    audit,G,P,Q=layers()
    depth,events,loops=data(G,P,Q)
    V=[0]
    for w,x in loops:V+=[y^x for y in V]
    assert len(set(V))==32
    optimum=ask('finite',records=[0]*len(V),targets=V,probes=[[bit(x,i) for x in V] for i in range(len(Q))])
    # Same family, dual query. Minimum subset of the five discovered loops.
    dual=ask('finite',records=[0]*len(Q),targets=Q,probes=[[bit(z,i) for i in range(len(Q))] for _,z in loops])
    # Initial freedoms are actual live sign, respectively one guard.
    ops=[[2*Q.index(y)+(s^z) for x in Q for s in [0,1] for y,z in [act(x,i,G,P)]] for i in range(4)]
    close=ask('finite',records=[i%2 for i in range(20)],targets=list(range(20)),actions=ops)
    grade=ask('finite',records=[int(x%2) for x in Q],targets=Q,actions=[[v//2 for v in row[::2]] for row in ops])
    assert [x['memory']['states'] for x in [grade,close]]==[10,20]
    obj=dict(audit=audit,G=G,P=P,Q=Q,depth=depth,events=events,loops=loops,repairs=[optimum,dual],closure=[grade,close])
    return obj
if __name__=='__main__':
    x=solve();print(json.dumps(x,sort_keys=True,separators=(',',':')))
    core.stdin.close();assert core.wait()==0
