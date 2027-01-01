"""The actual bank, full history fibre, signed decision and clean read circuit."""
from collections import Counter,defaultdict
from functools import lru_cache,reduce
from operator import xor
import itertools as it,json,sys
from pathlib import Path
assert __debug__
def save(name,obj):
    p=Path('data',name+'.json')
    s=json.dumps(obj,sort_keys=True,indent=1)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s,name
def load(path):return json.loads(Path(path).read_text())
M=(22,41,73,134,97,146,148,104)
H=(36,96,67,99,100)
@lru_cache(None)
def B(x,y):return sum((r&y).bit_count()for i,r in enumerate(M)if x>>i&1)%2
def T(h,x):return x^(h*B(h,x))
def rank(V):
    D={}
    for x in V:
        while x:
            i=x.bit_length()
            if i not in D:D[i]=x;break
            x^=D[i]
    return len(D)
L=load('inputs/simultaneous-axis-replay.json')['simultaneous']
Z=[z for z in range(256) if not any(B(z,h)for h in H)]
Z0=[z for z in Z if not B(z,128)]
def begin(r,z=0):
    return ([1,2,4,8]if r['tag']=='E'else[14,13,11,7])+[16,32,64,128,r['h']^z]
def turn(v,i,j,hit=1):
    assert i!=j and B(v[i],v[j])==hit
    v[j]=T(v[i],v[j])
    assert rank(v)==8
def act(v,ops):
    for i,j in ops:turn(v,i,j)
def layout(r,z):
    v=begin(r,z);act(v,r['ops'])
    assert v==[x^z if x in H else x for x in r['final']]
    return v
def numbers(w):return [ord(a)-65 for a in w]
def inversion(w):return sum(a>b for i,a in enumerate(w)for b in w[i+1:])%2
def effect(w,p):
    for i in numbers(w):p=T(H[i],p)
    return p
def data(w):
    g=[128];m=[0]
    for i in numbers(w):
        if not B(g[-1],H[i]):return
        g.append(g[-1]^H[i]);m.append(m[-1]^1<<i)
    assert not B(g[4],100) and g[8]==128
    p=inversion(w);effects=[]
    for e in ('','E'):
        a=w[:4]+e+w[4:];t=list('*ABCDE')
        for i in numbers(a):t[0],t[i+1]=t[i+1],t[0]
        assert p==(t[1]=='C') and B(64,effect(a,64))==(p^int(bool(e)))
        effects.append(dict(permutation=''.join(t),columns=[effect(a,1<<i)for i in range(8)],probe=effect(a,64)))
    return dict(w=w,g=g,p=p,mask=m,distinct=len(set(w[:4]))==4,effects=effects)
W=sorted(filter(None,(data(''.join(x))for x in sorted(set(it.permutations('AABBCCDD'))))),key=lambda a:not a['distinct'])
assert len(W)==44 and sum(w['distinct']for w in W)==16
def read(v,z):
    a=lambda i,j:B(H[i]^z,v[j])
    u,t,b,c=a(0,1),a(0,4),a(1,3),a(3,2)
    return (u,t,b,c)
def cen(r,z,w):
    v=layout(r,z);start=v.copy();hit=1-B(128,z)
    slots=[v.index(a^z)for a in H]
    idx=numbers(w['w'])
    turn(v,slots[idx[0]],7,hit)
    if not hit:
        act(v,r['ops'][::-1]);assert v==begin(r,z)
        return
    u,t,b,c=read(v,z);ok=t and not (b if u else c)
    assert ok==(z==0)
    g=[128,v[7]]
    x=t^B(v[7],v[4])
    for j,i in enumerate(idx[1:],2):
        turn(v,slots[i],7)
        g.append(v[7])
        if j==3:y=u^B(v[7],v[1])
        if j==4:turn(v,slots[4],7,0)
        if j==6:m=B(v[7],v[slots[1]])
        if j==7:l=1^B(v[7],v[slots[0]])
    assert v==start and all(a==w['g'][k]^(z if k%2 else 0)for k,a in enumerate(g))
    act(v,r['ops'][::-1]);assert v==begin(r,z)
    if w['distinct']:
        assert [x,y,l,m]==[int(w['w'][0]=='C'),int(w['w'][1]=='D'),int(w['w'][5]=='A'),int(w['w'][4]=='D')]
        assert x^y^l^m^1==w['p']
        assert B(16,g[2])^B(16,g[6])==w['p']
        return 8*x+4*y+2*l+m
def census():
    src=load('inputs/all-seeds-shortest-replay.json')
    ref=load('inputs/nine-role-gate-results-20270101.json')['all']['results']
    C=Counter();pos=0;split=0
    for tag in 'EU':
        for a in src[tag]['paths']:
            r=ref[pos];pos+=1
            assert (tag,a['seed'])==(r['tag'],r['seed'])
            for key in ('positive','negative'):
                row=r[key];v=begin(dict(h=a['seed'],tag=tag));old=v.copy()
                act(v,a['path']);assert v==a['final']
                j=row['target'];prep=row['prep']
                if prep:turn(v,v.index(prep),j)
                grades=row['order']
                if key=='positive':
                    split+=any(B(grades[0]^grades[2],b)*B(grades[1]^grades[3],b)for i,b in enumerate(v)if i!=j)
                w='ABCDD'+('ABC' if key=='negative' else 'CBA')
                assert row['sign']==inversion(w)
                for i in numbers(w[:4]+'E'+w[4:]):turn(v,v.index(grades[i]),j,int(i!=4))
                if prep:turn(v,v.index(prep),j)
                act(v,a['path'][::-1])
                assert old==v and row['writes']==2*len(a['path'])+8+2*bool(prep)
                C[row['writes']]+=1
    assert split==148 and C=={18:24,20:58,22:130,24:158,26:124,28:46}
    return C
def run():
    assert rank(H)==4 and len(Z)==16 and len(Z0)==8 and rank(Z0)==3
    assert all(B(i,j)==(i!=j)for i,j in it.product(H,repeat=2))
    assert all(len(a['ops'])==5 and a['final'][7]==128 and a['final'][4]==16 for a in L)
    cases=[];passes=0
    for r,z in it.product(L,Z):
        v=layout(r,z);raw=read(v,z);d=B(128,z)
        for i in range(4):
            assert B(v[7],H[i]^z)==((i%2==0)^d)
        row=dict(bank=r['tag'],seed=r['h'],z=z,miss=d,raw=raw,installed=v)
        if not d:
            u,t,b,c=raw
            assert ((t and not (b if u else c))==(z==0))
            row['codes']=[cen(r,z,w)for w in W]
            assert sorted(row['codes'][:16])==list(range(16))
            passes+=44
        else:
            for w in W:assert cen(r,z,w)==None
        cases.append(row)
    assert passes==3520
    for r in L:
        masks=[1,4,3 if r['tag']=='E'else 2,7]
        assert len({tuple(B(z,r['final'][i])for i in masks)for z in Z})==16
    print('Ten layouts × 16 shifts × 44 offers. Complete',passes,'first-miss',7040-passes)
    for n in [16,44]:
        for j in range(2):
            blocks=defaultdict(list)
            for w in W[:n]:blocks[tuple(w['effects'][j]['columns'])].append(w['p'])
            assert all(len(set(a))==1 for a in blocks.values())
            print('words, attempted E, full effects, sizes',n,j,len(blocks),sorted(map(len,blocks.values())))
    print('Restored execution counts by grade writes',census())
    save('service',dict(histories=W,worlds=cases,layouts=L,H=H,shifts=Z,passed=Z0))
if __name__=='__main__':run()
