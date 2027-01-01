"""A separate native interval witness and 212-crossing profile control."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from native import *
def program(tag,w,early,f):
 lines=header("Borrow",tags[tag])
 def let(rhs):
    k='j'+str(len(lines));lines.append(k+' = '+rhs);return k
 def pr(a,b):return let(f'enact({a},{b})')
 def neg(a):return pr(minus,a)
 def inv0(a):return pr(a,'"inv"')
 def bit(a):return pr(a,'"sign"')
 def diff(a,b):return bit(pr(inv0(a),b))
 def cmp(a,b):return let(f'compare({a},{b})')
 def out(k,X):lines.append('read '+k+' = '+vec(X))
 minus=let('word("-IIIIIIII")')
 M=[let(lit(x)) for x in tags[tag]]
 U=['p'+str(i) for i in range(8)]
 U.append(let('produce(p0,p1)'));M.append(pr(M[0],M[1]))
 def step(i,j,silent=False):
    M[j]=pr(M[j],M[i])
    U[j]=let(('other' if silent else 'turn')+'('+U[i]+','+U[j]+')')
 step(6,8,True)
 for i,j in ops[tag]:step(i,j)
 S=[grades(enter(tag,0)).index(x) for x in H]
 initial=M[:]
 j=S[4];l=S[w[-1]]
 for k,i in enumerate(w[:-1]):
    if k==4:out('miss',[cmp(U[7],U[j])])
    step(S[i],7)
 if early:M[7]=neg(M[7])
 step(7,j);step(l,7)
 if f:M[7]=neg(M[7])
 E=neg(reduce(pr,[M[i] for i in S[:4]]))
 t=bit(reduce(pr,[inv0(E),M[j],M[7],M[l]]))
 # Remove the detected last-write error. Restore E before nominal correction.
 unit=let('word("IIIIIIII")')
 M[7]=pr(M[7],'read(['+unit+','+minus+'],'+t+')')
 step(7,j);step(l,j)
 out('residual',[t,diff(initial[j],M[j]),diff(initial[7],M[7])])
 # Profile carrier exercise. Reset path is a compiled witness for this fixture.
 a,b=[U[i] for i in pair(tag)]
 def child(a,b):return let('produce('+a+','+b+')')
 z=child(b,a);e=child(a,z)
 X=vec([a,b,child(z,b),child(e,z),e,z])
 Q=let('braid('+X+','+vec(code(w))+')')
 R=let('braid('+Q+',[2,2,1,1,0,0])')
 marker=cmp(Q,R)
 out('reported',[marker,t])
 out('changes',[t,let('other('+t+','+cmp(a,b)+')')])
 out('profile',[marker,marker])
 lines+=['read both = [0,1]','prove covers(changes,both)','refute covers(profile,both)']
 return '\n'.join(lines)+'\n'
if __name__=='__main__':
 N0=0;dig=hashlib.sha256()
 for tag in tags:
    for w,s in words():
        for early,f in product(range(2),repeat=2):
            src=program(tag,w,early,f)
            dig.update(src.encode())
            if label(w)=='ABCDDABC' and early+f==1:
                p=Path(tag+('Early' if early else 'Last')+'.obl')
                if '--write' in sys.argv:p.write_text(src)
                assert src==p.read_text()
            if len(sys.argv)>1:
                v,k,c=run(src)
                assert k==2 and v['residual']==[f,0,s^early] and v['miss']==[0] and v['reported']==[s,f]
                assert run(src,True)[1]==2;N0+=1
 print('PASS interval and carrier',dig.hexdigest(),N0,'inversion pairs')
