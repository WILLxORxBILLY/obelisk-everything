"""One reused six-port gate, all operand pairs sourced from Rust replies or earlier taps."""
import json
from instrument import operate
import numpy as np

def run():
    panels=json.load(open('native.json'))['panels']
    words=['011','110','101','001']
    ops=[]
    names=[]
    def gate(a,b,name):
        def command(rows):
            def sign(i):return (-1)**(i if i<2 else rows[i-2]['output'])
            return sign(a),sign(b)
        names.append([name,a,b])
        ops.append(command)
        return len(ops)+1
    def tap(j,d):
        bits=[panels[w][d if i//2==j else 0] for i,w in enumerate(words)]
        return gate(gate(*bits[:2],'left'),gate(*bits[2:],'right'),'joint')
    p=tap(-1,0)
    def block(j):
        a,b,c=(tap(j,i) for i in [1,2,3])
        return [gate(a,b,'L'),gate(a,c,'R'),gate(p,a,'Z')]
    left,right=block(0),block(1)
    merged=[gate(x,y,'merge') for x,y in zip(left,right)]+[p]
    def turn(c):
        l,r,z,u=c
        return [gate(l,z,'DL'),gate(r,z,'DR'),z,gate(u,z,'Dp')]
    new=turn(merged)
    restored=turn(new)
    rows,stats,log=operate(ops)
    vals=[0,1]+[r['output'] for r in rows]
    read=lambda v:[vals[t] for t in v]
    # Independent expected answers computed only after all writes and reads.
    def direct(pair):
        c,h,t=np.array([list(map(int,w)) for w in pair]).T
        return [int(np.sum(x)%2) for x in [h*t,c*t,c*h,1-t]]
    assert stats['steps']==36*2574+161*stats['taps']
    return dict(words=words,left=read(left),right=read(right),merged=read(merged),
        D=read(new),returned=read(restored),stats=stats,
        expected=direct(words),errors=sum((vals[a]^vals[b])!=t['output'] for (_,a,b),t in zip(names,rows)),
        gates=[[*name,r['bits'],r['output']] for name,r in zip(names,rows)],audit=log)
if __name__=='__main__':print(json.dumps(run(),indent=2))
