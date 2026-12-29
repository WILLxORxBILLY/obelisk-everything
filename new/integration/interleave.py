"""All directed reports, including the other site. Check exact ordering defect."""
from doublecheck import Path,run,coordinates,sys,fired,lifts
from six import edges,col
from native import replay
from itertools import combinations
u='ACHEFBDGCHEF'
v='EFAHBGCDEFGH'
T=[(1,2),(2,5),(2,7),(4,8),(6,8),(3,8)]

def history(word):
    p=list(range(9))
    lists=[[] for _ in T]
    for a in word:
        j,k=sorted(edges[ord(a)-65])
        for i,t in enumerate(T):
            if (p[j] in t)!=(p[k] in t):
                lists[i].append((a,j if p[j] in t else k,p.index(next(x for x in t if x not in (p[j],p[k])))))
        p[j],p[k]=p[k],p[j]
    return lists

def check():
    U,V=history(u),history(v)
    assert U[:5]==V[:5] and U[5]!=V[5]
    assert U[5]==V[5][2:]+V[5][:2]
    for i,t in enumerate(T):
        for x in lifts[t]:
            for y,z in [(u,U),(v,V)]:
                assert fired(y,x)[0]==''.join(a for a,_,_ in z[i])
        print(t,col(lifts[t][0]),U[i],V[i])
    for w in u,v: print(w,coordinates(w),run(w,1))
    p,b=coordinates(u)
    q,c=coordinates(v)
    assert p==q and b^c==255 and (run(u,1),run(v,1))==(117,69)
    # All matchings of four oriented edges between the two signs,
    # with one history choice per edge.
    from itertools import permutations,product
    from collections import Counter
    R=Counter()
    for mates in permutations([1,2,3,4]):
        for assignment in product([0,1],repeat=4):
            which={}
            for i,(x,y) in enumerate(zip([0,5,6,7],mates)):
                which[x]=which[y]=i
            if all(which[a]==which[b] or assignment[which[a]]!=assignment[which[b]]
                   for a,b in [(0,1),(0,2),(0,3),(4,5),(4,6),(4,7)]):
                R[tuple(sorted((sum(assignment),4-sum(assignment))))]+=1
    print('minimum patterns before relabelling',sorted(R.items()))
    assert R=={(1,3):12,(2,2):36}

def build():
    s=Path('Star.obl').read_text().split('left =')[0].replace('model Star','model Timing')
    for name,w in [('left',u),('right',v)]:
        x='X'
        for a in w:x=f'turn({a},{x})'
        s+=f'{name} = {x}\n'
    return s+'''case ends = [left,right]
read answer = compare(Y,ends)
read Hfirst = [1,0]
refute covers(same,answer)
prove force(same,0,answer,"free")
prove covers(Hfirst,answer)
prove force(Hfirst,0,answer,0)
prove force(Hfirst,1,answer,1)
'''
if __name__=='__main__':
    check()
    path=Path('Timing.obl')
    if '--write' in sys.argv:path.write_text(build())
    assert path.read_text()==build()
    replay(path)
