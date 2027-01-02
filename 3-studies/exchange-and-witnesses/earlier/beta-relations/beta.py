"""Compiled continuation record. Public inputs use one-based line numbers."""
from pathlib import Path
import json,argparse
D=json.loads(Path(__file__).with_name('boundary.json').read_text())
MASKS=D['masks']
CLASSES=D['classes']
INDEX={v:i for i,v in enumerate(CLASSES)}
ALL=(1<<20)-1
def number(ids):
    v=0
    for i in ids:
        if i<1 or i>26:raise ValueError(i)
        v|=1<<(i-1)
    return v
def code(bits):return INDEX[bits>>8]*256+(bits&255)
def decode(c):
    if not 0<=c<25856:raise ValueError(c)
    return (CLASSES[c>>8]<<8)|(c&255)
def record(lines):
    bits=ALL
    for i in lines:
        if i<1 or i>26:raise ValueError(i)
        bits&=MASKS[i-1]
    return code(bits)
def merge(x,y):return code(decode(x)&decode(y))
def beta(c):return 8 if c else 16
def product_cost(states):
    assert states
    return 1<<(3*len(states)+int(0 in states))
def describe(lines):
    s=number(lines);c=record(lines);b=decode(c)
    out={'state':c,'beta':beta(c),'qubits':3+int(c==0)}
    out['next_costly']=[i+1 for i,m in enumerate(MASKS) if b and not (m&b)]
    if b:
        a=D['facets'][(b&-b).bit_length()-1]
        out['can_extend_to']=[i+1 for i in range(26) if a>>i&1]
    else:
        a=min((m for m in D['minima'] if m&s==m),key=lambda m:bin(m).count('1'))
        out['contains_obstruction']=[i+1 for i in range(26) if a>>i&1]
    return out
def separate(c,d):
    if c==d:return None
    t=decode(c)^decode(d)
    facet=D['facets'][(t&-t).bit_length()-1]
    return [i+1 for i in range(26) if facet>>i&1]
if __name__=='__main__':
    p=argparse.ArgumentParser(description='Exact beta for any subset of the numbered family. With --compare return a distinguishing continuation.')
    p.add_argument('lines',nargs='*',type=int)
    p.add_argument('--compare',nargs='*',type=int)
    args=p.parse_args()
    print(json.dumps(describe(args.lines)))
    if args.compare is not None:
        c=record(args.lines);d=record(args.compare);w=separate(c,d)
        print(json.dumps({'other':describe(args.compare),'continuation':w,'result':None if w is None else [beta(merge(c,record(w))),beta(merge(d,record(w)))]}))
