"""Native star and the two admissible second readings, from actual turn words."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import runpy,sys
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
old=runpy.run_path(str(root.parent/'flexibility'/'build.py'))
Y,star,pack,dot,V=map(old.get,['Y','star','pack','dot','V'])
pairs=star['edges']
G=old['graph'](Y)
H=Counter({(s,(s&1)^(4*(s.bit_count()&1))^(2*i)):F(1,2) for s in V for i in range(2)})
S=sorted(set(H)|set(G))
raw=['22200000','20030100','02300001','20020110','00003003','00010230','00103002','02000220']
C=Counter({(s,t):F(int(r),6) for s in V for t,r in enumerate(raw[s]) if int(r)})
examples=['Threshold','Visits']
encode=star['encode']
def header():
    return star['build']().split('case t1')[0]
def readings(block,probes,rows):
    src=''
    for i,u in enumerate(probes[:3 if block=='base' else 1]):
        src+=f'case {block}in{i} = '+encode([u]*len(rows))+'\n'
        src+=f'case {block}out{i} = '+encode(star['run'](pack(s,t),u) for s,t in rows)+'\n'
    for i,j in pairs:
        if block!='base' and i:continue
        a=f'compare({probes[j]},{block}in{i})'
        b=f'compare({probes[j]},{block}out{i})'
        src+=f'read {block}{i+1}{j+1} = other({a},{b})\n'
    return src
R='base12,base13,base14'
T='[base34,base24,base23]'
def build(name):
    visit=name=='Visits'
    rows=sorted(C) if visit else S
    comment='# External visit counts for the 24 distinct response words.\n# '+\
        ' '.join(str(int(C[k]*6)) for k in rows)+'\n' if visit else \
        '# One word per response in the union of the graph and the affine flat.\n'
    src=comment+header()
    # This choice gives the comparison Omega with upper entries 12,14,23,24.
    for name0,tag,seed in [('qprime',1,'q'),('rprime',8,'r'),('vprime',4+16,'v')]:
        src+=f'{name0} = '+star['run'](tag,seed)+'\n'
    probes=['p','qprime','rprime','vprime']
    src+=readings('base',probes,rows)
    for k,actor in [('east','qprime'),('west','vprime')]:
        keys=[f'{k}p{i}' for i in range(4)]
        for u,v in zip(keys,probes):src+=f'{u} = turn({actor},{v})\n'
        src+=readings(k,keys,rows)
    src+='''read zero = other(base12,base12)
read offset = other(base12,base14)
read middle = other(east14,offset)
read second = other(west12,offset)
read fore = other(east13,other(base13,base12))
read aft = other(west13,base13)
'''
    # Cases expose both permitted readings for testing counterfactual sufficiency.
    # The operating policy reads only the branch specified by base14.
    if visit:
        src+='read adaptive = other(aft,change(base14,other(fore,aft)))\n'
        repaired='middle,adaptive'
    else:
        src+='''read adaptive = other(fore,change(base14,other(fore,aft)))
read firstflag = other(fore,other(base12,base13))
read nextflag = other(aft,base12)
read corrected = other(firstflag,change(base14,other(firstflag,nextflag)))
read third = other(middle,change(corrected,middle))
'''
        repaired='corrected,third'
    src+=f'''prove perp([{R},base34,base24,base23])
refute covers([{R}],{T})
refute derive([{R}],base24)
prove force(zero,0,other(fore,base23),0)
prove force(zero,0,other(aft,base34),0)
prove force(zero,0,other(middle,base24),0)
prove force(zero,0,other(second,middle),0)
refute perp([{R},east12,east13,east14])
refute perp([{R},west12,west13,west14])
prove perp([{R},east12,east13,east14,west12,west13,west14])
prove perp([{R},middle,adaptive])
prove covers([{R},{repaired}],{T})
'''
    if not visit:
        for s in V:
            ans='0' if s==0 else '"free"'
            src+=f'prove force([{R}],{s},corrected,{ans})\n'
        src+='prove force(zero,0,change(corrected,third),0)\n'
    for t in ['base34','base24','base23']:src+=f'prove derive([{R},{repaired}],{t})\n'
    return src
def verify(name,values):
    rows=sorted(C) if name=='Visits' else S
    assert (root/(name+'.obl')).read_text()==build(name)
    for b,k in [('base',0),('east',2),('west',8)]:
        def turn(f):
            return f^(k*star['reply'](pack(5,6),k,f))
        for i,j in pairs:
            if b!='base' and i:continue
            assert values[b+str(i+1)+str(j+1)]==[
              star['reply'](pack(s,t),turn(1<<i),turn(1<<j)) for s,t in rows]
    if name=='Threshold':
        assert values['corrected']==[int((s,t) not in H) for s,t in rows]
        assert len(set(zip(values['corrected'],values['third'])))==3
    print('Direct before and after readings',len(rows)*12)
if __name__=='__main__':
    assert old['audit'](G)==(1,1,1,-1) and old['audit'](H)==(1,-1,-1,1)
    assert len(S)==23 and set(G)&set(H)=={(0,0)}
    print('Support at 23 and its two constituent profiles',old['audit'](G),old['audit'](H))
    assert old['audit'](C)==(1,F(2,3),F(2,3),F(1,3)) and len(C)==24
    for name in examples:
        L=sorted(C) if name=='Visits' else S
        hist=Counter(a^b for s in V for a,b in combinations([t for r,t in L if s==r],2))
        print(name,'joint rows',[[t for r,t in L if s==r] for s in V])
        print('Collision multiplicities for fixed directions 1..7',[hist[q] for q in range(1,8)])
        file=root/(name+'.obl')
        if sys.argv[1:]==['--write']:file.write_text(build(name))
        assert file.read_text()==build(name)
