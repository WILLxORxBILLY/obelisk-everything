"""Independent receiver checks, using the report 04 receipt parser only."""
from pathlib import Path
import importlib.util
import sys
from itertools import product

HERE = Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("receipt", HERE.parents[1]/"blueprint-binary/native/check.py")
rec=importlib.util.module_from_spec(spec)
spec.loader.exec_module(rec)
rec.HERE=HERE

def cases(name, cols, keys, logic):
    n=len(cols['unit'])
    src='model '+name+' { case ['+','.join('v'+str(i) for i in range(n))+'] }\n'
    for f in keys.split():
        src+='read '+f+' = ['+','.join(map(str,cols[f]))+']\n'
    return src+logic



def pair():
    for l,r in product(range(2),repeat=2):
        p=l^r
        yield (1,l,r,p,1-l,1-r,p,l,p^l,int(l==r))
logic1="""
# Current common comparison and simultaneous complement.
read P = other(L,R)
read NL = other(unit,L)
read NR = other(unit,R)
read Q = other(NL,NR)
# Erasing R and comparing again would read L.
read E = other(L,other(R,R))
read restore = other(P,L)
read eq = other(unit,P)
prove covers(P,Q)
prove covers(Q,P)
refute covers(P,E)
refute force(P,0,E,0)
prove force(eq,1,P,0)
refute covers(P,[L,R])
prove covers([P,L],[L,R])
prove force(unit,1,other(restore,R),0)
"""

def erase():
    for a,b,c in product(range(2),repeat=3):
        yield (1,a,b,c,a,b,c,0,a^b,c^b,a)
logic2="""
# Actual three-bit source A B C drops to a single terminal.
# Copy H K, external digit D. The query word is separately retained.
read H = change(unit,A)
read K = change(unit,B)
read D = change(unit,C)
read terminal = other(A,A)
# A second edge would instead publish A xor B and C xor B.
read P = other(A,B)
read Q = other(C,B)
read lost = change(unit,A)
prove covers([terminal,H,K,D],[A,B,C])
refute covers([terminal,H,K],[A,B,C])
refute covers([terminal,H,D],[A,B,C])
refute covers([terminal,K,D],[A,B,C])
refute covers(terminal,[A,B,C])
prove covers([P,Q,lost],[A,B,C])
refute covers([P,Q],[A,B,C])
prove force(unit,1,other(other(Q,other(P,lost)),C),0)
"""
if __name__=='__main__':
    for name, rows, inp, extra, logic in [
        ('Boundary',pair,'unit L R','P NL NR Q E restore eq',logic1),
        ('Erase',erase,'unit A B C','H K D terminal P Q lost',logic2)]:
        vals=rec.columns(inp+' '+extra,rows())
        src=cases(name,vals,inp,logic)
        path=HERE/(name+'.obl')
        if sys.argv[1]=='--generate':
            path.write_text(src)
        else:
            assert path.read_text()==src
            rec.run(sys.argv[1],name,len(vals['unit']),8,vals)
