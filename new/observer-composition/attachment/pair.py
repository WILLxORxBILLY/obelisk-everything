"""Two changes. One retained grade. Two positive comparisons. No assigned participants."""
from drive import *
SEED=(MENU['D'],MENU['A'])
ROUTE='AD'+seq+'Y'
KM=(105,227,61,197,153)
RM=(3,33,105,201)
def vectors(h,g):
    q=[total(h),total(g)]
    for _ in range(3):q.extend([L(g,q[-2]),L(g,q[-1])])
    return q

def terminal(g):
    d=tuple(sorted(map(int.bit_count,gram(g))))
    t=sum(B(i,j)*B(j,k)*B(i,k)for i,j,k in combinations(g,3))
    return d,t
def audit():
    pairs=list(combinations(range(8),2))
    def gr(q):return sum(B(q[i],q[j])<<t for t,(i,j)in enumerate(pairs))
    def wedge(x,y):return sum((((x>>i&y>>j)^(x>>j&y>>i))&1)<<t for t,(i,j)in enumerate(pairs))
    def ask(x,y):return int(x&y).bit_count()%2
    differences=set();counts={};target=None
    exits={terminal(run(b,'DA'))for b in BANKS.values()}
    wrong=set()
    panels=[set()for _ in ROUTE]
    for n,b in BANKS.items():
        group=automorphisms(b)
        # A complete ordered frame equivariant under any change of opening names.
        assert all(any(all(p[i]==i for i in a) and p!=tuple(range(8))for p in group)for a in actions(b))
        assert all(any((p[0],p[1],p[2],p[3])!=(0,1,2,3) and all(p[i]==i for i in a)
            for p in group) for a in actions(b) if set(a)<={0,1,2,3})
        p=next(p for p in group if p[:4]==(1,0,3,2))
        assert run(b,'DA')==run(b,'AD')
        assert p in automorphisms(run(b,'DA'))
        good={((p[1],p[3]),(p[0],p[2])):tuple(b[i]for i in p)for p in group}
        assert len(good)==len(group)
        wanted=gr(vectors(run(b,'D'),run(b,'DA')))
        if target is None:target=wanted
        assert target==wanted
        count=Counter()
        for i,h,_ in opportunities(b):
            for j,g,_ in opportunities(h):
                q=vectors(h,g);raw=gr(q)
                t,u=B(q[2],q[7]),B(q[0]^q[4],q[1]^q[7])
                count[2*t+u]+=1
                assert (terminal(g)in exits)==bool(t and u)
                if not(t and u):wrong.add(terminal(g))
                assert bool(t and u)==((i,j)in good)
                s,k=Two().prepare(total(h),g)
                if t and u:
                    z=good[i,j]
                    assert raw==wanted and s==(z[0],z[1],z[2]^z[0],z[3]^z[1]) and k==keys(z)
                    assert len({choose(m,q)for m in range(256)})==256
                    assert tuple(choose(m,q)for m in RM)==z[:4]
                else:
                    assert s==(0,)*4 and k==(0,)*5
                    differences.add(raw^wanted)
        counts[n]=[count[i]for i in range(4)]
        print(n,'00,01,10,11',counts[n],'role exchange',p)
        refs=keys(b);m=Two()
        for g in live(b):
            assert m.read(g[:4],refs)==tuple(refs[0]if v else 0 for v in [phase(n,g)!=0,phase(n,g)<0])
            for let,(a,c) in MENU.items():
                out=m.direct(g,g[:4],refs,let,refs[0])
                assert out==step(g,a,c)
                assert m.link(g[:4],let,total(g),total(out))==out[:4]
        g=run(b,'DA')
        for t,let in enumerate(ROUTE):
            a=MENU[let];s=step(g,*a);x,y=stamp(s)
            assert s!=g
            for p,_,(u,v)in opportunities(g):
                if p!=a:panels[t].add(tag(u^x,refs)|(tag(v^y,refs)<<5))
            g=s
    assert all(set(z[i]for z in exits)&set(z[i]for z in wrong)for i in range(2))
    print('Terminal degree lists and triangles',sorted(exits),'wrong classes',len(wrong))
    assert len(differences)==13 and 0 not in differences
    assert all(any(not ask(d,wedge(x,y))for d in differences)for x,y in combinations(range(1,256),2))
    assert all(any(not (d>>i&1 or d>>j&1)for d in differences)for i,j in combinations(range(28),2))
    assert all(d&sum(1<<pairs.index(e)for e in [(0,1),(2,7),(4,7)])for d in differences)
    print('13 wrong Gram differences. All 32385 distinct nonzero mask pairs insufficient singly. Three literal taps optimal.')
    taps=[min((m for m in range(1024)if all(x&m for x in a)),key=int.bit_count)for a in panels]
    plans={}
    for n,b in BANKS.items():
        g=run(b,'DA');checks=[];refs=keys(b)
        for t,let in enumerate(ROUTE):
            g=run(g,let);x,y=stamp(g)
            checks.append([list((j%5,j//5,B(refs[j%5],(x,y)[j//5])))for j in range(10)if taps[t]>>j&1])
        plans[n]=checks
    assert plans['E']==plans['U']
    print('Panel distribution',sorted(Counter(map(len,checks)).items()),'total',sum(map(len,checks)))
    for b in BANKS.values():
        for i in range(67):
            k,flag,cross,obs=Two().whole(b,SEED,checks,i)
            assert not flag and cross==(0,0)
    print('All 134 single post-seed omissions rejected. Both output grades dark.')
    return dict(histograms=counts,checks=checks,differences=sorted(differences),route=ROUTE)

class Two(Engine):
    def lin(self,m,q):return self.total(x for i,x in enumerate(q)if (m>>i)&1)
    def prepare(self,first,g):
        self.note('moments')
        q=[first,self.total(g)]
        for _ in range(3):
            for j in range(2):q.append(self.total(self.delta(v,q[-2])for v in g))
        self.note('authorize')
        x=self.add(q[0],q[4]);y=self.add(q[1],q[7])
        d=self.delta(q[2],q[7]);f=self.delta(x,y)
        def active(i):
            return self.relay(f,y,self.relay(d,q[7],self.lin(i,q)))
        k=tuple(active(i)for i in KM)
        a,r,u,v=active(3),active(33),k[0],active(201)
        return (a,r,self.add(u,a),self.add(v,r)),k
    def direct(self,g,s,k,letter,flag):
        self.note('issue')
        i,j=MENU[letter]
        a=self.carry(flag,k[1],s[i])
        def apply(v):
            y=self.add(s[j],v)
            return self.turn(self.onlyzero(y,a,k),v)
        return tuple(apply(v)for v in g)
    def link(self,s,letter,prior,end):
        self.note('link')
        j=MENU[letter][1]
        return s[:j]+(self.add(s[j],self.add(prior,end)),)+s[j+1:]
    def read(self,s,k):
        self.note('cross')
        x,y=s[2:]
        h=self.carry(y,self.lin(12,k),k[0])
        return h,self.carry(self.add(x,y),self.lin(11,k),h)
    def whole(self,g,first,plan,inject=None):
        v=g;order=list(range(8));observations=[]
        self.note('plant')
        for i,(a,b)in enumerate(first):
            v=v[:b]+(self.turn(v[a],v[b]),)+v[b+1:]
            if i==0:
                self.note('between')
                pre=self.total(v)
                self.note('plant')
        # No retained wire of the first cut is accessed except pre.
        v=tuple(v[(3*i+1)%8]for i in range(8));order=[(3*i+1)%8 for i in range(8)]
        s,k=self.prepare(pre,v)
        flag=k[0];self.note('link');old=self.total(v)
        for t,letter in enumerate(ROUTE):
            p=[(i*(2*(t%4)+1)+3*t+1)%8 for i in range(8)]
            v=tuple(v[i]for i in p);order=[order[i]for i in p]
            if t==66:
                self.note('release')
                flag=self.carry(self.add(*cross),k[1],flag)
            if inject==t:out=v
            else:out=self.direct(v,s,k,letter,flag)
            self.note('inspect')
            sig=self.inspect(out,t)
            for i,j,want in plan[t]:
                hit=self.carry(k[i],sig[j],flag)
                flag=hit if want else self.add(flag,hit)
            self.note('link')
            new=self.total(out)
            s=self.link(s,letter,old,new);old=new;v=out
            if t==26:cross=self.read(s,k)
            if t in (1,26,65,66):observations.append((v,order))
        self.note('return')
        checked=tuple(self.carry(flag,k[1],x)for x in cross)
        return k,flag,checked,observations
class Circuit(Two,Native):pass
def main():
    data=audit()
    for n,b in BANKS.items():
        keys0=keys(b)
        for name,pre,omit in [('Pair',SEED,None),('Reversal',SEED[::-1],None),('Double',(SEED[0],)*2,None),('Broken',SEED,26),('Stale',SEED,8)]:
            # Short controls for unobservable exchange and a rejected repeated offer.
            v=Circuit(b)
            if name in ('Reversal','Double'):
                v.note('plant')
                i,j=pre[0]
                u=list(v.orig);u[j]=v.turn(u[i],u[j])
                v.note('between');first=v.total(u)
                v.note('plant');u[3]=v.turn(u[1],u[3])
                s,k=v.prepare(first,tuple(reversed(u)))
                p=next(p for p in automorphisms(b)if p[:4]==(1,0,3,2))
                shifted=tuple(b[i]for i in p)
                v.readout((*s,*k),(*run(shifted,'DA')[:4],*keys(shifted)) if name=='Reversal' else (0,)*9)
                outputs=(*s,*k)
            else:
                k,flag,cross,obs=v.whole(v.orig,pre,data['checks'],omit)
                yes=omit is None
                want=(*keys0,keys0[0]if yes else 0,keys0[0] if yes else 0,0)
                values=(*k,flag,*cross)
                for (state,p),cut in zip(obs,[2,27,66,67]):
                    expected=run(b,'DA'+ROUTE[:cut if yes else min(cut,omit)])
                    values+=state;want+=tuple(expected[i]for i in p)
                v.readout(values,want)
                outputs=(*k,flag,*cross,*state)
            data[n+name]=v.execute(n+name,outputs)
            e=data[n+name]
            print(n+name,e['peak'],e['gradeAlphabet'],e['dataValues'],e['source'],flush=True)
    save('evidence/pair.json',data)
if __name__=='__main__':main()
