import sys; sys.dont_write_bytecode=True; sys.argv=['x']
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()): exec(open('counts.py').read())
for name,F in (('depth',lambda i,j:max(i,j)+1),('max + min/4 + 1',lambda i,j:max(i,j)+min(i,j)//4+1),('max + min/2 + 1',lambda i,j:max(i,j)+min(i,j)//2+1),('max + 3 min/4 + 1',lambda i,j:max(i,j)+3*min(i,j)//4+1),('size',lambda i,j:i+j)):
    L,prs=classes(F,300 if name!='depth' else 30); o=[]
    for n in ((8,12,20,30) if name=='depth' else (20,21,40,80,81,160,300)):
        p=np.exp(L[n]-L[n].max()); p/=p.sum(); o.append((n,round(float(p.min()*K),3),round(float(p.max()*K),3)))
    print(name,'share of the meanings among the things of one count, times 15, lowest and highest:',o)
