import sys,tempfile,subprocess,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import *
def vec(x):return '['+','.join(x)+']'
def lit(a):
 def string(m,s):return ''.join(s if m>>i&1 else 'I' for i in range(8))
 return 'word("'+string(a,'X')+'","'+string(L[a],'Z')+'")'
def run(src,rev=False):
 if rev:src=src.replace('prove covers','TEMP covers').replace('refute covers','prove covers').replace('TEMP covers','refute covers')
 with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'Bank.obl';p.write_text(src)
    z=subprocess.run([sys.argv[1],'run',str(p)],capture_output=True)
    if not z.stdout:raise ValueError(z.stderr.decode()[:400])
    r=json.loads(z.stdout)['payload']
    assert r['input']['source_sha256']==sha(src)
    R=r['result']
    assert R['all_satisfied']!=rev and all(j['satisfied']!=rev for j in R['judgments'])
    return R['values'],len(R['judgments']),R['occurrences']['total_leaf_occurrences']
def sha(s):return hashlib.sha256(s.encode()).hexdigest()
def header(name,V,n=2):
 ports=['p'+str(i) for i in range(len(V))]
 return ['model '+name+' { port '+vec(ports)+' case '+vec(['c'+str(i) for i in range(n)])+' compare = '+str([[hit(x,y) for y in V] for x in V])+' }']
def binary(x,n):return [(x>>j)&1 for j in range(n)]
def compile_bits(lines,inputs,rows):
 # truth table on a promised domain. Equal subexpressions shared.
 common={}
 def put(a):
    if a not in common:
        common[a]='z'+str(len(lines));lines.append(common[a]+' = '+a)
    return common[a]
 def split(items):
    if len(set(y for x,y in items))==1:return str(items[0][1])
    i=min(range(len(inputs)),key=lambda j:abs(sum(2*x[j]-1 for x,y in items)))
    a,b=[split([(x,y) for x,y in items if x[i]==v]) for v in (0,1)]
    if a==b:return a
    if (a,b)==('0','1'):return inputs[i]
    def combine(x,y,op):return put(f'{op}({x},{y})')
    delta=combine(a,b,'other') if a!='0' and b!='0' else a if b=='0' else b
    step=combine(inputs[i],delta,'change') if delta!='1' else inputs[i]
    return combine(a,step,'other') if a!='0' else step
 return [split([(x,y[j])for x,y in rows]) for j in range(len(rows[0][1]))]
def invsrc(C,R,dst):
 g,j=dst
 lines=header('Unlabelled',tags['E'])
 inp=[]
 for i,a in enumerate(binary(g,8)+binary(j,6)):
    x='b'+str(i);lines.append(x+' = compare(p0,p'+str(a)+')');inp.append(x)
 rows=[(binary(x,8)+binary(l,6),binary(v,8)+binary(k,6)+binary(a,3))for (x,l),((v,k),a)in R.items()]
 D=compile_bits(lines,inp,rows)
 lines+=['read undo = '+vec(D),'read bitpair = [b0,other(b0,b1)]','read domain = [0,1]','read twin = [b0,b0]','refute covers(twin,domain)']
 return '\n'.join(lines)+'\n'
def source(p,syndrome,w):
 tag=p['tag'];k=p['k'];d=p['d']
 lines=header('Hybrid',tags[tag])
 def put(a):
    k='a'+str(len(lines));lines.append(k+' = '+a);return k
 def times(a,b):return put('enact('+a+','+b+')')
 def inv0(a):return times(a,'"inv"')
 def sign(x):return times(x,'"sign"')
 def diff(a,b):return sign(times(inv0(a),b))
 def add(a,b):return put('other('+a+','+b+')')
 def out(name,X):lines.append('read '+name+' = '+vec(X))
 def sample(i):return reduce(add,[sign(M[j])for j in p['rows'][i]])
 unit=put('word("IIIIIIII")');minus=put('word("-IIIIIIII")')
 one=put('compare(p0,p1)')
 R=[put(lit(x))for x in tags[tag]];M=R[:]
 M.append(times(R[0],R[1]))
 for i,j in [(6,8)]+ops[tag]:M[j]=times(M[j],M[i])
 V=enter(tag,0);S=[grades(V).index(h) for h in H]
 for i,j in p['edges']:M.append(times(M[i],M[j]))
 carry=[sample(i)for i in range(d,5)]
 # Independent control with W, same output via stranger, minus before/after fork.
 x,a=M[7],M[6]
 twin=times(times(x,a),a)
 W=times(x,a);nx=times(x,minus)
 out('stranger',[diff(W,times(x,a)),diff(W,times(twin,a))])
 out('timing',[diff(times(nx,a),times(nx,a)),diff(W,times(nx,a))])
 out('alias',[diff(times(W,minus),W),diff(W,times(nx,a))])
 # Actual requested grade expressions on the eight port bank
 G=['p'+str(j) for j in range(8)];G.append(put('produce(p0,p1)'))
 G[8]=add(G[8],G[6])
 for i,j in ops[tag]:G[j]=put('turn('+G[i]+','+G[j]+')')
 for a0 in w:
    i=S[int(a0)]
    if a0=='4':
        z=put('turn('+G[i]+','+G[7]+')')
        out('stationary',[put('compare('+l+','+G[6]+')')for l in [G[7],z]])
    else:M[7]=times(M[7],M[i])
    G[7]=put('turn('+G[i]+','+G[7]+')')
 pos=C[w];a,f=p['lookup'][syndrome]
 if a>=0:M[a]=times(M[a],minus)
 if a<-1:carry[-2-a]=add(carry[-2-a],one)
 if f:M[7]=times(M[7],minus)
 # Unroll the exact inverse obtained from the destination index in the generator.
 while pos in back:
    pos,i=back[pos]
    if i!=4:M[7]=times(M[7],inv0(M[S[i]]))
 panel=[]
 for r,k0 in zip(p['rows'][:d],p['base']):
    v=sign(reduce(times,[M[j] for j in r]))
    panel.append(add(v,one) if k0 else v)
 panel+=[add(x,sample(i+d))for i,x in enumerate(carry)]
 out('observed',panel)
 L=len(M)
 rows=[]
 for val,(i,t) in p['lookup'].items():
    rows.append((binary(val,5),[t if j==7 else int(i==j)for j in range(L)]+[int(i==-2-j)for j in range(p['b'])]))
 choices=compile_bits(lines,panel,rows)
 out('diagnosis',choices)
 for i in range(L):M[i]=times(M[i],'read(['+unit+','+minus+'],'+choices[i]+')')
 out('clear',[add(add(x,choices[L+i]),sample(d+i)) for i,x in enumerate(carry)]or ['0'])
 out('children',[diff(M[9+i],times(M[j],M[l]))for i,(j,l)in enumerate(p['edges'])]or ['0'])
 for i,j in reversed([(6,8)]+ops[tag]):M[j]=times(M[j],inv0(M[i]))
 out('roots',[diff(a,b)for a,b in zip(R,M)]+[diff(M[8],times(M[0],M[1]))])
 lines+=['read demand = [0,1]','prove covers(timing,demand)','refute covers(stranger,demand)','refute covers(alias,demand)','refute covers(stationary,demand)']
 return '\n'.join(lines)+'\n'
def checkfile(name,src):
 path=Path(name+'.obl')
 if '--write' in sys.argv:path.write_text(src)
 assert path.read_text()==src
if __name__=='__main__':
 stats,C,F,back=compile0()
 digest=hashlib.sha256();N=0
 D=list(language())
 for i,(dst,((x,j),a)) in enumerate(back.items()):
    src=invsrc(C,back,dst);digest.update(src.encode())
    if dst==C['01234']:checkfile('ReverseRefusal',src)
    if len(sys.argv)>1:
        v,n,c=run(src);assert v['undo']==binary(x,8)+binary(j,6)+binary(a,3) and n==1
        run(src,True);N+=1
 print('PASS inverse pairs',N,flush=True)
 J=0
 for tag in tags:
    for k,bad in [(0,0),(1,1),(2,0),(3,1),(4,0),(5,1),(5,0),(7,0)]:
        p=prepare(tag,k,bad)
        for idx,(y,(a,f)) in enumerate(p['lookup'].items()):
            src=source(p,y,D[J%44]);digest.update(src.encode())
            if idx==len(p['lookup'])-1:checkfile(tag+'K'+str(k)+'B'+str(bad),src)
            if len(sys.argv)>1:
                v,n,c=run(src)
                span=9+k
                expected=[f if j==7 else int(j==a) for j in range(span)]+[int(a==-2-j)for j in range(p['b'])]
                assert n==4 and v['observed']==binary(y,5) and v['diagnosis']==expected
                assert v['timing']==[0,1] and v['alias']==[1,1] and v['stranger']==[0,0]
                assert not any(v['roots']+v['children']+v['clear'])
                run(src,True)
            J+=1
        print('corpus',tag,k,bad,len(p['lookup']),flush=True)
 print('PASS hybrid programs',J,digest.hexdigest())
