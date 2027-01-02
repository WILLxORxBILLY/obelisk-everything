"""Original productions, coverage collisions and conditional rank transfer."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
test('Occurrence',Path('../continuity/data/occurrence.obl').read_text())
for k in 'EU':
    cycle=test('Cycle'+k,Path('../reset/data/Cycle'+k+'.obl').read_text())
    eff=test('Effect'+k,Path('../returning/data/Effect'+k+'.obl').read_text())
    assert all(cycle[f'flip{i}']==eff[f'effect{i}'] for i in range(4))
    seam=test('Flip'+k,Path('../stability/data/Flip'+k+'.obl').read_text())
    assert {sum(seam[f's{j}'][i]<<j for j in range(4)) for i in range(256) if seam['diff'][i]}=={10}
R,js=panel('Ranks',Path('../stability/data/Ranks-probe.obl').read_text())
V=range(1,16)
found=[(i,j) for (i,j),s in zip(product(V,repeat=2),js[30:]) if s['satisfied']]
assert len(found)==1
group=R['g'+str(found[0][1])]
sizes=sorted(set(sum(v[g] for g in group) for v in product([0,1],repeat=2)))
miss=[min(abs(k-n) for n in sizes) for k in range(17)]
print('forced sign',found,'decoder sizes',sizes,'miss count',miss)
assert [k for k in V if not miss[k]]==[8]
def col(a,x):return 'read '+a+' = '+line(map(int,x))+'\n'
A=[(p,q) for p in V for q in V if p+q<=16]
initial=[(p,q) for p,q in A if min(p,q)>=6]
src=f'model Surplus {{ case {len(initial)} }}\n'
src+=col('u',(p>6 for p,q in initial))+col('v',(q>6 for p,q in initial))
src+=col('room',(p+q>12 for p,q in initial))
src+='''read flat = other(u,v)
read fix = other(flat,change(u,v))
prove covers(u,room)
prove covers(v,room)
prove covers(flat,room)
prove force(flat,0,room,"free")
prove covers(fix,room)
prove derive([u,v],room)
'''
sel,tests=panel('Surplus',src)
assert [s['satisfied'] for s in tests]==[False]*3+[True]*3
print('collisions',[s['evidence']['collision'] for s in tests[:3]])
small=[t for t,x in zip(initial,sel['fix']) if not x]
live=[t for t,x in zip(initial,sel['fix']) if x]
assert small==[(6,6)]
# The integer inequalities are proved in COEFFICIENT.md.
src=f'model Capacity {{ case {len(A)} }}\n'
src+=col('freeL',(not miss[p] for p,q in A))+col('freeR',(not miss[q] for p,q in A))
src+=col('full',(p+q==16 for p,q in A))
src+='read both = change(freeL,freeR)\nprove covers(full,both)\nprove force(full,1,both,"free")\n'
for s in range(13,17):
    for b in range(3):
        src+=col(f'b{s}n{b}',(2*(p+q)-2+b>=2*s for p,q in A))
    src+=f'''read c{s}a = other(b{s}n0,change(freeL,other(b{s}n0,b{s}n1)))
read c{s}b = other(b{s}n1,change(freeL,other(b{s}n1,b{s}n2)))
read ok{s} = other(c{s}a,change(freeR,other(c{s}a,c{s}b)))
prove force(ok{s},1,both,1)
'''
cap,js=panel('Capacity',src)
assert not js[0]['satisfied'] and [s['satisfied'] for s in js[2:]]==[False]*3+[True]
bank={s:[w for w,x in zip(A,cap[f'ok{s}']) if x] for s in range(13,17)}
right={w for w,x in zip(A,cap['both']) if x}
paths={x:[x] for x in live}
levels=[]
for i in range(6):
    source=sorted(paths)
    src=f'model Future{i} {{ case {len(source)} }}\n'
    src+=col('one',[1]*len(source))+col('center',(t in right for t in source))
    src+='prove force(one,1,center,1)\n'
    hits,js=panel(f'Future{i}',src)
    status=js[0]['satisfied']
    witness=next((paths[t] for t,c in zip(source,hits['center']) if not c),None)
    levels.append(dict(step=i,minimum=min(map(sum,source)),pairs=len(source),forced=status,witness=witness))
    if status:break
    new={}
    for t in source:
        for u in bank[sum(t)]:new.setdefault(u,paths[t]+[u])
    paths=new
print('levels',levels)
assert status and len(levels)==5
G=[(a,b,c,d) for a,b,c,d in product(range(5,7),repeat=4) if a+c<=11 and b+d<=11]
src=f'model Stall {{ case {len(G)} }}\n'
for name,r in [('keepA',[a+b>=11 for a,b,c,d in G]),('keepB',[c+d>=11 for a,b,c,d in G]),('large',[a==6 for a,b,c,d in G]),('opp',[c==6 for a,b,c,d in G])]:src+=col(name,r)
src+='''read both = change(keepA,keepB)
read flip = other(large,opp)
prove force(keepA,1,flip,1)
prove force(keepB,1,flip,1)
prove force(both,1,flip,1)
prove force(both,1,large,"free")
'''
st,js=panel('Stall',src)
assert [s['satisfied'] for s in js]==[False,False,True,True]
terms=[g for g,b in zip(G,st['both']) if b]
assert terms==[(5,6,6,5),(6,5,5,6)]
print('surviving incidences',terms)
save('rank',dict(miss=miss,selector=sel['fix'],cases=initial,levels=levels,terms=terms,admitted=bank))
save('native',receipts)
