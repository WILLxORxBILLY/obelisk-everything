"""Grade and signed word replays. The billing boundary is specified in Native.md."""
import json,sys,hashlib,itertools
from collections import Counter
from functools import reduce
from pathlib import Path
assert __debug__
HERE=Path(__file__).resolve().parent
GATE=HERE.parent.parent/'gate'
ROWS=[22,41,73,134,97,146,148,104]
BASIS=[(6,33),(9,18),(105,106),(151,255)]
H=[36,96,67,99,100]
BANK={
'E':([1,2,4,8,16,32,64,128],[(8,5),(0,1),(5,1),(1,2),(2,6)],[(2,0),(1,0)],[3,4,0]),
'U':([14,13,11,7,16,32,64,128],[(8,5),(5,3),(3,6),(0,1),(5,1)],[],[0,4,2])}
def B(x,y):return sum((r&y).bit_count()for i,r in enumerate(ROWS)if x>>i&1)%2
def q(x):return (x.bit_count()+sum((r&x&((1<<i)-1)).bit_count()for i,r in enumerate(ROWS)if x>>i&1))%2
X=[sum(B(i,v)<<j for j,(_,v)in enumerate(BASIS))for i in range(256)]
Z=[sum(B(i,u)<<j for j,(u,_)in enumerate(BASIS))for i in range(256)]
def beta(i,j):return (Z[i]&X[j]).bit_count()%2
def mul(p,r):
    i,s=p;j,t=r
    return i^j,s^t^beta(i,j)
def inv(p):return p[0],p[1]^q(p[0])
def code(i):return ''.join('IXZJ'[(X[i]>>j&1)+2*(Z[i]>>j&1)] for j in range(4))
def fuse(items,f):return reduce(lambda a,b:f+'('+a+','+b+')',items)
def grade(x):return fuse(['p'+str(i) for i in range(8) if x>>i&1],'other')
def signed_cross(st,k):
    t=list(st);p,r=t[k:k+2]
    t[k:k+2]=[mul(r,p) if B(p[0],r[0]) else r,p]
    return tuple(t)
def pulse(st,bit):
    for _ in range(3):st=signed_cross(st,1^bit)
    return st
def pack(xs):return json.dumps(xs,separators=(',',':'))
def vec(xs):return '['+','.join(xs)+']'
def check_algebra():
    assert len(set(zip(X,Z)))==256 and all(beta(i,i)==q(i)for i in range(256))
    assert all(beta(i,j)^beta(j,i)==B(i,j) for i in range(256) for j in range(256))
    assert all(q(x)==0 for x in H)
    print('All 256 squares and 65536 commutators verified, codes H',*[code(i) for i in H])
    for tag,(root,path,setup,I) in BANK.items():
        b=root+[67]
        for i,j in path:b[j]^=b[i]
        assert [b[7],b[6]]==[128,36]
        poses=set()
        ext=[j for j,g in enumerate(b)if g not in H+[128]]
        for n in range(3):
            def walk(v,k):
                if not k:yield v;return
                for j in ext:
                    for i in range(9):
                        if B(v[i],v[j]):
                            z=v.copy();z[j]^=v[i]
                            yield from walk(z,k-1)
            for bank in walk(b,n):
                for i,j,k in itertools.permutations(ext):
                    x,y,z=map(bank.__getitem__,(i,j,k))
                    if all(q(u) for u in (x,y,z))and not B(x,y)and B(z,x)and B(z,y):poses.add((x,y,z))
            if poses:break
        assert n==len(setup)
        for i,j in setup:b[j]^=b[i]
        v=tuple(b[i]for i in I)
        assert v in poses
        print(tag,'minimum held setup to square-one guard',n,'triple',v)
        for signs in itertools.product(range(2),repeat=3):
            st=tuple(zip(v,signs))
            for a,c in itertools.product(range(2),repeat=2):
                u=pulse(st,a)
                t=pulse(u,c)
                assert t==((st[1],st[0],st[2]) if a^c else st)
                assert pulse(t,a^c)==st
        # Universal grade-only E obstruction. A generator transposes the
        # isolated slot and translates the ordered pair phase mod 3.
        if tag=='E':
            ij=tuple((i,0)for i in (1,16)); assert signed_cross(signed_cross(signed_cross(ij,0),0),0)==ij
            phases=[ij,signed_cross(ij,0),signed_cross(signed_cross(ij,0),0)]
            assert len(set(phases))==3
            def pose(i,t):return phases[t][:i]+((8,0),)+phases[t][i:]
            for i,t,k in itertools.product(range(3),range(3),range(2)):
                ip=(2*k+1-i if i in (k,k+1) else i)
                assert signed_cross(pose(i,t),k)==pose(ip,(t+int(ip==i))%3)
    words=json.loads((GATE/'routes.json').read_text())['words']
    print('Words',len(words),'distinct',sum(len(set(w['w'][:4]))==4 for w in words))
    # Check the first fault independently at every single use.
    n=0
    for w in words:
        vv=[(H[ord(c)-65],0)for c in w['w']]
        for j in range(8):
            for stable in (False,True):
                p=reduce(mul,[(g,int((g==vv[j][0]) if stable else (i==j)))for i,(g,s)in enumerate(vv)])
                assert p==(0,w['z']^int(not stable))
                n+=1
    print('All single-use versus stable actor substitutions',n)
    # Smallest legal minus correction under the H menu.
    ps=[((128,0),'')]
    for k in range(7):
        minus=[w for p,w in ps if p==(128,1)]
        if minus:break
        ps=[(mul(p,(g,0)),w+chr(i+65))for p,w in ps for i,g in enumerate(H)if B(p[0],g)]
    assert k==6 and 'ABCABC' in minus
    print('Shortest H corrections',k,minus)
class Program:
    def __init__(self):
        self.s=['# Two initial orientations x 44 words x terminal twins x E/U. Immutable versions.','model Return {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',
                ' compare = '+pack([[B(1<<j,1<<k)for k in range(8)]for j in range(8)]),'}']
        self.G={};self.S={};self.M={};self.rows=[];self.ctrl={};self.cols={}
        self.word((0,1),'word("-IIII")','minusI')
        self.word((0,0),'word("IIII")','plusI')
    def reg(self,val,expr,name=None):
        k=name or 'g'+str(len(self.G))
        self.G[k]=val;self.s.append(k+' = '+expr)
        return k
    def word(self,val,expr,name=None):
        k=name or 'w'+str(len(self.S))
        self.S[k]=val;self.s.append('word '+k+' = '+expr)
        return k
    def mult(self,p,r):return self.word(mul(self.S[p],self.S[r]),f'enact({p},{r})')
    def inverse(self,p):return self.word(inv(self.S[p]),f'enact({p},"inv")')
    def num(self,e):
        k='n'+str(len(self.s));self.s.append(k+' = '+e);return k
    def sig(self,p):return self.num(f'enact({p},"sign")')
    def pulse(self,o,bit,v):
        k=self.num(f'other(unit,{bit})')
        p=self.num(f'braid({o},[{k},{k},{k}])')
        m=pulse(self.M[o],v);self.M[p]=m
        return p
    def step(self,G,S,i,j,undo=False):
        a,x=G[i],G[j];v,u=self.G[a],self.G[x]
        ok=B(v,u)
        G[j]=self.reg(u^(v*ok),f'turn({a},{x})')
        if ok:S[j]=self.mult(S[j],self.inverse(S[i])if undo else S[i])
        assert self.S[S[j]][0]==self.G[G[j]]
        return ok
    def row(self,**kw):
        for k,v in kw.items():self.cols.setdefault(k,[]).append(v)
    def emit(self):
        W=json.loads((GATE/'routes.json').read_text())['words']
        entry=json.loads((GATE/'entry.json').read_text())['runs']
        for tag,(roots,path,setup,I) in BANK.items():
            self.s.append('# '+tag+' installation from original eight. other on the live junction is a licensed silent addition.')
            G=[self.reg(i,grade(i))for i in roots]
            S=[self.word((i,0),'word("'+code(i)+'")')for i in roots]
            if tag=='E':self.s.append(f'unit = compare({G[0]},{G[1]})')
            G0,S0=G.copy(),S.copy()
            assert B(*roots[:2]) and not B(3,64)
            G.append(self.reg(3,f'produce({G[0]},{G[1]})'));S.append(self.mult(S[0],S[1]))
            self.reg(3,f'turn({G[6]},{G[8]})','wouldStay'+tag)
            G[8]=self.reg(67,f'other({G[8]},{G[6]})','live'+tag)
            S[8]=self.mult(S[8],S[6])
            for i,j in path:assert self.step(G,S,i,j)
            bank=[self.G[a]for a in G]
            assert all(y['final']==bank for y in entry if y['tag']==tag)
            slots=[bank.index(i)for i in H]
            # The three outsiders are used only on the temporal branch.
            Gt,St=G.copy(),S.copy()
            for i,j in setup:assert self.step(Gt,St,i,j)
            reg=self.num(vec([Gt[i]for i in I]))
            self.M[reg]=tuple(self.S[St[i]]for i in I)
            marker=100
            assert [B(marker,p[0])for p in self.M[reg][:2]]==[1,0]
            for i,j in setup[::-1]:assert self.step(Gt,St,i,j,True)
            assert [self.S[p]for p in St]==[self.S[p]for p in S]
            assert [self.G[p]for p in Gt]==bank
            # Branches reuse the same immutable installation.
            A=slots[0]
            mark=G[slots[-1]]
            guard=self.reg(164,f'produce({G[7]},{G[A]})','child'+tag)
            assert B(self.G[G[7]],self.G[G[A]])
            shift=S[7]
            for start in (0,1):
                S[7]=self.mult(shift,'minusI')if start else shift
                x0=S[7]
                assert self.S[x0]==(128,start)
                ref=self.mult(x0,S[A])
                if tag=='E' and not start:self.ctrl['anchor']=(ref,x0,S[A])
                assert self.S[ref][0]==self.G[guard]
                first=self.sig(x0);memory=self.pulse(reg,first,start)
                for w in W:
                    name=w['w']
                    self.s.append(f'# {tag}  initial sign {start}  {name[:4]} [E refuses] {name[4:]}')
                    g,s=G.copy(),S.copy()
                    old=[]
                    for j,c in enumerate(name[:4]+'E'+name[4:]):
                        i=slots[ord(c)-65]
                        if j==4:attempt=self.num(f'compare({G[i]},{g[7]})')
                        before=g[7];assert self.step(g,s,i,7)==(j!=4)
                        if (tag,start,name)==('E',0,'ABCDDABC') and j in (0,4):
                            self.ctrl[j]=(g[7],g[i],before)
                        old.append(self.G[g[7]])
                    assert self.G[g[7]]==128 and self.S[s[7]]==(128,start^w['z'])
                    pred=self.sig(self.mult(self.inverse(x0),s[7]))
                    for f in (0,1):
                        end=self.mult(s[7],'minusI'if f else 'plusI')
                        truth=w['z']^f
                        terminal=self.mult(self.inverse(ref),self.mult(end,S[A]))
                        assert self.S[terminal]==(0,truth)
                        theta=self.sig(terminal)
                        sec=self.sig(end)
                        endPulse=self.pulse(memory,sec,start^truth)
                        reply=self.num(f'other(unit,compare({mark},{endPulse}))')
                        back=self.pulse(endPulse,reply,truth)
                        assert self.M[back]==self.M[reg]
                        # Direct correction by inverse of the observed central word.
                        corrected=self.mult(end,self.inverse(terminal))
                        closed=self.mult(self.inverse(ref),self.mult(corrected,S[A]))
                        assert self.S[corrected]==self.S[x0]and self.S[closed]==(0,0)
                        # Separate H-hit controller. Both potential leaves are checked as values.
                        h,u=g.copy(),s.copy();u[7]=end
                        for j in (0,1,2)*2:assert self.step(h,u,slots[j],7)
                        assert self.S[u[7]]==(128,start^truth^1)
                        erased=self.sig(self.mult(self.inverse(x0),corrected))
                        self.row(anchor=theta,predict=pred,temporal=reply,obsA=first,obsB=sec,refusal=attempt,
                            hitRepair=self.sig(u[7]),afterClose=self.sig(closed),afterErase=erased)
                        self.rows.append([tag,name,start,f,old,w['z'],truth])
            # Both repairs return the original installed word, so share the same undo.
            S[7]=shift
            for i,j in path[::-1]:assert self.step(G,S,i,j,True)
            G[8]=self.reg(3,f'other({G[8]},{G[6]})')
            S[8]=self.mult(S[8],self.inverse(S[6]))
            assert self.G[G.pop()]==3
            closed=self.mult(self.inverse(S.pop()),self.mult(S[0],S[1]))
            assert self.S[closed]==(0,0)
            assert [self.G[k]for k in G]==roots
            assert [self.S[k]for k in S]==[self.S[k]for k in S0]
        self.finish()
        return '\n'.join(self.s)+'\n'
    def finish(self):
        out=self.s
        n=len(self.rows)
        out.append('read zero = '+pack([0]*n))
        for k,v in self.cols.items():out.append('read '+k+' = '+vec(v))
        for k,j in [('formal',5),('actual',6),('fault',3)]:out.append('read '+k+' = '+pack([r[j]for r in self.rows]))
        out+=['read errP = other(predict,formal)','read errW = other(anchor,actual)','read errT = other(temporal,actual)',
              'read errH = other(branch(temporal,hitRepair,obsB),obsA)',
              'read errF = other(other(anchor,predict),fault)',
              'read badProtocol = other(other(obsA,obsB),fault)']
        out+=['prove force(zero,0,'+i+',0)'for i in ('errP','errW','errT','errH','errF','refusal','afterClose','afterErase')]
        out+=['refute covers([predict,refusal],actual)','refute covers(obsB,actual)','refute covers(afterErase,actual)',
              'prove covers([obsA,obsB],actual)','prove covers(anchor,actual)','prove covers(temporal,actual)',
              'refute covers(badProtocol,actual)']
def main():
    check_algebra()
    p=Program();src=p.emit()
    for tag in 'EU':
        t=[r for r in p.rows if r[0]==tag]
        assert len(t)==176
        for flag in [False,True]:
            cases=[r for r in t if not flag or len(set(r[1][:4]))==4]
            print(tag,'distinct' if flag else 'broad','(start fault)' ,
                [tuple(Counter(v[6] for v in cases if v[2:4]==list(af))[j]for j in range(2))for af in itertools.product(range(2),repeat=2)])
    for k,d in [('Service.obl',src),('cases.json',pack(p.rows)+'\n')]:
        if '--build' in sys.argv:(HERE/k).write_text(d)
        assert d==(HERE/k).read_text()
        print(k,len(d.encode()),hashlib.sha256(d.encode()).hexdigest())
    print('Grades, signed words, guard poses',len(p.G),len(p.S),len(p.M))
if __name__=='__main__':main()
