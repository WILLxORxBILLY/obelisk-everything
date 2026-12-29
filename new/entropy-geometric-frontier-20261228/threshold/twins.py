"""The equal-entropy obstruction, one fixed control and the upper simplex."""
import runpy,sys
from pathlib import Path
from collections import Counter
from itertools import combinations
from fractions import Fraction as F
if not __debug__:raise RuntimeError('Use assertions')
root=Path(__file__).resolve().parent
d=runpy.run_path(str(root/'words.py'))
g=runpy.run_path(str(root/'generic.py'))
pol=runpy.run_path(str(root/'policy.py'))
high=runpy.run_path(str(root/'high.py'))
star,pack,pairs,readings,R,T=map(d.get,['star','pack','pairs','readings','R','T'])
A=high['large']()[0xa55852a1a45a1a85]
common=(0x4008020104201080,0x1002804004200108)
masks=[common+(x,0x50a0a0500a05050a) for x in (0x0480201040020108,0x0240801020010408)]
def pattern(B):
    return [tuple(x>>i&1 for x in B) for i in range(64)]
def counts(B):
    return [a+b+2*c+3*h for a,b,c,h in pattern(B)]
assert Counter(pattern(masks[0]))==Counter(pattern(masks[1]))
examples={'Adaptive':counts(masks[0]),'Blocked':counts(masks[1]),
          'Fixed':[A.get(divmod(i,8),0)//2+3*(0xa05050a0050a0a05>>i&1) for i in range(64)],
          'Generic':g['realize'](22,(20,18,12,10))}
def active(name):return [divmod(i,8) for i,w in enumerate(examples[name]) if w]
def branches(name):return [('east',2,'qprime'),('west',12 if name in ('Adaptive','Blocked') else 8,
                              'actorvf' if name in ('Adaptive','Blocked') else 'vprime')]
def transform(k,f):return f^(k*star['reply'](pack(5,6),k,f))
def parity(k,key,b):
    # Directly solve for the requested reading by XOR of first and second records.
    cols={a:[] for a in ['base12','base13','base14',key+'12',key+'13',key+'14']}
    for j in range(6):
        K=pack((1<<j)>>3,(1<<j)%8)
        for name,lst in cols.items():
            actor=0 if name.startswith('base') else k
            lst.append(star['reply'](K,transform(actor,1),transform(actor,1<<(int(name[-1])-1))))
    for n in range(1,7):
        for use in combinations(cols,n):
            if all(sum(cols[x][j] for x in use)%2==b>>j&1 for j in range(6)):
                f=use[0]
                for x in use[1:]:f='other('+f+','+x+')'
                return f
    raise AssertionError('unreadable')
def build(name):
    special=name in ('Adaptive','Blocked')
    rows=active(name)
    src='# External counts for each distinct case in order\n# '+' '.join(str(k) for k in examples[name] if k)+'\n'
    src+='#'+d['build']('Threshold').split('#')[-1].split('case basein0')[0]
    if special:src+='actorvf = other(rprime,vprime)\n'
    probes=['p','qprime','rprime','vprime']
    src+=readings('base',probes,rows)
    for key,k,actor in branches(name):
        keys=[key+'p'+str(i) for i in range(4)]
        for u,v in zip(keys,probes):src+=u+' = turn('+actor+','+v+')\n'
        src+=readings(key,keys,rows)
        src+=f'read {key}same = '+parity(k,key,6 if special else 2)+'\n'
        src+=f'read {key}extra = '+parity(k,key,4 if key=='east' else 1)+'\n'
    choice='other(base13,change(base13,base14))' if special else 'base14'
    target='other(base24,base23)' if special else 'base24'
    good='refute' if name=='Blocked' else 'prove'
    east='prove' if name=='Fixed' else 'refute'
    west='prove' if name=='Fixed' else 'refute'
    repair=R+(',eastsame,eastextra' if name=='Fixed' else ',eastsame,switched')
    src+=f'''read zero = other(base12,base12)
read choice = {choice}
read switched = other(eastextra,change(choice,other(eastextra,westextra)))
prove perp([{R},base34,base24,base23])
refute covers([{R}],{T})
prove force(zero,0,other(eastsame,{target}),0)
prove force(zero,0,other(westsame,eastsame),0)
prove force(zero,0,other(eastextra,base23),0)
prove force(zero,0,other(westextra,base34),0)
{east} perp([{R},east12,east13,east14])
{west} perp([{R},west12,west13,west14])
{good} covers([{repair}],{T})
prove perp([{R},eastsame,eastextra,westextra])
'''
    if name=='Blocked':
        # Seven possible second directions. Test the Boolean quotients directly.
        for k in range(1,8):
            a,b=[i for i in range(1,8) if not (i&k).bit_count()%2][:2]
            def fmt(j):
                t=[x for i,x in enumerate(('base34','base24','base23')) if j>>i&1]
                r=t[0]
                for x in t[1:]:r='other('+r+','+x+')'
                return r
            src+=f'refute perp([{R},{fmt(a)},{fmt(b)}])\n'
        repair=R+',eastsame,eastextra,westextra'
    for q in ['base34','base24','base23']:src+=f'prove derive([{repair}],{q})\n'
    return src

def verify(name,values):
    assert (root/(name+'.obl')).read_text()==build(name)
    rows=active(name)
    for key,k,_ in [('base',0,'')]+branches(name):
        for i,j in pairs:
            if key!='base' and i:continue
            assert values[key+str(i+1)+str(j+1)]==[
                star['reply'](pack(s,t),transform(k,1<<i),transform(k,1<<j)) for s,t in rows]
    print('Compared',len(rows)*12,'raw change readings')

if __name__=='__main__':
    for name,L in examples.items():
        table=Counter({divmod(i,8):F(w*8,sum(L)) for i,w in enumerate(L) if w})
        f=d['old']['audit'](table)
        assert sum(x*x for x in f)==2
        support=sum(1<<i for i,w in enumerate(L) if w)
        print(name,sum(L),*[str(x) for x in f],'support',len(table),'policy',pol['policy'](support))
        print('mass histogram',sorted(Counter(x for x in L if x).items()))
        print('safe',[[i for i in range(1,8) if pol['allowed'](support,s)>>i&1] for s in range(8)])
        file=root/(name+'.obl')
        if sys.argv[1:]==['--write']:file.write_text(build(name))
        assert file.read_text()==build(name)
