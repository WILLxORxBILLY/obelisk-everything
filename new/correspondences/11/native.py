"""Native grade tests and source receipts. No scalar is read as a physical sign."""
import sys,subprocess,tempfile,hashlib,json
from pathlib import Path
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from fixtures import *
import square
import os
os.chdir(root)
def sha(x):return hashlib.sha256(x).hexdigest()
def word(names):
    if len(names)==1:return names[0]
    k=len(names)//2
    return 'other('+word(names[:k])+','+word(names[k:])+')'
def vec(x):return word(['p'+str(i) for i in range(x.bit_length()) if x>>i&1])
def header(n,L,T):
 return ['model '+n+' { port ['+','.join(L)+'] compare = '+str([[par(x>>i&1)for i in range(len(L))]for x in T])+' }']
def arr(L):return '['+','.join(map(str,L))+']'
def grid(r,C):
 T=B[r];ax=['p'+str(i)for i in range(r)]
 z=header('Cross',ax,T)
 rec=[[] for _ in range(4)];ok=[];undo=[];g=[];ac=[[] for _ in range(4)]
 for i,(p,q,h,k) in enumerate(C):
    prefix='c'+str(i)
    a,b=prefix+'a',prefix+'b'
    P,Q,H,K=map(vec,(p,q,h,k))
    z.extend([a+' = produce('+P+','+Q+')',b+' = produce('+H+','+K+')'])
    cmp=lambda x,y:'compare('+x+','+y+')'
    ok.extend([cmp(P,Q),cmp(H,K)])
    for j,(x,y) in enumerate(product([P,Q],[H,K])):rec[j].append(cmp(x,y))
    for j,(x,y) in enumerate([(a,H),(a,K),(b,P),(b,Q)]):ac[j].append(cmp(x,y))
    g.append(cmp(a,b))
    for j,t in enumerate(ax):
        u=prefix+'t'+str(j)
        z.append(u+' = turn('+b+',turn('+a+','+t+'))')
        z.append(u+'r = turn('+a+',turn('+b+','+u+'))')
        undo.extend(cmp(l,'other('+t+','+u+'r)') for l in ax)
 for name,rows in [('m',rec),('s',ac)]:
    for j,a in enumerate(rows):z.append('read '+name+str(j)+' = '+arr(a))
 z+=['read paid = '+arr(ok),'read err = '+arr(undo),'read grade = '+arr(g),
     'prove force(paid,1,paid,1)','prove force(err,0,err,0)',
     'prove covers([s0,s1,s2,m0],[m0,m1,m2,m3])',
     'refute covers([s0,s1,s2,s3,grade],m0)']
 return '\n'.join(z)+'\n'
def shadow():
 Y,A,F,d,P=carrier()
 # 4 even versions and odd partner, an internal actor, one public reader
 masks=[Y[i] for i in [0,8,256,264,1]]+[A[0],1<<(2*d)]
 port=['x','y','z','w','o','v','s']
 T=[sum(par(row(a,d)&b)<<i for i,b in enumerate(masks)) for a in masks]
 h=header('Shadow',port,T)
 for i,x in enumerate(port[:4]):h+=['a'+str(i)+' = produce('+x+',o)']
 h+=['hidden = other(other(a0,a1),other(a2,a3))','empty = other(x,x)','case pair = [empty,hidden]']
 for i,p in enumerate(port):h+=['read b'+str(i)+' = compare('+p+',pair)']
 h+=['refute covers([b0,b1,b2,b3,b4,b5],b6)','prove covers([b6],b6)']
 return '\n'.join(h)+'\n'
def lag():
    Y,A,F,d,P=carrier()
    masks=[Y[0],Y[1],Y[88],Y[91],A[0],A[3],A[5]]
    port=['x','y','z','w','p','q','r']
    T=[sum(par(row(a,d)&b)<<i for i,b in enumerate(masks)) for a in masks]
    h=header('Lag',port,T)
    h+=['f = produce(q,p)','a = produce(x,y)','b = produce(r,f)','c = produce(z,w)','u = produce(p,q)']
    pairs=[(a,b) for axes in ['xyrf','zwpq'] for a,b in combinations(axes,2)]
    h+=['read seen = '+arr(['compare('+a+','+b+')' for a,b in pairs])]
    h+=['read actors = [compare(a,b),compare(c,u)]','read check = [compare(x,turn(a,x)),compare(r,turn(b,r)),compare(z,turn(c,z)),compare(p,turn(u,p))]']
    h+=['prove force(actors,0,actors,0)','prove force(check,1,check,1)','prove force(seen,1,seen,1)']
    return '\n'.join(h)+'\n'
def run(src,exe,expected=True):
 with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/'Case.obl';p.write_bytes(src)
    r=subprocess.run([exe,'run',str(p)],capture_output=True)
    assert r.stdout.startswith(b'{'),(r.stderr[:400],r.stdout[:240])
    data=json.loads(r.stdout)['payload']
    assert data['input']['source_sha256']==sha(src)
    a=data['result']
    assert a['all_satisfied']==expected and all(j['satisfied'] for j in a['judgments'])==expected
    if not expected:assert sum(not j['satisfied'] for j in a['judgments'])==1
    if expected:assert r.returncode==0
    return a
def read(v,tag,r):
 return [sum(b<<i for i,b in enumerate(x))for x in zip(*(v[tag+str(i)]for i in range(r)))]
def shield():
    h=header('Translate',['p'+str(i) for i in range(8)],B[8])
    Z=[x for x in range(256)if all(not square.b(x,y) for y in square.S)]
    u,v=next((x,y) for x,y in product(Z,repeat=2)if square.b(x,y))
    t,w=next((x,y)for x,y in product(Z,repeat=2)if square.b(x,y) and not any(square.b(i,j)for i,j in product((x,y),(u,v))))
    for j,i in enumerate(Z):
        for s,p in [('x',3),('y',4)]:
            h.append(s+str(j)+' = other('+vec(p^i)+','+vec(p)+')')
    for k,(a,c) in enumerate([(0,0),(0,t),(0,w),(t,0),(w,0),(u,v^u),(v,u)]):
        def add(s,i,a):return 'other('+s+str(i)+','+vec(a)+')' if a else s+str(i)
        out=['compare('+add('x',i,a)+','+add('y',j,c)+')' for i,j in product(range(16),repeat=2)]
        h.append('read h'+str(k)+' = '+arr(out))
    h+=['read clean = '+arr(['1']+['0']*255),'prove covers([h0,h1,h2,h3,h4,h5,h6],clean)','refute covers([h1,h2,h3,h4,h5,h6],clean)']
    return '\n'.join(h)+'\n'
def main():
 C=charts();m=[C[i] for i in range(16)]
 docs={'Shield.obl':shield(),'Square.obl':grid(8,square.examples()),'Grid.obl':grid(6,m),'Twins.obl':grid(8,[(1,2,64,128),(14,13,64,128)]),'Shadow.obl':shadow(),'Lag.obl':lag()}
 for name,text in docs.items():
    if '--write' in sys.argv:Path(name).write_text(text)
    src=text.encode();assert Path(name).read_bytes()==src
    print(name,sha(src),'produce',text.count('produce('),'turn',text.count('turn('),'compare',text.count('compare('))
 if len(sys.argv)<2 or sys.argv[1].startswith('--'):return
 exe=sys.argv[1]
 for name,src in docs.items():
    a=run(src.encode(),exe);v=a['values']
    if name=='Shield.obl':
        bits=read(v,'h',7)
        assert bits[0]==96 and bits.count(96)==1
    elif name=='Lag.obl':
        assert all(v['seen']+v['check']) and v['actors']==[0,0]
    elif name=='Shadow.obl':
        assert v['b6']==[0,1] and all(v['b'+str(i)]==[0,0] for i in range(6))
    else:
        assert read(v,'m',4)==(list(range(16)) if name=='Grid.obl' else [0,15] if name=='Twins.obl' else [square.mask(*e) for e in square.examples()])
        assert all(v['paid']) and not any(v['err'])
        assert len(set(read(v,'s',4)))==(8 if name=='Grid.obl' else 1 if name=='Twins.obl' else 3)
    run((src.replace('prove force','refute force',1) if name=='Lag.obl' else src.replace('refute covers','prove covers',1)).encode(),exe,False)
    print('native',name,'judgments',len(a['judgments']),'one reversed judgment fails')
 for file in ['Actual6','Actual8','Joint','Twin','Seam','Common_6_Shared','Common_7_Order']:
    src=Path('peers/'+file+'.obl').read_bytes()
    a=run(src,exe);v=a['values']
    if file=='Actual8':
        assert read(v,'cutsb',8)==[103,39,39]*2
        assert read(v,'outputbankb',8)[:4]==[103,71,7,39]
    if file in ('Joint','Twin'):
        assert all(v['undo']) and v['flag']==v['expected'] and v['historic']==v['historicgoal']
    if file=='Seam':
        t,X=packet()
        assert read(v,'xbit',6)==[x&63 for x in X] and v['mask']==[par(x&51) for x in X] and v["accepted"]==[int(not lin([1,1,2,4,8,8],x&63)) for x in X]
    if file=='Common_7_Order':
        assert all(len(set(zip(*(v[k+'_hi']for k in L),*(v[k+'_lo']for k in L))))==n for L,n in [(['did1','did2'],9),(['first','second'],7)])
    print(file,sha(src),len(a['judgments']),'judgments',a['occurrences']['total_leaf_occurrences'],'leaves')
if __name__=='__main__':main()
