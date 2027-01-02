"""Run only the compiled change/other circuit. No program tree or support is needed at runtime."""
import json
from pathlib import Path
def dispatch(q,h):
    v=[0,1]+([h>>j&1 for j in q['bits']] or [0])
    for op,a,b in q['nodes']:
        v.append(v[a]^v[b] if op=='other' else v[a]&v[b])
    return sum(v[r]<<j for j,r in enumerate(q['roots']))
def run(program,move,read):
    hits=0;answers=[];count=0;gates=changes=0
    for t,q in enumerate(program):
        a=dispatch(q,hits)
        gates+=len(q['nodes']);changes+=q['ands']
        assert 1<=a<=18
        if a>=11:move(a-11)
        else:
            y=read(a-1)
            answers.append(y)
            if y!=1:
                hits|=1<<t
                count+=1
                if count==4:return bytes(answers),gates,changes
    raise ValueError('incomplete path')
