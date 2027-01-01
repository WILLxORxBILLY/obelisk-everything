"""Independent local panels on installed words. No sampling convention."""
from collections import Counter
from itertools import product
from pathlib import Path
from functools import reduce
import runpy,json,os
assert __debug__
os.chdir(Path(__file__).resolve().parent)
u=runpy.run_path('../../service/native/service.py')
d=json.load(open('../../cycles/data.json'));nodes=json.load(open('../../rollback/ledger.json'))['node']
q=d['panels']['six']['F'];r=d['panels']['rim']['F']
W={x:w for x,w in zip(d['X'],d['routes'])}
assert len(W)==64 and len(set(W.values()))==16
def b(x,i):return x>>i&1
def parity(x,j):return (x&j).bit_count()%2
for i,x in enumerate(d['X']):
    assert W[x]==d['routes'][i] and q[i]==parity(x,3)+2*b(x,5) and r[i]==parity(x,9)+2*parity(x,36)
    assert d['S'][i]==(-1)**parity(x,51)
    assert W[x]==['ABCD','ADCB','CBAD','CDAB'][b(x,1)+2*b(x,0)]+'E'+['DCBA','DABC','BCDA','BADC'][x>>4]
    assert b(d['X'][i-2],1)==b(x,2) and b(d['X'][i-2],5)==b(x,3)
panels={}
for iq,ir in product((0,1),repeat=2):
    rows=[]
    for l,a,t in product((0,1),repeat=3):
        j=l^(t*(1-iq));s=l^a^j
        f=t^l if ir else t;v=f^s if ir else l
        bits=[a,a^l,v^a,f^a,j,a]
        x=sum(z<<k for k,z in enumerate(bits));i=d['X'].index(x)
        assert d['S'][i]==(-1)**s and q[i]==l+2*a and r[i]==f+2*v
        w=W[x]
        rows.append(dict(x=x,phase=i,Q=q[i],R=r[i],S=d['S'][i],word=w,
                         g=[nodes[w[:k]]['g']for k in range(10)],z=[nodes[w[:k]]['b']for k in range(10)]))
    assert len({row['x']for row in rows})==8
    assert [sum(b(row['x'],i)for row in rows)for i in range(6)]==[4]*6
    assert all(sorted(Counter(row['word'][s]for row in rows).values())==[2]*4 for s in [slice(0,4),slice(5,None)])
    assert sum(row['S']for row in rows)==0
    for axis,expected in [('Q',[2*iq,2*iq,-2*iq,-2*iq]),('R',[2*ir,-2*ir,-2*ir,2*ir])]:
        assert [sum(row[axis]==j for row in rows)for j in range(4)]==[2]*4
        assert [sum(row['S']for row in rows if row[axis]==j)for j in range(4)]==expected
    if iq==ir==0:base=rows
    for k in range(10):
        assert Counter(row['g'][k]for row in rows)==Counter(row['g'][k]for row in base)
        a=Counter((row['g'][k],row['z'][k])for row in rows)
        c=Counter((row['g'][k],row['z'][k])for row in base)
        assert (a!=c)==bool(k==7 and iq)
    key=str(iq)+str(ir)
    if ir:assert [row['word']for row in rows]==[row['word']for row in panels[str(iq)+'0']]
    panels[key]=rows
    print(key,'phase witnesses',*[row['phase']for row in rows])
P=u['Program']();pack=u['pack'];vec=u['vec'];H=u['H']
G=[P.reg(v,u['grade'](v)) for v in u['BANK']['E'][0]]
S=[P.word((v,0),'word("'+u['code'](v)+'")')for v in u['BANK']['E'][0]]
G.append(P.reg(3,'produce(g0,g1)'));S.append(P.mult(S[0],S[1]))
G[8]=P.reg(67,'other(g8,g6)');S[8]=P.mult(S[8],S[6])
for i,j in u['BANK']['E'][1]:assert P.step(G,S,i,j)
slots=[[P.G[g]for g in G].index(v)for v in H]
T=[G[i] for i in slots];print('installed', T)
record={};assert P.S[S[7]]==(128,0)
for word in sorted(set(W.values())):
    for a in (0,1):
        g,s=G.copy(),S.copy()
        if a:s[7]=P.mult(s[7],'minusI')
        states=[];current=[];relative=[];paid=[];undo=[]
        for j in range(10):
            node=nodes[word[:j]]
            assert P.G[g[7]]==node['g']
            states.append(g[7]);current.append(P.sig(s[7]))
            # Strip the canonical sign of the ordered odd hit list.
            ref=128,0
            for i,letter in enumerate('ABCD'):
                if word[:j].count(letter)%2:ref=u['mul'](ref,P.S[S[slots[i]]])
            assert ref[0]==node['g']
            assert P.S[s[7]][1]^ref[1]^a==node['b']
            relative.append(ref[1])
            if j<9:
                i=slots[ord(word[j])-65];paid.append(P.num(f'compare({g[i]},{g[7]})'))
                hit=P.step(g,s,i,7);assert hit==(j!=4)
                if hit:undo.append(i)
        assert P.G[g[7]]==128 and P.S[s[7]][1]==a^nodes[word]['b']
        for i in undo[::-1]:assert P.step(g,s,i,7,True)
        assert P.S[s[7]]==(128,a)
        record[word,a]=(states,current,relative,paid,P.sig(s[7]))
for i,j in u['BANK']['E'][1][::-1]:assert P.step(G,S,i,j,True)
assert P.G[G[8]]==67
G[8]=P.reg(3,'other('+G[8]+','+G[6]+')')
S[8]=P.mult(S[8],P.inverse(S[6]))
assert P.S[S[8]]==P.S[P.mult(S[0],S[1])]
assert [P.G[g]for g in G[:8]]==u['BANK']['E'][0]
assert [P.S[s]for s in S[:8]]==[(v,0) for v in u['BANK']['E'][0]]
out=P.s;out[0]='# Four copies of every attached six-tap reading. Copies two and three reverse the initial orientation.'
put=out.append
grades=['g'+str(i)for i in range(8)]
I=range(256)
rec=[record[W[x%64],x//128] for x in I]
def read(k,expr):put(f'read {k} = {expr}');return k
def judge(ok,expr):put(('prove 'if ok else 'refute ')+expr)
def xor(*a):return reduce(lambda x,y:f'other({x},{y})',a)
def test(expr,bit=0):judge(True,f'force(zero,0,{expr},{bit})')
read('zero',pack([0]*256))
for i in range(6):read('x'+str(i),pack([b(x,i)for x in I]))
read('incoming',pack([b(x,7)for x in I]))
read('expected',xor('x0','x1','x4','x5'))
read('q',xor('x0','x1'));read('u',xor('x0','x3'));read('v',xor('x2','x5'))
views=[]
for j in range(10):
    put('case cut'+str(j)+' = '+vec(z[0][j]for z in rec))
    cols=[read('view'+str(j)+'p'+str(i),f'compare({p},cut{j})')for i,p in enumerate(grades)]
    sign=read('end'+str(j),vec(z[1][j]for z in rec))
    cor=read('gauge'+str(j),pack([z[2][j] for z in rec]))
    inv=read('inversion'+str(j),xor(sign,cor,'incoming'))
    views.append(cols+[inv])
    judge(True,f'covers({vec(cols)},{cor})')
    if j<9:test(read('hit'+str(j),vec(z[3][j]for z in rec)),int(j!=4))
read('answer',xor('end9','incoming'))
test(xor('answer','expected'));test(xor('inversion6','q'));test(xor('answer','inversion9'))
test(xor(read('rolled',vec(z[4]for z in rec)),'incoming'))
for j in range(10):
    z=vec(views[j])
    for item in ['q','x5','answer']:
        groups={}
        for x in range(64):
            y=nodes[W[x][:j]];k=y['g'],y['b']
            groups.setdefault(k,set()).add(parity(x,{'q':3,'x5':32,'answer':51}[item]))
        ok=all(len(t)==1 for t in groups.values())
        judge(ok,f'covers({z},{item})')
        if j==7:judge(ok,f'derive({z},{item})')
    for item in ['u','v']:judge(False,f'covers({z},{item})')
route='[x0,x1,x4,x5]'
for target in ['u','v']:
    judge(False,f'covers({route},{target})');judge(False,f'derive({route},{target})')
    for j in range(16):judge(True,f'force({route},{j},{target},"free")')
    judge(True,f'force({route},16,{target},"infeasible")')
for j in range(16):judge(True,f'force([q,x5,u,v],{j},answer,"free")')
judge(True,'derive([q,x5,x4],answer)')
judge(False,'covers([q,x5],answer)');judge(False,'covers([x0,x1,x5],answer)')
judge(False,'covers([end9],answer)');judge(True,'derive([end9,incoming],answer)')
judge(False,'perp([x0,x1,x4,x5,incoming])')
# Adjacent earlier issuance. Its second outward bit and first return bit are the missing taps.
for j,i in enumerate([1,5]):
    read('prev'+str(i),pack([b(d['X'][d['X'].index(x%64)-2],i)for x in I]))
judge(True,'derive([x0,prev5],u)');judge(True,'derive([x5,prev1],v)')
judge(False,'covers([x0,x1,x4,x5,prev1],u)')
judge(False,'covers([x0,x1,x4,x5,prev5],v)')
for k,rows in panels.items():
    stock=[v for z in (rows,rows,base,base)for v in z]
    read('test'+k,vec(rec[v['x']][1][9]for v in stock))
    for a in 'QR':
        for j in range(4):
            indices=[i for i,v in enumerate(stock)if v[a]==j]
            assert len(indices)==8
            judge(bool(int(k[a=='R'])),f'cancel([test{k}],{pack(indices[:2])})')
            judge(True,f'cancel([test{k}],{pack(indices)})')
            assert sum(parity(stock[i]['x'],51)for i in indices)in (2,4,6)
# All actual base grades under the total four-letter bank, separate from quotas.
glist=sorted({z[0][j] for z in rec for j in range(10)},key=lambda s:(P.G[s],s))
gs={P.G[g]:g for g in glist}
# Complete the hit closure under the four installed calls.
while True:
    n=len(gs)
    for x,g in list(gs.items()):
        for h in T[:4]:
            v=x^(u['B'](x,P.G[h])*P.G[h])
            if v not in gs:gs[v]=P.reg(v,f'turn({h},{g})')
    if n==len(gs):break
assert len(gs)==10
put('case grades = '+vec(gs.values()))
tt=vec('turn('+h+')'for h in T[:4])
vv=vec(read('guard'+str(i),f'compare({h},grades)')for i,h in enumerate(T[:4]))
judge(True,f'reuse(grades,{vv},{tt})')
judge(True,f'compile(grades,guard0,{tt},10)')
judge(False,f'reuse(grades,[guard0],{tt})')
Path('Margins.obl').write_text('\n'.join(out)+'\n')
Path('panels.json').write_text(pack(panels)+'\n')
Path('wires.json').write_text(pack(dict(G=P.G,S=P.S))+'\n')
print('Installed grades and words',len(P.G),len(P.S),'judgments',sum(x.startswith(('prove ','refute ')) for x in out))

# Full attained support plus the doubled 8-row panel. Matching individual
# parities implies matching all deterministic Boolean sums on every fibre.
from fractions import Fraction
full={}
for m in (1,2):
    for key,L in panels.items():
        counts=[m+2*sum(row['x']==x for row in L) for x in range(64)]
        assert min(counts)==m and all(c%2==m%2 for c in counts)
        Z=sum(counts);assert Z==64*m+16
        xs=[x for x,c in enumerate(counts)for _ in range(c)]
        assert all(sum(b(x,i)for x in xs)*2==Z for i in range(6))
        assert sum(parity(x,51)for x in xs)*2==Z
        output=dict(counts=counts)
        for j,(name,labels) in enumerate([('Q',q),('R',r)]):
            pairs=[[sum(labels[d['X'].index(x)]==i and parity(x,51)==s for x in xs)for s in (0,1)]for i in range(4)]
            assert all(p+n==Z//4 and min(p,n)>=8*m for p,n in pairs)
            assert all(abs(p-n)==4*int(key[j])for p,n in pairs)
            U=sum(Fraction(4*p*n,p+n)for p,n in pairs)/Z
            assert U==1-Fraction(16*int(key[j]),Z)**2
            output[name]=dict(pairs=pairs,U=str(U))
        full[f'{Z}_{key}']=output
        print('Full support',Z,key,'Q',output['Q']['U'],'R',output['R']['U'])
Path('stock.json').write_text(pack(full)+'\n')
