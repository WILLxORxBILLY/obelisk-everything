"""Native broad rollback and the actual 4382-row sign packet. Python 3.11+."""
from pathlib import Path
from collections import Counter,defaultdict
from fractions import Fraction
import csv,json,os,runpy,sys
os.chdir(Path(__file__).resolve().parent)
assert __debug__
base=runpy.run_path('../../service/native/service.py')
B,Program,H,BANK,grade,code,vec,pack=(base[k]for k in ('B','Program','H','BANK','grade','code','vec','pack'))
A='ABCDE'
members=json.loads(Path('../../gate/centre.json').read_text())['words']
def extend(w):return w[:4]+'E'+w[4:]
routes=[extend(w) for w in members]
def z(u):
    w=u.replace('E','')
    return sum(a>b for j,b in enumerate(w) for a in w[:j])%2
def bits(n,k):return tuple((n>>j)&1 for j in range(k))
def walk(u,g):
    yield u,g
    for i,a in enumerate(A):
        if (a=='E')!=(len(u)==4) or len(u)==9 or u.count(a)==2:continue
        if B(H[i],g)==int(a!='E'):
            yield from walk(u+a,g^(H[i]if i!=4 else 0))
U=dict(walk('',128))
W=[u for u in U if len(u)==9]
assert sorted(W)==sorted(extend(r['w'])for r in json.load(open('../../gate/routes.json'))['words'])
assert sorted(routes)==sorted(u for u in W if len(set(u[:4]))==4)
G={u:g for u,g in U.items()if any(w.startswith(u)for w in W)}
P=sorted(G,key=lambda u:(len(u),u))
assert len(G)==231 and len(W)==44
def q(u):return G[u],z(u)
def makeIDs(f):
    S=Counter();d={}
    for u in P:
        d[u]=S[f(u)];S[f(u)]+=1
    return d,S
rank,gradeN=makeIDs(G.get)
index,jointN=makeIDs(q)
assert (max(gradeN.values()),max(jointN.values()))==(59,43)
def sid(u):
    return bits(G[u],8)+bits(rank[u],6)
def maskbits(v):return ((v&12)<<2)|(v&3)
# Decode odd multiplicities solely from the moving grade.
def residual(g):
    choices=[]
    for m in range(16):
        a=128
        for i in range(4):
            if (m>>i)&1:a^=H[i]
        if a==g:choices.append(''.join(A[i]for i in range(4)if m>>i&1))
    assert len(choices)==1
    return choices[0]
def prefixes():
    profile=[];ids={};classes={}
    for h in range(10):
        V=[u for u in P if len(u)==h]
        legal={u:tuple(w[h:]for w in W if w.startswith(u))for u in V}
        signed={u:tuple((w[h:],z(w))for w in W if w.startswith(u))for u in V}
        for u in V:
            for v in V:
                assert ((G[u],signed[u])==(G[v],signed[v]))==((q(u),legal[u])==(q(v),legal[v]))
        key=lambda u:(G[u],signed[u])
        for u in V:ids[u]=classes.setdefault(key(u),len(classes))
        cnt=lambda f:Counter(f(u)for u in V)
        m=cnt(G.get);d=cnt(q);e=cnt(key)
        profile.append([h,len(V),len(m),max(m.values()),len(d),max(d.values()),len(e),max(e.values())])
        for u in routes:
            for v in routes:
                assert (q(u[:h])==q(v[:h]))==(key(u[:h])==key(v[:h]))
    assert len(classes)==sum(x[-2]for x in profile)==85
    print('cut prefixes grade peak charge+grade peak signed peak')
    for t in profile:print(*t)
    return profile,ids
def install(p,tag):
    roots,path,*_=BANK[tag];p.s.append('# '+tag+' opening. Slot 8 uses licensed other on the live product.')
    a=[p.reg(i,grade(i))for i in roots]
    v=[p.word((i,0),'word("'+code(i)+'")')for i in roots]
    if tag=='E':p.s.append('unit = compare(p0,p1)')
    assert B(*roots[:2]) and not B(3,64)
    a.append(p.reg(3,f'produce({a[0]},{a[1]})'))
    v.append(p.mult(v[0],v[1]))
    a[8]=p.reg(67,f'other({a[8]},{a[6]})')
    v[8]=p.mult(v[8],v[6])
    for i,j in path:assert p.step(a,v,i,j)
    actors={c:[a[next(i for i,k in enumerate(a)if p.G[k]==g)],v[next(i for i,k in enumerate(a)if p.G[k]==g)]]for c,g in zip(A,H)}
    assert p.G[a[7]]==128 and B(128,36)
    p.reg(164,f'produce({a[7]},{actors["A"][0]})')
    ref=p.mult(v[7],actors['A'][1])
    return a[7],v[7],actors,ref
def read(p,k,v):
    p.s.append('read '+k+' = '+v);return k
def col(p,k,x):return read(p,k,pack(list(x)))
def columns(p,k,X):return [col(p,k+str(i),v)for i,v in enumerate(zip(*X))]
def tree(p,inp,labels,outputs,cache):
    # Branch on a bit only when the realized input subdomain is split.
    def split(L,j):
        values={outputs[i]for i in L}
        if len(values)==1:return ['nil','one'][values.pop()]
        assert j<len(labels)
        pair=[split(u,j+1)if (u:=[i for i in L if inp[i][j]==b])else None for b in (0,1)]
        if not all(pair)or pair[0]==pair[1]:return pair[0] or pair[1]
        a=f'branch({labels[j]},{pair[1]},{pair[0]})'
        if a not in cache:cache[a]=read(p,'gate'+str(len(cache)),a)
        return cache[a]
    return split(range(len(inp)),0)
def err(p,k,x,y):return read(p,k,f'other({x},{y})')
def eq(p,k):p.s.append('prove force(nil,0,'+k+',0)')
def prefix():
    p=Program();p.s[0]='# Entire broad prefix tree. Every input to the inverse is a destination grade and six retained bits.'
    V=P[1:];n=len(V);checks=[];cf=[]
    for tag in BANK:
        a,w,Held,ref=install(p,tag)
        d={'':(a,w)};charges=[];undo=[];hit=[];plain=[]
        for u in V:
            a,w=d[u[:-1]]
            r,s=Held[u[-1]]
            t=p.reg(G[u],f'turn({r},{a})')
            bit=p.num(f'compare({r},{a})')
            hit.append(bit)
            pred=w
            out=p.mult(w,s)if u[-1]!='E' else w
            assert p.S[out][0]==G[u]
            d[u]=t,out
            rev=p.mult(out,p.inverse(s))if u[-1]!='E' else out
            assert p.S[rev]==p.S[w]
            undo.append(p.sig(p.mult(p.inverse(pred),rev)))
            p.reg(G[u[:-1]],f'turn({r},{t})')
            v=out
            for c in residual(G[u])[::-1]:v=p.mult(v,p.inverse(Held[c][1]))
            signed=p.mult(p.inverse(ref),p.mult(v,Held['A'][1]))
            assert p.S[signed]==(0,z(u))
            charges.append(p.sig(signed));plain.append(p.sig(out))
        cf.append((charges,undo,hit,plain))
    col(p,'nil',[0]*n);col(p,'one',[1]*n)
    want=col(p,'truth',[z(u)for u in V])
    hits=col(p,'hit',[int(u[-1]!='E')for u in V])
    for tag,(C,T,J,L) in zip(BANK,cf):
        checks.extend([err(p,'chargeErr'+tag,read(p,'charge'+tag,vec(C)),want),read(p,'residual'+tag,vec(T)),
                       err(p,'hitErr'+tag,read(p,'respond'+tag,vec(J)),hits)])
        read(p,'raw'+tag,vec(L))
    checks.append(err(p,'sectionDifference','rawE','rawU'))
    x=[sid(u[:-1])+bits(A.index(u[-1]),3)for u in V]
    y=[sid(u)for u in V]
    assert len(set(x))==len(set(y))==230
    labels=columns(p,'pre',x);expect=columns(p,'post',y)
    cache={}
    destination=[tree(p,x,labels,c,cache)for c in zip(*y)]
    # Use fresh input columns from the reference destination table. The decoder
    # is tested independently, then compared with the forward results.
    back=[tree(p,y,expect,c,cache)for c in zip(*x)]
    back=[read(p,'decoded'+str(j),'other(nil,'+x+')')for j,x in enumerate(back)]
    print('Forward and reverse shared branches',len(cache),'on',len(V),'edges')
    raw=checks.pop()
    for i,(a,b)in enumerate(zip(destination+back,expect+labels)):checks.append(err(p,'mismatch'+str(i),a,b))
    for v in checks:eq(p,v)
    p.s+=['refute force(nil,0,'+raw+',0)','refute covers('+vec(expect[:8])+',chargeE)',
          'refute covers('+vec(expect[:8]+['chargeE'])+','+vec(labels[-3:])+')',
          'prove covers('+vec(expect)+','+vec(labels)+')']
    return p
def packet():
    R=list(csv.DictReader(open('../../marked/packet.csv')))
    assert len(R)==4382 and len({r['name']for r in R})==294
    assert all(r['phase']=='' and r['weight']=='512'and int(r['name'])==j for j,r in enumerate(R[:286]))
    assert Counter(r['four_slide']for r in R[:286])=={'1':269,'-1':17}
    active=R[286:]
    tap=[[],[],[],[]];codes=[]
    for j in range(8):
        row=active[512*j:512*(j+1)]
        assert all(int(r['phase'])==i and int(r['name'])==286+j and r['weight']=='1'for i,r in enumerate(row))
        assert sorted(int(r['raw_rank'])for r in row)==list(range(512))
        for i,r in enumerate(row):
            v=tuple(int(row[(i+lag)%512]['raw_rank'])&1 for lag in (0,4,6,10))
            for a,b in zip(tap,v):a.append(b)
            x=sum(b<<k for k,b in enumerate(v))
            assert (51&int(r['X6']))==maskbits(x) and int(r['four_slide'])==(-1)**z(routes[x])
            codes.append(x)
    assert all(codes[j*512:(j+1)*512]==codes[:512]for j in range(8))
    assert len(set(r['leaves']for r in active))==4096
    n=len(R);p=Program();p.s[0]='# 4382 raw cases in original order. Active calls are masked off for 286 inactive flats.'
    ends={}
    for tag in BANK:
        a,w,Held,ref=install(p,tag)
        leaves={}
        for x,u in enumerate(routes):
            g=a;out=w
            for j,c in enumerate(u):
                r,s=Held[c]
                assert bool(B(p.G[r],p.G[g]))==(j!=4)
                g=p.reg(G[u[:j+1]],f'turn({r},{g})')
                if j!=4:out=p.mult(out,s)
            signed=p.mult(p.inverse(ref),p.mult(out,Held['A'][1]))
            assert p.S[signed]==(0,z(u))
            k=tag+'r'+str(x);p.s.append(k+' = enact('+signed+',"sign")')
            leaves[x]=k
        ends[tag]=leaves
    col(p,'nil',[0]*n);col(p,'one',[1]*n)
    col(p,'active',[0]*286+[1]*4096)
    columns(p,'tap',[(0,)*4]*286+list(zip(*tap)))
    want=col(p,'fourSlide',[int(r['four_slide']=='-1')for r in R])
    col(p,'original',[int(r['original']=='-1')for r in R])
    col(p,'flat',[int(r['original']=='-1') if r['phase']=='' else 0 for r in R])
    assert all(r['original']==r['four_slide']for r in R[:286])
    checks=[]
    for tag,leaves in ends.items():
        # Every row names the return sign calculated by the corresponding signed
        # leaf, also checked independently below against the four historical taps.
        v=vec([leaves[0]]*286+[leaves[x]for x in codes])
        read(p,'leaf'+tag,v)
        r=read(p,'gate'+tag,f'branch(active,leaf{tag},flat)')
        checks.append(err(p,'answerErr'+tag,r,want))
    read(p,'outward','other(tap0,tap1)')
    read(p,'incoming','other(tap2,tap3)')
    read(p,'mask35','other(outward,tap3)')
    read(p,'mask51','other(outward,incoming)')
    read(p,'fromBits','branch(active,mask51,flat)')
    checks.append(err(p,'attachment','fromBits','gateE'))
    # The strict live prefixes on the attached stream. At each cut, only issued
    # directions are used. A separate broad decoder above covers every prefix.
    action=[]
    # LSB of i sends A/C. MSB sends B/D. Opposite pair completes each leg.
    for j,v in enumerate([('nil','tap0'),('one','tap1'),('nil','nt0'),('one','nt1'),
                          ('nil','nil'),('one','nt3'),('nil','nt2'),('one','tap3'),('nil','tap2')]):
        if j==0:
            for i in range(4):err(p,'nt'+str(i),'one','tap'+str(i))
        action.append([read(p,f'letter{j}b{k}',f'change(active,{bit})') for k,bit in enumerate([*v,'one'if j==4 else 'nil'])])
    words=[u for u in routes];labels={}
    for h in range(10):
        # Bits of the first letter from each pair of calls suffice. Compute a
        # fresh prefix encoder and invert it without the forward letter.
        actual=[r[:h]for r in words];inputMat=[tuple(v for a in u for v in bits(A.index(a),3))for u in actual]
        names=sum(action[:h],[])
        at=[sid(u)for u in actual]
        memory=[tree(p,inputMat,names,c,labels)for c in zip(*at)]
        short=[tree(p,at,memory,c,labels)for c in zip(*inputMat)]
        for j,(a,b)in enumerate(zip(short,names)):
            if a!=b:checks.append(read(p,f'rt{h}b{j}',f'change(active,other({a},{b}))'))
        for j,a in enumerate(memory):read(p,f'cut{h}b{j}',f'change(active,{a})')
    for k in checks:eq(p,k)
    hist6=vec(['cut6b'+str(i)for i in range(14)])
    hist7=vec(['cut7b'+str(i)for i in range(14)])
    p.s+=['refute covers([flat,mask35],fourSlide)','refute covers([flat,tap3,outward],fourSlide)',
          'refute covers([flat,'+hist6+'],fourSlide)','prove covers([flat,'+hist7+'],fourSlide)',
          'refute covers(original,fourSlide)','prove covers([flat,tap2,mask35],fourSlide)']
    print('Raw names, rows, active words, gate attachments E/U',294,n,len(active),2*len(active))
    return p,codes[:512]

def archive(p,name):
    d='\n'.join(p.s)+'\n'
    if '--build'in sys.argv:Path(name+'.obl').write_text(d)
    assert Path(name+'.obl').read_text()==d
    print(name,len(p.G),'grade results',len(p.S),'signed results',sum(s.startswith(('prove ','refute '))for s in p.s),'judgments')
    return d
def tally(words,cells):
    x=defaultdict(lambda:[0,0])
    for u,c in zip(words,cells):x[c][z(u)]+=1
    U=sum(Fraction(4*a*b,(a+b)*len(words))for a,b in x.values())
    return dict(U=str(U),cells=sorted(x.values()))
def main():
    profile,ids=prefixes()
    p=prefix();archive(p,'Undo')
    r,x=packet();archive(r,'Packet')
    C=[routes[i]for i in x];rows=[]
    R=json.load(open('../../service/monitor/cuts.json'))['raw']
    for h in range(10):
        a=[w[:h]for w in C]
        grade=tally(C,[G[v]for v in a]);signed=tally(C,[q(v)for v in a]);history=tally(C,a)
        assert signed['U']==R['broadsigned'][h]['U'] and history['U']==R['broadhistory'][h]['U']
        rows.append([grade,signed,history])
        print(h,grade['U'],signed['U'],history['U'])
    data=dict(prefixes=[[u,G[u],rank[u],z(u),index[u],ids[u]]for u in P],profile=profile,cuts=rows)
    t=pack(data)+'\n'
    if '--build'in sys.argv:Path('packet.json').write_text(t)
    assert Path('packet.json').read_text()==t
if __name__=='__main__':main()
