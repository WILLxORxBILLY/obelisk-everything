"""Check every selected transition on the way to actual use inside the same Rust program."""
from edge import *
from emit import Native,Term
from matched import pairs

def run():
    samples=test()
    sel,mask=smallest(samples)
    term=Term()
    out=term.build(sel,mask,ALLOW)
    print('selected',sel,'body',sorted(Counter(k for k,i,j in term.ops).items()))
    term.check(out,words,permits)
    ledger={}
    def compile(n,label,w,checked=False):
        a=opening(n);c=Native(a);c.note('plant');v=c.orig
        for i,j in w:
            y=term.materialize(c,v,(i,j),out) if checked else c.turn(v[i],v[j])
            if not checked or (i,j)in permits(gram(a)):a=step(a,i,j)
            v=put(v,j,y)
            assert tuple(c.v[t] for t in v)==a
        c.readout(v,a)
        z=ledger[n+label]=c.execute(n+label,v)
        print(n+label,z['dataValues'],z['peak'],z['gradeAlphabet'],z['negative'],flush=True)
    for n,w in words.items():
        compile(n,'Continuous',w,True)
        compile(n,'RawUndo',w+w[::-1])
        compile(n,'RemoveSix',drop(w)+(w[-1],))
        compile(n,'BeforeLast',w[:-2]+(w[-1],))
        x,y,u=pairs[n]
        compile(n,'OddControl',parse(x+' '+u))
        compile(n,'EvenControl',parse(y+' '+u))
    save('edge_native',ledger)
    print(len(ledger),'programs',sum(z['negative']for z in ledger.values()),'reversed verdicts')
if __name__=='__main__':run()
