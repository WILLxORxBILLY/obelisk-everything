from seam import *
from seek import start,call,xy
def solve(i,q='u'):
 goal=call(start,program.get(q,q))
 symset={c[j][0]for j in sym}
 def at(v):
    return move(c[i],v)[0]
 # Evaluate the nine-row whole transformation at the actual launch.
 def eval_launch(z):
    x,y,t=cut(c[i]);m,n=c[i][0]>>6,(c[i][0]>>2)&3
    raw=z[3*x+y]
    v,w=raw>>6,(raw>>2)&3
    d=[0,m,n,m^n]
    return (raw&51)|(d[v]<<6)|(d[w]<<2)
 A={start:''};B={goal:''};L=[start];R=[goal]
 for n in range(1,22):
    l,a,b=(L,A,B) if n%2 else (R,B,A)
    nxt=[]
    for v in l:
        for k,t in tbl.items():
            z=v.translate(t)
            if z in b:
                f=a[v]+k+b[z][::-1]
                if not n%2:f=f[::-1]
                assert call(start,f)==goal
                assert all(at(f[:j])not in symset for j in range(1,len(f)))
                print(i,q,n,f,flush=True);return f
            if z not in a and eval_launch(z)not in symset:a[z]=a[v]+k;nxt.append(z)
    l[:]=nxt

def compile_tables():
    tables={}
    for j in sorted(sym):
        q=c[j];live={a for a in ops if move(q,a)!=q}
        assert len(live)==4 and all(c.index(move(q,a))not in sym for a in live)
        h=min(live);r=c.index(move(q,h));rows={h:''}
        for t in sorted(set(ops)-{h}):
            seq=h+t+('' if t in live else h)
            w=solve(r,seq)
            assert all(move(starting,seq)==move(starting,w)for starting in c)
            assert len(w)<=(10 if t in live else 3)
            rows[t]=w
        tables[q]=(live,h,rows)
    return tables

def bypass(w,source,T):
    result='';i=0;u=source
    while i<len(w):
        if move(u,w[i])not in T or (u not in T and i==len(w)-1):
            result+=w[i];u=move(u,w[i]);i+=1
            continue
        incoming=u not in T
        if incoming:
            first=w[i];u=move(u,first);i+=1
        live,h,rows=T[u]
        result+=rows[first][::-1] if incoming else h
        while i<len(w)and w[i]not in live:
            result+=rows[w[i]]
            i+=1
        if i==len(w):
            result+=h
        else:
            u=move(u,w[i]);result+=rows[w[i]];i+=1
    assert call(start,result)==call(start,w)
    assert all(move(source,result[:j])not in T for j in range(1,len(result)))
    assert len(result)<=10*len(w)
    return result

if __name__=='__main__':
    T=compile_tables()
    for name,size in [('h',16),('z',19),('u',19)]:
        w=solve(0,name);assert len(w)==size
        if name=='u':assert w==clean
    for v in c:
        for w in [*program.values(),tape,clean,clean_tape]:
            bypass(w,v,T)
        for a in ops:
            for b in ops:bypass(a+b,v,T)
    print('All 30 bypasses, 54 launches, 2268 rewrites, shortest internal-ambiguity-free H Z U lengths 16 19 19.')
