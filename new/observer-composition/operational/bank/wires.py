"""Reversible circuit checks with every workspace and command wire explicit."""
from pathlib import Path
from audit import hit,turn
import json

def apply(sequence,x):
    for target,controls in sequence:
        assert target not in controls and len(set(controls))==len(controls)
        if all(x>>i&1 for i in controls):
            x^=1<<target
    return x

def named(cmd,w):
    # Move lexicographic basis states into identity by row additions.
    # The resulting reduction in reverse order realizes the named update.
    after=cmd['after']
    rows=[sum(((after[1<<j]>>i)&1)<<j for j in range(w)) for i in range(w)]
    undo=[]
    def add(i,j):
        rows[i]^=rows[j]
        undo.append([i,[j]])
    for i in range(w):
        if not rows[i]>>i&1:
            add(i,next(j for j in range(i+1,w) if rows[j]>>i&1))
        for j in range(w):
            if j!=i and rows[j]>>i&1: add(j,i)
    assert rows==[1<<i for i in range(w)]
    forward=undo[::-1]
    for x,y in enumerate(after):
        assert apply(forward,x)==y and apply(undo,y)==x
    return forward

def main():
    cases=json.loads(Path('data.json').read_text())['cases']
    examples=[]
    for i,row in enumerate(cases):
        for law in ('guarded','total'):
            m=row[law]
            for cmd in m['commands']:
                circuit=named(cmd,m['width'])
                examples.append(dict(case=i,law=law,actor=cmd['actor'],wire_count=m['width'],
                                     cnot=circuit))
    # Wires 0..3 target bits, 4..7 command bits, 8 guard. No other workspace.
    test=[[8,[i^1,4+i]] for i in range(4)]
    move=[[i,[8,4+i]] for i in range(4)]
    retain=test+move
    clear=retain+test
    for x in range(512):
        for gates in (retain,clear):
            y=apply(gates,x)
            assert apply(gates[::-1],y)==x
            if x<256:
                a,t=divmod(x,16)
                assert y%16==turn(a,t) and y>>4&15==a
                assert y>>8==(hit(a,t) if gates is retain else 0)
    print(len(examples),'named updates. Retain and clean circuits invert on all 512 assignments.')
    Path('wires.json').write_text(json.dumps(dict(named=examples,retain=retain,clean=clear),
                                              separators=(',',':'))+'\n')

if __name__=='__main__': main()
