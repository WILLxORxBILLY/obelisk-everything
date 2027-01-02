import sys; sys.argv=["x"]; sys.path.insert(0,"/home/user/obelisk-everything/algorithm-20261223/checks")
src=open('/home/user/obelisk-everything/algorithm-20261223/checks/forced_replays.py').read()
src=src[:src.index('print("== 3.')]
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): exec(src.replace('sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))',''))
pres=lambda M:all(B6(matvec(M,x),matvec(M,y))==B6(x,y) for x in V for y in V)
print("s12",pres(s12),"s23",pres(s23),"g",pres(g),"P",pres(P))
print("X self-adjoint for all 48:",all(B6(matvec(X,x),y)==B6(x,matvec(X,y)) for X in adm for x in V for y in V))
# which per-plane form makes the crossings symplectic? try the form on (p,s) coordinates is the same. try B = sum over planes with cross-position terms?
