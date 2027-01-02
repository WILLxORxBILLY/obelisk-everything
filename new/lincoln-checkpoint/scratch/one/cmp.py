import re,sys
sys.argv=['x','0']; src=open('one.py').read().split("mm={'x'")[0]; exec(src)
L=['x','y']; M=[1,2]; held='x'; hm=1; q='b0'
for p in range(900):
    at,am=L[p],M[p]; q,acts,take=delta(q,am); th={'x':('x',1),'y':('y',2),'h':(held,hm),'at':(at,am)}
    for a,b in acts:
        (u,um),(v,vm)=th[a],th[b]
        if um!=vm: L.append('['+u+','+v+']'); M.append(um^vm)
    if take: held,hm=at,am
r=open('cmp.out').read().split(); mine=[t for t in L if len(t)<60]
print('Lean list and Python list the same after 900 ticks:',r==mine,'| things',len(L),'| compared',len(r),'| different things',len(set(L)))
