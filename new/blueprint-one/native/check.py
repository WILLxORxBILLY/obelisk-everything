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


def armed():
    edges=[(0,0,0),(1,0,4),(0,1,0),(1,1,1),(1,2,1),(0,2,2),(0,3,2),(1,4,2),(0,4,5),(0,5,3)]
    for w,v in product(range(2),repeat=2):
        caps=[1]*4+[1+w,1+v]
        assert (sum(caps)-1).bit_length()==3
        for a,s,t in edges:
            arrivals=sorted((u,c) for b,u,z in edges if b==a and z==t for c in range(caps[u]))
            assert len(arrivals)<=2
            for c in range(caps[s]):
                h,m,l=s//4,s//2%2,s%2
                yield (1,w,v,h,m,l,c,a,1-h,1-m,1-l,1-a,(s==0),(s==1),(s==2),(s==3),(s==4),(s==5),
                       s==0 and a,s==4 and not a,t//4,(t//2)%2,t%2,s<4 and s==t+1,arrivals.index((s,c)),w^v)


def penalties():
    for a,b,h,l in product(range(2),repeat=4):
        t=a+b
        z=t-2*h-l
        p=(-z)%4
        q=z%4
        yield (1,a,b,h,l,t%2,t//2,(1-t%2)*l,q%2,q//2,p//2,p%2,q!=0,q==0,p//2*(q//2),(q%2)*(p%2))


arms_logic="""
# W and V describe the two free widths in this allocation, never a command.
# Source label H M L, local copy C, actual input A. All listed rows legal.
read nh = other(unit,H)
read nm = other(unit,M)
read nl = other(unit,L)
read na = other(unit,A)
read X0 = change(nh,change(nm,nl))
read X1 = change(nh,change(nm,L))
read X2 = change(nh,change(M,nl))
read X3 = change(nh,change(M,L))
read Y0 = change(H,nl)
read Y1 = change(H,L)
read enter = change(X0,A)
read along = change(Y0,na)
read TH = other(enter,along)
read TM = other(other(change(X2,na),X3),other(change(Y0,A),Y1))
read TL = other(change(other(X1,X2),A),other(along,Y1))
# Every destination copy is zero. D is the only external digit.
read dropBit = other(change(na,other(X1,X3)),change(X2,A))
read D = other(dropBit,C)
read diff = other(W,V)
prove covers([H,M,L,A],[TH,TM,TL])
prove covers([A,TH,TM,TL,D],[H,M,L,C])
refute covers([A,TH,TM,TL],[H,M,L,C])
refute covers([H,M,L,A],D)
refute covers([H,M,L,A,C],W)
refute covers([H,M,L,A,C],V)
prove force(diff,1,other(W,V),1)
"""
pen_logic="""
# Two inputs of one bit, parent H L. Q and P are opposite roundups mod 4.
read sumLow = other(A,B)
read sumHigh = change(A,B)
read borrow = change(other(unit,sumLow),L)
read Q0 = other(sumLow,L)
read Q1 = other(other(sumHigh,H),borrow)
read P1 = other(Q1,Q0)
read P0 = change(unit,Q0)
read jump = other(other(Q1,Q0),change(Q1,Q0))
read matchBit = other(unit,jump)
read cHigh = change(P1,Q1)
read cLow = change(P0,Q0)
prove force(unit,1,other(P0,Q0),0)
prove force(unit,1,other(other(P1,Q1),cLow),0)
prove force(unit,1,other(other(cHigh,cLow),jump),0)
prove covers([Q1,Q0],[P1,P0,jump])
refute covers(Q0,jump)
refute covers(Q1,jump)
prove force(matchBit,1,other(sumHigh,H),0)
prove force(matchBit,1,other(sumLow,L),0)
"""

if __name__=='__main__':
    for name, rows, inp, extra, logic, n in [
        ('Arms',armed,'unit W V H M L C A','nh nm nl na X0 X1 X2 X3 Y0 Y1 enter along TH TM TL dropBit D diff',arms_logic,7),
        ('Penalty',penalties,'unit A B H L','sumLow sumHigh borrow Q0 Q1 P1 P0 jump matchBit cHigh cLow',pen_logic,8)]:
        vals=rec.columns(inp+' '+extra,rows())
        src=cases(name,vals,inp,logic)
        path=HERE/(name+'.obl')
        if sys.argv[1]=='--generate':
            path.write_text(src)
        else:
            assert path.read_text()==src
            rec.run(sys.argv[1],name,len(vals['unit']),n,vals)
