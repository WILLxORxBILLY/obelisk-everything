"""Build the native experiment from the same common frames as the capacity audit."""
import json,sys
from pathlib import Path
from model import *
frames=json.loads(Path('evidence/frames.json').read_text())
P=frames['shared']
R=rows(cube);A=table(R)
labels=list('abcdefgh')
def label(x):return labels[x.bit_length()-1] if x.bit_count()==1 else 'v'+str(x)
def vec(seq):return '['+','.join(map(str,seq))+']'
def header(name,lift=False,H=R):
    ports=[f'{s}=[40,{i+1}]' for i,s in enumerate(labels)]
    B=[[r>>i&1 for i in range(8)] for r in H]
    if lift:
        ports+=['rad=[40,9]','lens=[40,10]']
        D=[polar(A,x,24) for x in axes(8)]
        B=[b+[0,z] for b,z in zip(B,D)]+[[0]*9+[1],D+[1,0]]
    return ['model '+name+' {',' port '+vec(ports),' compare = '+str(B),'}']
def make(L,goal):
    vs=axes(8);recipe={}
    for i,x in enumerate(vs):
        for y in vs[:i]:
            z=x^y
            if polar(A,x,y) and z not in vs:
                vs.append(z);recipe[z]=(x,y)
    use=set(goal)
    for z in vs[::-1]:
        if z in use and z in recipe:use.update(recipe[z])
    for z in vs:
        if z in use and z in recipe:
            x,y=recipe[z]
            L.append(f'{label(z)} = produce({label(x)},{label(y)})')
    assert set(goal)<=set(vs)
def frame_trial():
    L=header('Frames')
    case=[*P,[1,2,8,128,64,148,97,134],list(R)]
    make(L,[v for F in case for v in F])
    L+=['read blank = '+vec([0]*8)]
    for j,(F,E) in enumerate(zip(case,(*examples,branch,cube))):
        assert gram(A,F)==rows(E)
        L+=['case frame'+str(j)+' = '+vec(map(label,F))]
        for i,x in enumerate(F):
            n=str(j)+'x'+str(i)
            L+=[f'read truth{n} = '+vec((rows(E)[i]>>k)&1 for k in range(8)),
                f'read diff{n} = other(compare({label(x)},frame{j}),truth{n})',
                f'prove force(blank,0,diff{n},0)']
    # Operate directly on the first, middle and last sites of the common path.
    L+=['pi = other(other(f,a),g)',
        'read same = other(compare(pi,frame0),compare(v97,frame0))',
        'prove force(blank,0,same,0)',
        'read unit = [0,0,0,0,1,0,0,0]',
        'prove force(blank,0,other(compare(pi,frame0),unit),0)',
        'refute force(blank,0,compare(pi,frame0),0)']
    return L
def transport():
    L=header('Transport',True)
    L+=['line ab = line(a,b)','line bf = line(b,f)','line ac = line(a,c)',
        'line cg = line(c,g)','line af = compose(ab,bf)','line ag = compose(ac,cg)',
        'line ba = line(b,a)','line fb = line(f,b)','line fa = line(f,a)',
        'prove compose(ab,bf)','prove compose(ac,cg)','refute compose(ab,ba)',
        'prove compose(af,fb)','refute compose(af,fa)',
        'refute witness(af,ab,bf)','prove witness(ag,ab,ac)',
        'abx = produce(a,b)','case original = [b,abx]',
        'case moved = [turn(a,b),turn(a,abx)]','newlens = turn(a,lens)',
        'case back = [turn(a,turn(a,b)),turn(a,turn(a,abx))]',
        'read old = compare(lens,original)','read released = compare(newlens,moved)',
        'read unpaid = compare(lens,moved)','read reset = compare(turn(a,newlens),back)',
        'read zero = other(old,old)','prove force(old,1,released,1)','prove force(old,0,released,0)',
        'prove force(zero,0,other(old,reset),0)','refute force(zero,0,other(old,unpaid),0)',
        'refute covers(zero,released)','prove covers(old,released)',
        'case tag = [a,b,abx]','read bits = compare(lens,tag)',
        'read target = [1,1,0]','read tied = [0,0,0]','prove force(tied,0,other(bits,target),0)',
        'base = [a,b]','read head = [compare(a,base)]',
        'read loop = [compare(a,braid(base,[0,0]))]',
        'read again = [compare(a,braid(base,[0,0,0,0,0,0]))]',
        'read fixed = [0]','prove force(fixed,0,head,0)','prove force(fixed,0,loop,1)',
        'prove force(fixed,0,again,0)']
    return L
def growth():
    # Four core roles plus their pendants. Produce the changed row and undo
    # within its own changed basis. Compare every resulting row on both bases.
    E=[(0,i) for i in (1,2,3)]+[(i,i+4) for i in range(4)]
    H=rows(E)
    L=header('EvenRow',H=H)
    for stem,word in [('out',['a','b','c','d','a','g','c','h','d']),
                      ('back',['a','c','d','out8','g','c','h','d','a'])]:
        x=word[0]
        for i,y in enumerate(word[1:],1):
            L.append(f'{stem}{i} = produce({x},{y})')
            x=f'{stem}{i}'
    L+=['read blank = '+vec([0]*8),'case core = '+vec(labels),
        'read unchanged = other(compare(b,core),compare(back8,core))',
        'prove force(blank,0,unchanged,0)',
        'refute force(blank,0,other(compare(b,core),compare(out8,core)),0)']
    for j,b in enumerate(['out8','back8']):
        ports=labels.copy()
        ports[1]=b
        R1=H if j else rows(E+[(1,2),(1,3)])
        L+=[f'case basis{j} = '+vec(ports)]
        for i,x in enumerate(ports):
            L+=[f'read r{j}x{i} = '+vec((R1[i]>>k)&1 for k in range(8)),
                f'prove force(blank,0,other(compare({x},basis{j}),r{j}x{i}),0)']
    return L
for s,fn in [('Frames',frame_trial),('Transport',transport),('EvenRow',growth)]:
    p=Path('native',s+'.obl')
    src='\n'.join(fn())+'\n'
    if sys.argv[1:]==['--write']:p.write_text(src)
    assert p.read_text()==src
print('Native geometry sources match generated preparations')
