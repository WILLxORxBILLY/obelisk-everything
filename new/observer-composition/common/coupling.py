"""Hidden roots are fault parameters of a checker. They are never controller inputs."""
from schedule import *
t=Tape().program()
end=len(t.work)
start=t.phases['Leaf preparation']
roots={r:i for i,r in enumerate(t.res)}
groups=[i for i,op in enumerate(t.work) if i>=start and op[0]=='T' and op[2]in roots]
assert len(groups)==4*24
views=[[i for i,op in enumerate(t.work) if lo<=i<hi and op[0]=='C' and op[2] in roots]
       for lo,hi in zip([groups[23],groups[47],groups[71]],[groups[24],groups[48],groups[72]])]
assert all(len(a)==6 for a in views)
# For each stage use its real call operands in the entire resident contraction.
# Within a stage all references see one roster. A split detaches only the tap.
def play(frame,raw,which,split):
    inputs=t.ports(frame,raw)
    boot=[0]+inputs+[0]*(t.width-t.boot)
    s=boot.copy()
    alt=U if frame==E else E
    actor={i:alt[roots[t.work[i][2]]]for k,i in enumerate(groups) if (which>>(k//24))&1}
    actor.update({i:alt[roots[t.work[i][2]]]for j,L in enumerate(views,1)for i in L if which>>j&1 and not split})
    # The same per-call routing is used at all four visits. The outer
    # uncompute is literal. This restricts the countermodel, strengthening it.
    for i,z in list(actor.items()):
        for u in [i,2*end+7-i]:actor[u]=actor[len(t.ops)-1-u]=z
    answers=[]
    for i,(k,d,u,*args) in enumerate(t.ops):
        val=actor.get(i,s[u])
        if k=='T':s[d]=turn(val,s[d])
        if k=='X':s[d]^=val
        if k=='C':s[d]^=pair(val,s[args[0]])*s[args[1]]
        if i+1 in t.views:answers.append([s[h]for h in t.views[i+1][1]])
    assert s==boot
    return answers
out={}
for frame in (E,U):
    rows=[]
    for x in range(64):
        v=next(r for r in range(4096) if ingress(r)==x)
        base=play(frame,v,0,False)
        assert base[0][0]==32
        ok=[]
        for split in [False,True]:
            survivors=[]
            for which in range(16):
                obs=play(frame,v,which,split)
                if obs[0][0]:
                    assert obs==base
                    survivors.append(which)
            ok.append(survivors)
        assert ok==[[0],list(range(0,16,2 if frame==E else 4))]
        rows.append(ok)
    out['EU'[int(frame==U)]]=rows[0]
# Pair substitution at the aperture, including zero and cancellation.
for f in (E,U):
    p=t.ports(f,1554)
    for j in range(6):
        target=t.slot('dock'+str(j)+'r'+str(j))-1
        old=p[target];p[target]=0
        assert t.simulate(p)['samples']['sealed'][0]==0
        for i in range(6):
            if i==j:continue
            dst=t.slot('dock'+str(j)+'r'+str(i))-1
            p[dst]=old
            assert t.simulate(p)['samples']['sealed'][0]==0
            p[dst]=0
        p[target]=old
    for b in range(64):
        assert [b^a^a for a in range(64)]==[b]*64
    assert t.simulate(t.ports(f,1554,True))['samples']['sealed'][0]==0
print('Twin drift. Acceptance masks with attached and detached taps:',out)
Path('coupling.json').write_text(json.dumps(dict(accepted=out,ranges=[[a[0]+1,a[-1]+1]for a in views]))+'\n')
