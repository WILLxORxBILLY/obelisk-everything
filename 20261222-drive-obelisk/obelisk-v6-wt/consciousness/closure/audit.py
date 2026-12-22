"""Independently replay the Lean witness, including signal interventions."""
import contextlib, io, json
from itertools import product
from pathlib import Path
from find import past,p,moves,qs,name
with contextlib.redirect_stdout(io.StringIO()):
    from build import pick,u,v
from study import trial,paths,record
here=Path(__file__).resolve().parent
a=list(product(range(2),repeat=2))
def start(i,j):return 1+16*i,2+16*j
def public(x,y):return str(p[x])+str(p[y])
def advance(x,r):
    letter=pick(x,r)
    assert (letter,x^qs[letter]) in moves[x]
    return x^qs[letter],letter
def replay(i,j,clamp=None,steps=10):
    x,y=start(i,j)
    log=[]
    for n in range(steps):
        assert (past[x],past[y])==(i,j)
        nx,l=advance(x,p[y] if clamp!=0 else 0)
        ny,r=advance(y,p[x] if clamp!=1 else 0)
        log.append([x,y,l,r])
        if clamp is None:assert x==u[i][1][n%10] and y==v[j][1][n%10]
        x,y=nx,ny
    if clamp is None:assert (x,y)==start(i,j)
    return log
def bits(log):return ''.join(public(x,y) for x,y,_,_ in log)
def targets(rows,key):
    return [(s, key(i,j)) for (i,j),s in rows.items()]
def serial():
    # First left at phases 2, 6 and 7. Compile the order into a map
    # on current joint states and then replay with no clock.
    who={}
    for i,j in a:
        x,y=start(i,j)
        for n in range(10):
            first=int(n not in [2,6,7])
            for side in (first,1-first):
                assert (x,y) not in who
                who[x,y]=side
                if side==0:x,_=advance(x,p[y])
                else:y,_=advance(y,p[x])
            assert (x,y)==(u[i][1][(n+1)%10],v[j][1][(n+1)%10])
        assert (x,y)==start(i,j)
    assert len(who)==80
    rows={}
    for i,j in a:
        x,y=start(i,j)
        s=''
        for n in range(20):
            side=who[x,y]
            s+=public(x,y)+str(side)
            if side==0:x,_=advance(x,p[y])
            else:y,_=advance(y,p[x])
            assert (past[x],past[y])==(i,j)
        assert (x,y)==start(i,j)
        rows[i,j]=s
    assert len(set(rows.values()))==1
    print('Serial. 80 distinct joint states, 20 active single turns, one public record even with side exposed.')
    return rows

def audit():
    N=0
    for x in range(64):
        for h,w,k in paths(x,[],''):
            assert ('1111' in record(h,k))==(past[x]==0)
            N+=1
    assert N==73368
    print('Single charge. Rechecked',N,'paths for the 13-reading obstruction.')
    normal={(i,j):replay(i,j) for i,j in a}
    rows={z:bits(vv) for z,vv in normal.items()}
    for z,path in normal.items():
        for side in [0,1]:
            assert set(row[side+2] for row in path)==set(qs)
            assert any(r[side]==s[side] and r[side+2]!=s[side+2] and p[r[1-side]]!=p[s[1-side]] for r,s in product(path,repeat=2))
        print('Secrets',z,'turns',*[''.join(r[side+2] for r in path) for side in (0,1)],'public',rows[z][::2],rows[z][1::2])
    assert len(set(rows.values()))==1
    assert len({tuple(t[:2]) for path in normal.values() for t in path})==40
    print('All 40 transitions positive on both sides. Both signals necessary on each cycle.')
    # An e event fixes the stored bit by H=1+p. More generally
    # check all 14 nonconstant binary properties of the pair.
    events={z:''.join(public(x,y)+str(int(l=='e'))+str(int(r=='e')) for x,y,l,r in path) for z,path in normal.items()}
    assert len(set(events.values()))==4
    for f in range(1,15):
        F=lambda z:(f>>(2*z[0]+z[1]))&1
        assert any(rows[x]==rows[y] and F(x)!=F(y) for x,y in product(a,repeat=2))
    print('All 14 nonconstant binary targets fail on the public record. Revealing e events separates all four.')
    evidence={}
    for tag,data,ok in [('parallel',rows,False),('serial',serial(),False),('show_e',events,True)]:
        for side in [0,1]:
            key=tag+str(side)
            evidence[key]=trial(key,targets(data,lambda i,j:(i,j)[side]),'recovers' if ok else 'collision')
    for side in [0,1]:
        altered={(i,j):replay(i,j,side) for i,j in a}
        diff=next(t for t in range(10) if len({p[vv[t][side]] for vv in altered.values()})>1)
        print('Clamp incoming signal on side',side,'to zero. First local divergence at t =',diff)
        key='clamp'+str(side)
        evidence[key]=trial(key,targets({z:bits(vv) for z,vv in altered.items()},lambda i,j:(i,j)[side]),'recovers')
    (here/'recovery.json').write_text(json.dumps(evidence,indent=2)+'\n')
    ui=dict(choose=[[pick(x,r) for r in range(2)] for x in range(64)],axes=qs)
    (here/'rule.js').write_text('const rule = '+json.dumps(ui)+';\n')
if __name__=='__main__':audit()
