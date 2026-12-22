import json,sys
V=[(None,1),("links",1),("links",2),("places",1),("places",2)]
which=sys.argv[1]
c=[]
if which=="full":
    for n in [4,8,16,32]:
        for m,b in V: c.append(dict(n=n,mode=m,beta=b))
elif which=="line":
    for n in [8,16,32,64,128]:
        for m,b in V: c.append(dict(n=n,mode=m,beta=b,full=False))
elif which=="sens_line":
    for n in [8,16,32,64,128]:
        for m,b in V[1:]:
            c.append(dict(n=n,mode=m,beta=b,full=False,mean="arith") if m=="links" else None)
            c.append(dict(n=n,mode=m,beta=b,full=False,cap=False,dt=0.02))
            c.append(dict(n=n,mode=m,beta=b,full=False,T=0.5))
            c.append(dict(n=n,mode=m,beta=b,full=False,dt=0.05))
    c=[x for x in c if x]
elif which=="sens_full":
    for n in [4,8,16]:
        for m,b in V[1:]:
            if m=="links": c.append(dict(n=n,mode=m,beta=b,mean="arith"))
            c.append(dict(n=n,mode=m,beta=b,cap=False,dt=0.02))
            c.append(dict(n=n,mode=m,beta=b,T=0.5))
            c.append(dict(n=n,mode=m,beta=b,dt=0.05))
print(json.dumps(c))
