"""Actual native grade words and a common reversible grant term synthesized from route.json."""
from shapes import *
with chdir(root.parent/'encounter'):
    from emit import Term,Native
source=json.loads(Path('evidence/route.json').read_text())
winner=source['reps'][source['index']]
word=parse(winner['word'])
codes=source['program']
def encode(x,y,c):return x+(y<<7)+(c<<14)
def code(m,e):
    i,j=e;row=walks(m)[2]
    return encode(row[i]%128,row[j]%128,((m[i]&m[j]).bit_count()>>1)&1)
grants={encode(*s):v for *s,v in codes}
def menu(m):return {e for e in OFFERS if (m[e[0]]>>e[1])&1 and code(m,e) in grants}
def compress():
    yes=set(grants);no=set()
    for q in winner['events']:
        m=tuple(q['M']);no.update(code(m,e) for e in positive(m)if e not in menu(m))
    for d in range(16):
        for keep in combinations(range(15),d):
            mask=sum(1<<i for i in keep)
            if {x&mask for x in yes}.isdisjoint({x&mask for x in no}):return keep,mask
class Gate(Term):
    def build53(self):
        keep,mask=compress();print('minimum coordinate subset of 15 for reversible grant',keep)
        M=[[self.zero]*8 for _ in R]
        for i,j in combinations(R,2):
            M[i][j]=M[j][i]=Native.carry(self,i,j,0)
        f=[[self.one] for _ in R]
        for d,h in enumerate([3,6,7]):
            f=[self.plus([[self.gate(M[i][j],b) for b in f[j]] for j in R if j!=i],h) for i in (R if d<2 else range(2))]
        c=self.plus([[self.gate(M[0][j],M[1][j])] for j in range(2,8)],2)[1]
        fields=f[0]+f[1]+[c]
        def eq(w,k):
            return reduce(self.gate,[fields[t] if w>>t&1 else self.add(self.one,fields[t]) for t in k],self.one)
        a=self.sum(self.gate(eq(w,keep[:6]),eq(w,keep[6:])) for w in sorted({x&mask for x in grants}))
        return self.turn(self.delta(a,1),1)
def launch():
    term=Gate();out=term.build53()
    print('term',len(term.ops),dict(Counter(k for k,i,j in term.ops)))
    term.check(out,{'U':word},menu)
    bank={}
    def run(label,b,w,compiled=False):
        c=Native(b);g=b;v=c.orig;count=0
        for i,j in w:
            ok=bool(B(g[i],g[j]))
            if compiled:
                ok=(i,j) in menu(gram(g))
                y=term.materialize(c,v,(i,j),out)
            else:
                c.note('plant');y=c.turn(v[i],v[j])
            if ok:g=step(g,i,j);count+=1
            assert g[j]==c.v[y]
            v=put(v,j,y)
        c.readout(v,g)
        r=c.execute(label,v)
        bank[label]=r|dict(actualChanges=count,graded=compiled,word=fmt(w),result=g)
        print(label,len(w),count,'effective',r['peak'],'peak',r['gradeAlphabet'],'grades',r['dataValues'],'values',r['negative'],'reversals')
        return g
    for i,x in enumerate(source['reps']):
        run('Class'+str(i+1).zfill(2),BANKS[x['bank']],parse(x['word']))
    assert run('ToSix',U,word,True)==tuple(winner['events'][-1]['g'])
    assert run('Return',U,word+word[::-1],True)==U
    assert run('Suppressed',U,parse('07 16'),True)==step(U,0,7)
    assert run('Unfiltered',U,parse('07 16'))!=step(U,0,7)
    assert run('Excluded',U,parse('01'),True)==U
    h=apply(U,word)
    # Contract a geodesic from the newly suppressed opening pair. This is outside the selected policy.
    def shortest(m,i,j):
        q=[[i]];seen={i}
        for p in q:
            if p[-1]==j:return p
            for a in R:
                if a not in seen and (m[p[-1]]>>a)&1:q.append(p+[a]);seen.add(a)
    z=shortest(gram(h),0,7)
    assert len(z)==7
    suffix=tuple((v,0) for v in z[1:-1])
    print('contractions',fmt(suffix),'then 07')
    for k in range(6):
        g=apply(h,suffix[:k])
        assert B(g[0],g[7])==int(k==5)
        run('Repeat'+str(k),U,word+suffix[:k]+((0,7),))
    assert run('Seven',U,parse('07 10 30 63 46 26 52'))==run('Rival',U,parse('13 07 30 13 63 46 26 52'))
    assert run('ELeft',E,parse('01 23'))==run('ERight',E,parse('23 01'))
    assert run('UEarly',U,parse('07 01'))==run('UOther',U,parse('01 07'))
    r=run('ULeaf',U,parse('07 70'))
    assert r[0]==128 and gram(r)==gram(step(U,0,7))
    for ix,(u,v,old,new) in enumerate(json.loads(Path('evidence/triples.json').read_text())):
        b,x=next((b,x) for b in (E,U) for x in permutations(R,3)
                 if (B(b[x[0]],b[x[1]]),B(b[x[0]],b[x[2]]),B(b[x[1]],b[x[2]]))==(1,u,v))
        def replay(s,w):
            z=tuple(move(x,e) for e in parse(w))
            tag=f'Triple{ix:02}{s}'
            result=run(tag,b,z)
            assert bank[tag]['actualChanges']==len(z)
            return result
        assert replay('A',old)==replay('B',new)
    print(len(bank),'native programs',sum(x['negative'] for x in bank.values()),'reversals')
    save('native',bank)
if __name__=='__main__':launch()
