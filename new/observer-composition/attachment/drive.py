"""Route from acquired operands. Address of an active grade comes from its pairings, never from its slot."""
from native import *
MIX=(22,106,9,80,145)
def basis(g):return sum(signatures(g,gold)[:4],())
def keys(g):return tuple(choose(i,basis(g))for i in MIX)
def tag(x,k):return sum(B(x,w)<<i for i,w in enumerate(k))
def program():
    g=b=BANKS['E'];k=keys(b);out=[]
    for i,j in (*gold,MENU['Y']):
        out.append((tag(g[i],k),tag(g[j],k)));g=step(g,i,j)
    return out
CODES=program()
class Drive(Engine):
    def unlock(self,g,cmd):
        h=[];ok=None
        for t,(i,j)in enumerate(cmd):
            self.note('plant')
            g=g[:j]+(self.turn(g[i],g[j]),)+g[j+1:]
            self.note('stamp')
            pair=self.inspect(g,t)
            self.note('verify')
            ok=self.feed(h,ok,t,pair)
        self.note('keys')
        refs=tuple(self.carry(ok,h[7],self.total(r for j,r in enumerate(h)if (m>>j)&1))for m in MIX)
        return g,refs
    def issue(self,g,refs,instruction):
        def select(v,wanted,z):
            for m,r in enumerate(refs):
                x=self.carry(v,r,z)
                z=x if (wanted>>m)&1 else self.add(z,x)
            return z
        self.note('actor')
        a=self.total(select(v,instruction[0],v)for v in g)
        self.note('target')
        return tuple(self.turn(select(v,instruction[1],a),v)for v in g)
class Program(Drive,Native):pass

def verify():
    table={};avoid=set();N=0;bad=set();diff=[];stat={}
    d=Drive()
    for n,b in BANKS.items():
        h=basis(b);keys0=keys(b)
        active={choose(m,b):m for m in range(16)}
        for p in automorphisms(b):
            after,k=d.unlock(b,[(p[i],p[j])for i,j in gold[:4]])
            transformed=tuple(b[x]for x in p)
            assert k==keys(transformed)
        assert d.unlock(b,[(0,0)]*4)==(b,(0,)*5)
        prof=lambda x:tag(x,h)
        for g in live(b):
            avoid.update(tag(v,keys0)for v in g[4:])
            for v in g[:4]:
                assert table.setdefault(active[v],tag(v,keys0))==tag(v,keys0)
            for i,j in MENU.values():
                u=step(g,i,j)
                code=(tag(g[i],keys0),tag(g[j],keys0))
                assert d.issue(g,keys0,code)==u and d.issue(g,(0,)*5,code)==g
                N+=1
                if u==g:continue
                x,y=stamp(u)
                for p,s,(r,t)in opportunities(g):
                    if p==(i,j):continue
                    a,c=prof(x^r),prof(y^t)
                    assert (tag(x^r,keys0),tag(y^t,keys0))!=(0,0)
                    if not a or not c or a==c:bad.add(a|c)
                    diff.append((a,c))
        stat[n]=keys0
    assert len(set(table.values()))==len(table)==11 and not (avoid|{0})&set(table.values())
    assert N==648 and len(diff)==14304
    single=min(m.bit_count() for m in range(256)if all((a|c)&m for a,c in diff))
    A=set(range(1,256))-bad
    F={tuple(sorted([a,c,a^c]))for a,c in diff}
    paths=[(0,)];cnt=[]
    for _ in range(4):
        new=set()
        for Q in paths:
            for x in A-set(Q):
                v={x^w for w in Q}
                if not v<=A or any(tuple(sorted([u,w,u^w]))in F for u in Q if u for w in v):continue
                new.add(tuple(sorted(set(Q)|v)))
        paths=sorted(new);cnt.append(len(paths))
    assert single==7 and cnt==[130,958,71,0]
    print('Transitions checked',N,'wrong choices',len(diff),'admissible kernels',cnt,'literal minimum',single)
    print('Addresses',sorted(table.items()),'spectator codes',sorted(avoid))
    return dict(keys=stat,addresses=sorted(table.items()),spectators=sorted(avoid),program=CODES,kernels=cnt)

def main():
    data=verify();data['native']={}
    for n,b in BANKS.items():
        for test in ('Drive','Blank'):
            name=n+test;correct=test=='Drive'
            v=Program(b);state,refs=v.unlock(v.orig,gold[:4] if correct else ((0,0),)*4)
            expect=keys(b) if correct else (0,)*5
            g=run(b,seq[:4]) if correct else b
            order=list(range(8));taps=[]
            for t in range(4,65):
                shuffle=[(i*(2*(t%4)+1)+3*t+1)%8 for i in range(8)]
                order=[order[i] for i in shuffle]
                state=v.issue(tuple(state[i]for i in shuffle),refs,CODES[t])
                if correct:g=step(g,*(gold[t]if t<64 else MENU['Y']))
                want=tuple(g[i]for i in order)
                assert tuple(v.v[x]for x in state)==want
                if t in (24,63,64):taps.append(state);expect+=want
            assert g==(run(b,'Y')if correct else b)
            v.readout((*refs,*sum(taps,())),expect)
            price=v.execute(name,(*refs,*state))
            data['native'][name]=price
            print(name,price['peak'],price['dataValues'],price['gradeAlphabet'],price['source'],flush=True)
    save('evidence/drive.json',data)
if __name__=='__main__':main()
