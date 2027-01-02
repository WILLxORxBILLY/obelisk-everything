import sys,time,io,contextlib
sys.argv=['check.py','--no-pages']; sys.path.insert(0,'tools')
import check as c
T=[]; old=c.part
def part(f,*a):
    t=time.time()
    with contextlib.redirect_stdout(io.StringIO()): r=old(f,*a)
    T.append((time.time()-t,f.__name__)); return r
c.part=part; m=c.manifest_check
def mm():
    t=time.time()
    with contextlib.redirect_stdout(io.StringIO()): m()
    T.append((time.time()-t,'manifest'))
c.manifest_check=mm
try: 
    with contextlib.redirect_stdout(io.StringIO()): c.main()
except SystemExit: pass
T.sort(reverse=True); print('sum %.0f s'%sum(t for t,_ in T)); print([('%.1f'%t,n) for t,n in T[:16]])
