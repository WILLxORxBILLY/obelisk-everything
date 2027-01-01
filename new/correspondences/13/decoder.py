"""Native five-query recovery. Generate faults in the input, never in decoder wiring."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from native import *
from repair import edges,build as plan
def generate(tag,w,flip,err):
 lines=header('Recover',tags[tag])
 def let(rhs):
    k='v'+str(len(lines));lines.append(k+' = '+rhs);return k
 def pr(a,b):return let('enact('+a+','+b+')')
 def inv0(a):return pr(a,'"inv"')
 def bit(a):return pr(a,'"sign"')
 def diff(a,b):return bit(pr(inv0(a),b))
 def add(a,b):return let('other('+a+','+b+')')
 def times(a,b):return let('change('+a+','+b+')')
 def out(k,X):lines.append('read '+k+' = '+vec(X))
 minus=let('word("-IIIIIIII")');unit=let('word("IIIIIIII")')
 one=let('compare(p0,p1)')
 M=[let(lit(x)) for x in tags[tag]]
 R=M[:]
 M.append(pr(M[0],M[1]))
 for i,j in [(6,8)]+ops[tag]:M[j]=pr(M[j],M[i])
 S=[grades(enter(tag,0)).index(x) for x in H]
 for i,j in edges[tag]:M.append(pr(M[i],M[j]))
 # Isolated partner/child alias check for the three-child construction
 n=N(tag);a=M[n];x=M[7];child=pr(x,a)
 out('alias',[diff(child,pr(x,pr(a,minus))),diff(pr(child,minus),pr(x,a))])
 for k in w:M[7]=pr(M[7],M[S[k]])
 if flip:M[7]=pr(M[7],minus)
 if err is not None:M[err]=pr(M[err],minus)
 raw,lookup,cols,idx,T=plan(tag)
 bits=[]
 for r,c in raw:
    b=bit(reduce(pr,[M[i] for i in r]))
    bits.append(add(b,one) if c else b)
 out('panel',bits)
 # equality indicators for the four measured locator bits
 rev=[add(v,one) for v in bits[:4]]
 d=[reduce(times,[bits[j] if index>>j&1 else rev[j] for j in range(4)]) for index in idx]
 d[7]=reduce(add,[bits[4]]+[d[i] for i,c in enumerate(cols) if i!=7 and c&T[4]])
 out('diagnosis',d)
 for i,a in enumerate(d):M[i]=pr(M[i],'read(['+unit+','+minus+'],'+a+')')
 out('children',[diff(M[9+k],pr(M[i],M[j])) for k,(i,j) in enumerate(edges[tag])])
 for i,j in reversed([(6,8)]+ops[tag]):M[j]=pr(M[j],inv0(M[i]))
 out('junction',[diff(M[8],pr(M[0],M[1]))])
 rr=[diff(M[i],R[i]) for i in range(8)]
 out('roots',rr);out('check',[rr[0],rr[7]])
 lines+=['read both = [0,1]','refute covers(alias,both)','refute covers(check,both)']
 return '\n'.join(lines)+'\n'
if __name__=='__main__':
 dig=hashlib.sha256();n=0
 for tag in tags:
    for i,(err,t) in plan(tag)[1].items():
        w,s=words()[i]
        src=generate(tag,w,s^t,err);dig.update(src.encode())
        if err==N(tag) and t:
            p=Path(tag+'Recovery.obl')
            if '--write' in sys.argv:p.write_text(src)
            assert p.read_text()==src
        if len(sys.argv)>1:
            v,k,c=run(src)
            assert k==2 and v['panel']==[i>>j&1 for j in range(5)]
            assert v['diagnosis']==[t if j==7 else int(j==err) for j in range(16)]
            assert v['alias']==[1,1] and not any(v['junction']+v['children']+v['roots'])
            assert run(src,True)[1]==2;n+=1
 print('PASS decoder',dig.hexdigest(),n,'inversion pairs')
