"""Two incompatible stationary permissions on the same eight. Audit the old typeset row."""
import io, contextlib
from dist import *
import edge

def displayed(n):
    row=next(s for s in (root.parent/'encounter/First.md').read_text().splitlines() if s.startswith('| '+n+' |'))
    return parse(' '.join(row.split('|')[2:4]))
def feature_sets(word):
    d=opening('U');yes=[];after=[]
    for i,j in word:
        assert B(d[i],d[j])
        yes.append(feature(gram(d),i,j))
        d=step(d,i,j)
        after.append(feature(gram(d),i,j))
    return yes,after
def audit():
    old=json.loads((root.parent/'encounter/evidence/edge.json').read_text())
    assert set(map(tuple,old['forward']))==FW and set(map(tuple,old['reverse']))==BW
    assert all(fmt(w)==old['words'][n] for n,w in words.items())
    assert displayed('E')==words['E'] and displayed('V')==words['V']
    u=displayed('U')
    assert u!=words['U']
    yes,_=feature_sets(u)
    bad=[k+1 for k,a in enumerate(yes) if a not in ALLOW]
    proj=tuple(e for e in u[:-1] if e[1] in (0,1))
    assert bad==[5,6,8] and proj==parse("01 10 01 10 10")
    print('Old printed U',fmt(u),'off policy at',bad,'opening projection',fmt(proj))
    print('Checked U',fmt(words['U']))
    def exhaust():
        d={}
        def capture(name,data):
            assert name=='edge'
            d.update(data)
        edge.save=capture
        with contextlib.redirect_stdout(io.StringIO()):
            edge.test()
        return json.loads(json.dumps(d))
    assert exhaust()==old
    a=BANKS['E']
    before=tree(a);U0=tree(BANKS['U'])
    w=words['E']
    stem=w[:8];x,y=w[8:10]
    assert x==(0,1) and y==(5,7)
    h=apply(a,stem);m=gram(h)
    print('At',fmt(stem),'roster',h)
    def fwd(g):
        mat=gram(g)
        return [e for e in edge.permits(mat) if feature(mat,*e) in edge.FW]
    assert fwd(h)==[x]
    assert B(h[0],h[1])==B(h[5],h[7])==1
    assert apply(h,(x,y))==apply(h,(y,x))
    p=stem+(y,x)+w[10:]
    edge.extra['E']=fmt(p);edge.words['E']=p
    edge.FW,edge.BW,edge.table=edge.setup()
    edge.ALLOW=edge.FW|edge.BW
    other=exhaust()
    assert other['stats']==old['stats']
    assert len(edge.FW)==36 and len(edge.BW)==37
    assert len(edge.ALLOW-ALLOW)==len(ALLOW-edge.ALLOW)==4
    print('Replace',sorted(ALLOW-edge.ALLOW),'with',sorted(edge.ALLOW-ALLOW))
    assert fwd(h)==[y]
    after=tree(a)
    assert U0==tree(BANKS['U'])
    leaves=0;different=0;level=Counter()
    for g,v in before.items():
        if len(v)==12:leaves+=1
        if len(v)==9:
            assert g not in after
            continue
        if len(v)>=10:
            assert set(v[8]).isdisjoint(v[9])
            v=v[:8]+v[8:10][::-1]+v[10:]
            different+=1
        assert after[g]==v
        level[len(v)]+=1
    assert len(before)==len(after)==553 and len(set(before)-set(after))==48
    assert leaves==48 and different==144
    print('Common E cuts',sum(level.values()),'differing intermediate cuts per rule 48, exchanged prefixes',different,'common leaves',leaves)
    print('Both',old['stats'],'U unchanged at every ordered cut')
    print('At common predecessor 01 or 57 respectively. At common join reverse 57 or 01 respectively.')
    assert fwd(step(h,*y))==[x]
    assert [e for e in edge.permits(gram(apply(h,(y,x)))) if feature(gram(apply(h,(y,x))),*e) in edge.BW]==[x]
if __name__=='__main__':audit()
