"""Generate grade programs, then verify every intermediate and reversed judgment via Report 48's native adapter."""
from proof import *
from contextlib import chdir
with chdir("../attachment"):
    from native import Native
class Circuit(Detector,Native):
    note=Native.note
    def plant(self,word):
        self.note('plant')
        v=self.orig
        for i,j in word:v=v[:j]+(self.turn(v[i],v[j]),)+v[j+1:]
        return v

def main():
    runs={}
    for n,b in BANKS.items():
        plans=json.loads(Path('evidence/audit.json').read_text())[n]['plan']
        for name,route in [('Birth',PATH),('ReverseEdge',((0,1),(2,1))),('Idle',()),('Detour',DET),('NoRepeat',((0,1),(1,0),(1,3)))]:
            c=Circuit(b);w=c.plant(route);v=action(b,route)
            p=[(3*i+5)%8 for i in range(8)]
            ordered=tuple(v[i]for i in p)
            raw=tuple(w[i]for i in p)
            d,(x,y,z),after=c.decode(raw)
            assert (c.v[d]!=0)==(name in ('Birth','Detour','NoRepeat'))
            expected=Detector().decode(ordered)
            if name in ('Birth','Detour'):assert expected[2]==tuple(b[i]for i in p)
            if name=='NoRepeat':assert expected[2]!=tuple(b[i]for i in p)
            values=(d,x,y,z,*after)
            c.readout(values,(expected[0],*expected[1],*expected[2]))
            tag0=n+name
            runs[tag0]=c.execute(tag0,values)
        # No old grade enters the next physical contact. Every branch is a fresh
        # evaluation of its own word from the same model basis.
        for t0,w in enumerate(plans):
            c=Circuit(b)
            a=c.plant(w);v=action(b,w)
            c.note('one')
            y=c.turn(a[0],a[1])
            c.note('receive')
            z=c.turn(y,a[2])
            c.note('restore')
            yy=c.turn(a[0],y)
            c.note('undo')
            q=c.turn(a[0],yy);r=c.turn(q,z);s=c.turn(a[0],q)
            first=step(v,0,1);end=step(first,1,2)
            values=(y,z,yy,r,s)
            c.readout(values,(first[1],end[2],v[1],v[2],v[1]))
            name=n+'Triple'+str(t0)
            runs[name]=c.execute(name,values)
        for name,w in [('Isolated',PATH),('Miss',((1,2),)),('Echo',(*PATH,(0,1))),('Wrong',((0,1),(1,3)))]:
            c=Circuit(b);final=c.plant(w)
            c.readout(final,action(b,w));runs[n+name]=c.execute(n+name,final)
    for label in ['EBirth','UBirth','EIsolated','EEcho']:
        v=runs[label]
        print(label,v['dataValues'],v['peak'],v['gradeAlphabet'],dict(v['operations']))
    print(len(runs),'native models,',sum(v['negative']for v in runs.values()),'individual verdict reversals, all values checked')
    save('evidence/native.json',runs)
if __name__=='__main__':main()
