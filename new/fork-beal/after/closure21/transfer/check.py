"""Exact terminal service. Git reads only. Works offline with the pinned objects."""
from pathlib import Path
from itertools import combinations
from functools import reduce
from operator import xor
from collections import Counter
import hashlib,sys,tempfile,json,subprocess,re

repo,exe=map(lambda p:Path(p).resolve(),sys.argv[1:3])
write='--write' in sys.argv
B='c1f933a5861ad81c6aa9864153a18506f087e9bc:new/blueprint-transfer/'
E='bc825ccfdf9ec7c90484b1b83bf0a92663ba313a:new/entropy-geometric-frontier-20261228/rollback/'
def sha(b):return hashlib.sha256(b).hexdigest()
def get(path,h):
    u=subprocess.check_output(['git','-C',repo,'show',path])
    assert sha(u)==h,path
    print(path,h)
    return u
get(B+'REPORT-24.md','37f290fd9b0976ae91a15da28e357678958bb8effe42d308f83b99050f272a39')
get(E+'Charge.md','b793ad8705f6a99e4c8d88c2a3c89831286bf536a351eac0d417940a40edeab6')
ledger=json.loads(get(E+'ledger.json','e9c682c6fa51855f7edab6af5cf5ec36320e2c121700e0bb4b98f5e4b0a5e710'))
def save(f,s):
    if write:Path(f).write_text(s)
    assert Path(f).read_text()==s
    print(f,sha(s.encode()))
def dot(x,y):return (x&y).bit_count()%2
def pair(x,y):return reduce(xor,(dot(x,mask) for k,mask in enumerate([22,41,73,134,97,146,148,104]) if y>>k&1),0)
def literal(x):
    return ''.join("IXZJ"[pair(x,b)+2*pair(x,a)] for a,b in [(6,33),(9,18),(105,106),(151,255)])
G=dict(zip('ABCDE',[36,96,67,99,100]))
def all_words(w,g):
    if len(w)==9:
        assert g==128
        yield w
    elif len(w)==4:
        if not pair(g,G['E']):yield from all_words(w+'E',g)
    else:
        for a in 'ABCD':
            if w.count(a)<2 and pair(g,G[a]):yield from all_words(w+a,g^G[a])
def parity(w):
    t=w.replace('E','')
    return sum(i>j for k,i in enumerate(t) for j in t[k+1:])%2
words=list(all_words('',128))
assert len(words)==44 and [[w,(-1)**parity(w)]for w in words]==ledger['Q'][0]['future']
assert all(ledger['node'][w]['b']==parity(w)for w in words)
assert set(ledger['words'])=={w for w in words if len(set(w[:4]))==4}
def col(v):return sum(int(x)<<i for i,x in enumerate(v))
def rank(X):
    d={}
    for x in X:
        while x:
            b=x.bit_length()
            if b not in d:
                d[b]=x
                break
            x^=d[b]
    return len(d)
slots=[(k,c)for k in range(9)if k!=4 for c in 'ABCD']
names=['slot'+str(k)+c for k,c in slots]
raw=[col(c==w[k]for w in words) for k,c in slots]
R=[col(c==w[k]for k,c in slots)for w in words]
S=col(map(parity,words))
one=(1<<44)-1
def projection(r,masks):return col(dot(r,x)for x in masks)
def bit(c,i):return c>>i&1
def first(record,target):
    for i,j in combinations(range(44),2):
        if record[i]==record[j] and target[i]!=target[j]:return [i,j]
    return None
F=[bit(S,i) for i in range(44)]
assert first([0]*44,F)==[0,3]
Q=[0,1,2,3,34,35]
assert reduce(xor,(R[i]for i in Q))==0 and sum(F[i]for i in Q)==1
assert rank(R[i]^R[0]for i in Q)==4
diff={}
for i,j in combinations(range(44),2):
    assert diff.setdefault(R[i]^R[j],F[i]^F[j])==F[i]^F[j]
assert len({R[i]^R[j]for i,j in combinations(Q,2)})==15
print("bank rank",rank(R),"distinct differences",len(diff),"six",Q)
span={0}
for v in raw:span |= {x^v for x in span}
assert len(span)==32768 and one in span and S not in span
pairs=[]
for sign in [S,S^one]:
    zeros=sorted(x for x in span if not sign&x)
    print('target size',sign.bit_count(),'annihilating columns',len(zeros))
    for x,y in combinations(zeros,2):
        if x|y==sign^one:
            cells=Counter(bit(x,i)+2*bit(y,i)for i in range(44))
            assert sorted(cells.values())==[4,4,16,20]
            pairs.append((x,y))
assert len(pairs)==24
print('translated unordered factor pairs',len(pairs),'all occupancies',sorted(cells.values()))
# Supplied emitter order. Each mask indexes the ordered 32-letter-indicator family.
keep=[329045,1263205]
append=[91201,25380,1209669,1049089,8912896]
joint=[409952,1447185,1123172,90132,132981,1184890880]
paid=[1528384,1513056,415041,1360,1290010624]
rows=[]
for i,(r,w,s) in enumerate(zip(R,words,F)):
    u,v=[dot(r,t)^1 for t in keep]
    assert s==u*v
    rows.append(dict(word=w,sign=s,u=u,v=v,joint=projection(r,joint),
                     paid=s+2*projection(r,paid),append=u+2*v+4*projection(r,append)))
for key in ('joint','paid','append'):assert len({r[key]for r in rows})==44
uv=[r['u']+2*r['v']for r in rows]
print('records U+2V',dict(sorted(Counter(uv).items())),'first full-undo conflict',first(uv,R))
# Fixed probe recovery for the archived sixteen, recomputation independent of terminal bits.
attached=col(w in ledger['words']for w in words)
attached_mask=next(x for x in sorted(span) if (x^S)&attached==0)
def lift(t):
    d={}
    for i,x in enumerate(raw):
        a=1<<i
        while x:
            j=x.bit_length()
            if j not in d:
                d[j]=(x,a)
                break
            y,b=d[j]
            x^=y
            a^=b
    m=0
    while t:
        y,b=d[t.bit_length()]
        t^=y
        m^=b
    return m
att=lift(attached_mask)
print('attached sixteen affine mask',att)
print('first full-undo conflict with sign only',first(F,R))
assert all(parity(x+y)==parity(x)^parity(y)for x in words for y in words)
save('data.json',json.dumps(dict(rows=rows,six=Q,firstCollision=[0,3],popCollision=first(uv,R),
                              fibres=[uv.count(i)for i in range(4)],masks=dict(keep=keep,append=append,joint=joint,paid=paid,attached=att)),indent=1)+'\n')

def ar(t):return '['+','.join(map(str,t))+']'
def add(t):
    p=len(t)//2
    return t[0]if len(t)==1 else 'other('+add(t[:p])+','+add(t[p:])+')'
def emit():
    out=['model Transfer { case 44 }']
    emit=out.append
    def read(t,exp):
        emit('read '+t+' = '+exp)
        return t
    def project(n,x,invert=False):
        return read(n,add((['one']if invert else [])+[name for i,name in enumerate(names)if bit(x,i)]))
    read('one',ar([1]*44))
    read('blank','other(one,one)')
    for name,col in zip(names,raw):read(name,ar(bit(col,i)for i in range(44)))
    emit('# Independent signed target, isolated from encoder bindings')
    for letter,g in G.items():emit('factor'+letter+' = word("'+literal(g)+'")')
    for i,w in enumerate(words):
        s='factor'+w[0]
        for c in w[1:]:
            if c!='E':s='enact('+s+',factor'+c+')'
        emit('actual'+str(i)+' = '+s)
        emit('out'+str(i)+' = enact(actual'+str(i)+',"sign")')
    read('signBit',ar('out'+str(i)for i in range(44)))
    emit('refute covers(blank,signBit)')
    emit('refute derive([blank],signBit)')
    for q in [0,1]:emit('refute force(blank,'+str(q)+',signBit,0)')
    emit('# Protected indicator inputs, XOR and one shared product')
    project('u',keep[0],True)
    project('v',keep[1],True)
    read('paidSign','change(u,v)')
    read('err','other(paidSign,signBit)')
    emit('prove force(one,1,err,0)')
    emit('prove covers([u,v],signBit)')
    emit('prove derive([u,v],signBit)')
    for t in range(4):emit('prove force([u,v],'+str(t)+',signBit,'+str(int(t==3))+')')
    for t in ['u','v']:emit('refute covers('+t+',signBit)')
    read('attached',ar(bit(attached,i)for i in range(44)))
    project('thin',att)
    read('badThin','other(thin,signBit)')
    emit('prove force(attached,1,badThin,0)')
    emit('refute force(one,1,badThin,0)')
    emit('# Joint request for sign and all previous labels, compressed by letter bits')
    full=['signBit']
    for k in range(9):
        if k!=4:
            for b in (0,1):
                full.append(read('slot'+str(k)+'bit'+str(b),add(['slot'+str(k)+t for i,t in enumerate('ABCD')if bit(i,b)])))
    emit('refute covers([u,v],'+ar(full)+')')
    emit('refute covers(paidSign,'+ar(full)+')')
    emit('refute force([u,v],0,slot0bit1,0)')
    for label,base,rows0,key in [('more',['u','v'],append,'append'),('free',[],joint,'joint'),('paid',['paidSign'],paid,'paid')]:
        R=ar(base+[project(label+str(k),m)for k,m in enumerate(rows0)])
        emit('prove covers('+R+','+ar(full)+')')
        for i,x in enumerate(rows):
            emit('prove force('+R+','+str(i)+',signBit,'+str(x['sign'])+')')
    return '\n'.join(out)+'\n'
s=emit()
save('Gate.obl',s)
with tempfile.TemporaryDirectory()as t:
    p=Path(t)/'Gate.obl'
    def run(src,act='run',status=0):
        p.write_text(src)
        q=subprocess.run([exe,act,p],capture_output=True)
        assert q.returncode==status,(q.stderr[:230],q.stdout[:220])
        z=json.loads(q.stdout)['payload']
        assert z['input']['source_sha256']==sha(src.encode())
        return z['result']
    info=run(s,'check')
    print('checker',sum(info['paid_change_costs'].values()),'explicit',s.count('change('),'enact',s.count('enact('),'other',s.count('other('))
    assert info['paid_change_costs']['paidSign']==1 and s.count('change(')==1
    q=run(s)
    assert q['all_satisfied']
    v=q['values']
    assert v['paidSign']==F==v['signBit']
    for i,w in enumerate(words):
        act=v['actual'+str(i)]
        assert act['phase']==2*F[i] and act['x']==act['z']=='0000'
    J=q['judgments']
    assert J[0]['evidence']['collision']==[0,3]
    print('evidence', [r['evidence']for r in J[:4]])
    print('post-repair', [r['evidence']for r in J[6:11]])
    print('pop', [r['evidence']for r in J if r['head']=='covers'and r['mode']=='refute'][-2:])
    def reverse(m):return m[0]+'\n'+('refute'if m[1]=='prove'else 'prove')+m[2]
    h=run(re.sub('^(prove|refute)( .*)$',reverse,s,flags=re.M),status=2)
    assert h['values']==v and len(h['judgments'])==2*len(J)
    for i,j in enumerate(h['judgments']):
        assert j['satisfied']==(i%2==0) and j['evidence']==J[i//2]['evidence']
    print('PASS',len(J),'native judgments and polarity twins')
