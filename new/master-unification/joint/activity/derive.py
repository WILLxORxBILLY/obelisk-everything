"""Produce collision, registration ambiguity and harmonic stock from the native reader."""
from pathlib import Path
exec(Path('../../reset/native.py').read_text().replace('../descent/native.py','../../descent/native.py').split("pin8=")[0])
def bits(name,w):return 'read '+name+' = '+line(map(int,w))+'\n'
def fold(op,x):return functools.reduce(lambda a,b:op+'('+a+','+b+')',x)
def vote(a,b):return f'other(other({a},{b}),change({a},{b}))'
for k in 'EU':
    hist=Path('../../selection/data/Loop'+k+'.obl').read_text()
    old=test('Old'+k,hist)
    hot=int(hist.split('case steps = [p')[1].split(',')[0])
    s=re.sub(r'^(refute|prove) covers.*$', '', hist.split('case steps')[0],flags=re.M)
    for i in range(8,14):s+=f'z{i} = turn(p1,z{i-1})\n'
    # Admit all r registered subsets on all 0 to 6 extra-pair branches.
    bank=[(j,i) for j in range(7) for i in range(1<<j)]
    s+='case delivered = '+line(f'z{2*j+1}' for j,i in bank)+'\n'
    s+=f'read endbit = compare(p{hot},delivered)\n'
    s+=bits('single',(j==0 for j,i in bank))
    s+=bits('one',[1]*len(bank))
    for a in ['r','b']:s+=bits(a+'0',[0]*len(bank))
    for t in range(6):
        s+=bits('a'+str(t)+'t',(t<j for j,i in bank))
        s+=bits('e'+str(t)+'t',(i>>t&1 for j,i in bank))
        s+=f'read seen{t} = change(a{t}t,e{t}t)\n'
        s+=f'read r{t+1} = '+vote('r'+str(t),'seen'+str(t))+'\n'
        s+=f'read b{t+1} = '+vote('b'+str(t),'a'+str(t)+'t')+'\n'
    s+='prove covers(endbit,single)\nprove covers([endbit,r6],single)\nprove covers([endbit,b6],single)\n'
    v,z=panel('Registration'+k,s)
    assert all(v['endbit']) and [a['satisfied'] for a in z]==[False,False,True]
    assert v['r6']==[int(i!=0) for j,i in bank]
    assert z[1]['evidence']['collision']==[0,1]
    horizon=sum(v['r6'][i] for i,(j,b) in enumerate(bank) if b==(1<<j)-1)
    print(k,'actual branches',len(bank),'missed-return twin',z[1]['evidence']['collision'],'positive counts',horizon)
    assert horizon==6

# Issue all seven residues. Each translate is sought as the unique line
# annihilating three comparison differences. OR uses only otherness and change.
K=horizon+1
R=range(K)
s='model Circle { case 7 }\n'+bits('all',[1]*K)
for i in range(3):
    s+=bits('x'+str(i),(j>>i&1 for j in R))
    s+=f'read n{i} = other(x{i},all)\n'
for j in R:
    s+=f'read d{j} = '+fold('change',[(('x' if j>>i&1 else 'n')+str(i)) for i in range(3)])+'\n'
    s+=f'prove force(d{j},1,all,1)\n'
for i,F in enumerate(combinations(R,3)):
    # Sum the six directed differences by parity. Collision-free iff all hit.
    s+=f'read u{i} = '+fold('other',['d'+str((a-b)%K) for a,b in permutations(F,2)])+'\n'
    s+=f'prove force(d0,0,u{i},1)\n'
val,js=panel('Spectrum',s)
valid=[F for F,j in zip(combinations(R,3),js[K:]) if j['satisfied']]
F=next(c for c in valid if c[0] and set(c)=={2*a%K for a in c})
assert F==(1,2,4)
print('difference-one triples',len(valid),'doubling orbit',F)
s=s.split('read u0 =')[0]
# Form the binary comparisons of adjacency by residue cells.
for g in R:
    s+=f'read a{g} = '+fold('other',['d'+str((f+g)%K) for f in F])+'\n'
menu=[G for n in range(1,4) for G in combinations(R,n)]
for j,G in enumerate(menu):
    s+=f'read w{j} = '+functools.reduce(vote,['a'+str(g) for g in G])+'\n'
    s+=f'prove force(all,1,w{j},1)\n'
v,z=panel('Tag',s)
good=[]
for G,row in zip(menu,z[K:]):
    cells=[{j for j,t in enumerate(v[f'a{g}']) if t} for g in G]
    assert all(x&y for x,y in combinations(cells,2))
    assert row['satisfied']==(set.union(*cells)==set(R))
    if row['satisfied']:good.append(G)
assert len(good)==7 and min(map(len,good))==3
print('tag menus',len(menu),'first accepted',good[0],'valid triples',len(good))
save('spectrum',dict(F=F,good=good))
save('receipts',receipts)
