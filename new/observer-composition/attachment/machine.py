"""A filter whose acceptance is an actual operand. No grade constants, scalar reads or assigned roles in the data expression."""
from internal import Algebra
from stamp import *
from collections import defaultdict
K=(0,1,2,4,7)
plan=json.loads(Path('evidence/panels.json').read_text())
template=signatures(BANKS['E'],gold)
def instructions():
    v=sum(template[:4],())
    return [[(j,l,B(v[j],template[t][l]))for j,l in p]for t,p in enumerate(plan['panels'])]
P= instructions()
def masks(g):
    return tuple(tuple(B(x,v)for v in g)for x in g)

class Engine(Algebra):
    def note(self,stage):pass
    def inspect(self,g,t):
        # The enumeration may be independent on every delivered cut.
        w=tuple(g[(j*(2*(t%4)+1)+3*t+1)%8] for j in range(8))
        def L(u):return self.total(self.delta(x,u)for x in w)
        a=L(self.total(w));b=L(a)
        return a,self.add(b,L(b))
    def feed(self,stack,ok,t,sig):
        if t<4:stack.extend(sig)
        if t==0:ok=sig[0]
        for i,j,want in P[t]:
            term=self.carry(stack[i],sig[j],ok)
            ok=term if want else self.add(ok,term)
        return ok
    def offer(self,g,state,ok):
        # The first grade gated by the last retained one issues the earned actor.
        source=self.total([state[j]for j in (1,2,4)])
        a=self.carry(ok,state[7],source)
        outputs=[]
        for v in g:
            mute=self.carry(state[4],v,a)
            outputs.append(self.turn(self.add(a,mute),v))
        return a,tuple(outputs)
    def simulate(self,g,cmd,shadow=False):
        hist=[];ok=None;alt=g
        for t,(i,j)in enumerate(cmd):
            self.note('plant')
            g=g[:j]+(self.turn(g[i],g[j]),)+g[j+1:]
            view=g
            if shadow:
                self.note('shadow')
                a,b=gold[t];alt=alt[:b]+(self.turn(alt[a],alt[b]),)+alt[b+1:]
                view=alt
            self.note('stamp')
            sig=self.inspect(view,t)
            self.note('verify')
            ok=self.feed(hist,ok,t,sig)
        self.note('offer')
        a,replay=self.offer(g,hist,ok)
        return g,a,replay

def check():
    N=0;cases={}
    for n,b in BANKS.items():
        A=Engine()
        assert sum(len(row)for row in P)==271
        accepted=signatures(b,gold)
        assert all(B(*q)==0 for q in accepted)
        h=sum(accepted[:4],())
        assert choose(22,h)==b[2]and B(h[0],h[7])==1
        assert [k for k,y in enumerate(b)if B(b[2],y)and not B(h[4],y)]==[3]
        end,actor,post=A.simulate(b,gold)
        assert end==b and actor==b[2]and post==run(b,'Y')and phase(n,post)==1
        # This is an early-rejection check, not an assumption that later calls are prevented.
        for p in automorphisms(b):
            cmd=[(p[i],p[j])for i,j in gold]
            end,actor,post=A.simulate(b,cmd)
            assert end==b and actor==b[p[2]]and post==step(b,p[2],p[3])
            N+=1
        actual=b
        for t,(i,j) in enumerate(gold):
            intended=step(actual,i,j)
            assert actual!=intended
            assert A.inspect(intended,t)==accepted[t]
            if t>=4:
                for k,s,pair in opportunities(actual):
                    assert all(B(h[l],pair[r])==q for l,r,q in P[t])==(k==(i,j))
            actual=intended
        for cmd in [((0,0),)*64, gold[:24]+((0,0),)+gold[25:], tuple(tuple(z) for z in json.load(open('evidence/paths.json'))[n]['short']['counter'])]:
            end,a,result=A.simulate(b,cmd)
            assert a==0 and end==result
        # A disconnected copy can drive the same release even with all real requested steps idle.
        end,a,result=A.simulate(b,((0,0),)*64,True)
        assert a==b[2] and result==run(b,'Y')
        cases[n]=dict(start=b,signatures=accepted,keys=h,actor=b[2],terminal=run(b,'Y'))
    print(N,'honest presentations, both full reference panels, idle, single omission, short-window counterexamples, detached shadow verified')
    return cases
if __name__=='__main__':save('evidence/engine.json',check())
