def near(st,act):        # two things at neighbouring places change ways, if the link between them is the way of one of the two (the Ellis session's act); then each goes one link
    if act:
        (p,a),(q,b)=sorted(st)[0],sorted(st)[1]; l=(q[0]-p[0],q[1]-p[1]); m=(-l[0],-l[1])
        if l in (a,b) or m in (a,b): st={(p,b),(q,a)}
    return {((p[0]+a[0],p[1]+a[1]),a) for p,a in st}
W=six[:]; hold=back=0; wide=[]; free=[]
for u in W:
    for v in W:
        if u==v: continue
        s=s0={(u,u),((0,0),v)}; f=set(s); w=0
        for t in range(400):
            s=near(s,1); f=near(f,0); (p,a),(q,b)=sorted(s); w=max(w,sq(p[0]-q[0],p[1]-q[1]))
        wide.append(w); (p,a),(q,b)=sorted(f); free.append(sq(p[0]-q[0],p[1]-q[1])**.5)
        hold+=s=={((x+200*(u[0]+v[0]),y+200*(u[1]+v[1])),a) for (x,y),a in s0}
print('4. two things, one a step of its own way ahead of the other, all %d choices of two ways; at each beat neighbours change ways: at most %d link apart at each of 400 beats, and at the end the same pair moved by 200 (u + v) in %d; without the act %.0f to %.0f links apart'%(len(wide),max(wide),hold,min(free),max(free)))
one=0
for u in W:
    for v in W:
        if u!=v: one+=near({(u,u),((0,0),v)},1)==near({(u,u),((0,0),v)},0)
print('4. after one beat, by places and ways only, without names: the act and no act give the same state in %d of 30'%one)
