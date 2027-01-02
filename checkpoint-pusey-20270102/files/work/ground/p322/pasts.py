import sys, io, contextlib; sys.dont_write_bytecode=True
with contextlib.redirect_stdout(io.StringIO()): exec(open('counts.py').read())
import time; t0=time.time()
for name,F in (('max + min/4 + 1',lambda i,j:max(i,j)+min(i,j)//4+1),('max + min/2 + 1',lambda i,j:max(i,j)+min(i,j)//2+1),('max + 3 min/4 + 1',lambda i,j:max(i,j)+3*min(i,j)//4+1),('size',lambda i,j:i+j)):
    L,prs=classes(F,320); o=[]
    for n in (20,40,60,80,100,120,160,200,240,280,320):
        t,b,pl=past(L,prs,n); o.append((n,round(float(t.min()/t.sum()*K),3),round(float(t.max()/t.sum()*K),3)))
    print(name,'PAST of things of one count: (count, lowest, highest share times 15)',o,round(time.time()-t0,1))
