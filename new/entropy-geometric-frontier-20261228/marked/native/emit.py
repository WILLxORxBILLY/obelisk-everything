"""Compile explicit F18 transports and two E/U probes. No sampled events."""
from pathlib import Path
import sys

root=Path(__file__).resolve().parent
def L(xs): return '['+','.join(map(str,xs))+']'
def fold(xs):
    if len(xs)==1:return xs[0]
    k=len(xs)//2
    return 'other('+fold(xs[:k])+','+fold(xs[k:])+')'
def prog(n):
    B=[36,20,11,4,2,1,128,64,512,256] if n==6 else [22,41,73,134,97,146,148,104]
    dim=len(B)
    S=[96,80,136,308,522,521,68,131,304,651] if n==6 else B
    W=[512,832,192,73,125,948,3,515,26,164,1,236,97] if n==6 else [23,142,178,212]
    V=[43,77,113,232]
    name='Lift' if n==6 else 'Direct'
    axes=['p'+str(i) for i in range(dim)]
    lines=['# F18 basis, reversal, and same-frame contact tests. LSB first.',
           'model '+name+' {',' port '+L(axes),
           ' compare = '+L(L(r>>i&1 for i in range(dim))for r in B),'}']
    def put(key,expr):
        lines.append(key+' = '+expr)
        return key
    def const(w):
        return fold([v for i,v in enumerate(axes)if w>>i&1]) if w else 'other(p0,p0)'
    def word(actors,x):
        for a in actors:x=f'turn({a},{x})'
        return x
    for a in sorted(set(W+(V if n==8 else []))):
        put(f'a{a}',const(a))
    def chain(W,x):return word([f'a{a}'for a in W],x)
    errors=[]
    def check(u,v):errors.append(f'other({u},{v})')
    for i,p in enumerate(axes):
        u=put('lift'+str(i),chain(W,p))
        check(u,const(S[i]))
        check(put('back'+str(i),chain(W[::-1],u)),p)
        if n==8:
            w=put('second'+str(i),chain(V,p))
            check(w,u)
            check(put('again'+str(i),chain(V[::-1],w)),p)
    bad=put('damaged',chain(W[::-1],const(S[0]&63)) if n==6 else chain(W[:-1],'p2'))
    # Site pulse, restore, contact and inverse. Versions enter the later words.
    pulse=[const(15)] if n==6 else [const(3),const(252)]
    for tag,F in [('e',[1<<i for i in range(n)]),('u',[14,13,11,7]+[1<<i for i in range(4,n)])]:
        for i,v in enumerate(F):
            f=put('site'+tag+str(i),const(v))
            h=put('armed'+tag+str(i),word(pulse,f))
            w=put('live'+tag+str(i),word(pulse[::-1],h))
            check(w,f)
    # Lift each signal separately. Last displacement of each lane is accumulated.
    for t,(X,Y,Z) in enumerate([(1,4,3),(B[4],B[5],B[0 if n==6 else 6])]):
        for k,v in zip('xyz',[X,Y,Z]):
            p=put(k+'in'+str(t),const(v))
            y=put(k+str(t),chain(W,p))
            check(put(k+'out'+str(t),chain(W[::-1],y)),p)
        x,y,z=[k+str(t) for k in 'xyz']
        put('base'+str(t),const((S[0]&((1<<n)-1)) if not t else 16))
        for tag in 'eu':
            dif=[]
            for i in range(n):
                lane=tag+str(t)+'l'+str(i)
                v='live'+tag+str(i)
                m=put('mid'+lane,word([v,x],y))
                h=put('end'+lane,word([v],m))
                check(put('undo'+lane,word([v,x,v],h)),y)
                dif.append(f'other({h},{m})')
            put('sum'+tag+str(t),fold(dif))
    lines.append('# Read the complete residuals, including auxiliary slots.')
    lines.append('case errors = '+L(errors))
    lines.append('read allrows = '+L([1]*len(errors)))
    for i,p in enumerate(axes):
        lines.append(f'read err{i} = compare({p},errors)')
    # Every restored resident must have changed under its pulse.
    for i in range(n):
        lines.append(f'case pulse{i} = [armede{i},armedu{i}]')
        for tag in 'eu':
            lines.append(f'read hit{tag}{i} = compare(site{tag}{i},pulse{i})')
    lines+=['case fault = [damaged,'+('p0' if n==6 else 'lift2')+']']
    for i,p in enumerate(axes):
        lines.append(f'read fault{i} = compare({p},fault)')
    lines+=['read frame = [0,1]','read both = [1,1]']
    for t in range(2):
        lines += [f'case data{t} = [sume{t},sumu{t}]',
                  f'case arg{t} = [y{t},y{t}]',
                  f'case ax{t} = [xin{t},xin{t}]',f'case ay{t} = [yin{t},yin{t}]',
                  f'read sensed{t} = compare(z{t},data{t})',
                  f'read left{t} = compare(z{t},ax{t})',f'read right{t} = compare(z{t},ay{t})',
                  f'read paired{t} = compare(x{t},arg{t})',
                  f'read projected{t} = compare(base{t},arg{t})']
        for tag,col in [('correct','paired'),('mixed','projected')]:
            lines.append(f'read {tag}{t} = other(sensed{t},other(right{t},change(left{t},{col}{t})))')
    for i in range(dim):
        lines.append(f'prove force(allrows,1,err{i},0)')
    for tag,num in [('e',0),('u',1)]:
        val=foldprod([f'hit{tag}{i}' for i in range(n)])
        lines.append(f'prove force(frame,{num},{val},1)')
    lines += ['prove covers('+L(f'fault{i}'for i in range(dim))+',frame)',
              'refute covers(fault0,frame)']
    for j in range(2):
        lines+= [f'prove force(both,1,other(correct{j},frame),0)']
    lines.append(('refute' if n==6 else 'prove')+' force(both,1,other(mixed0,frame),0)')
    return name,'\n'.join(lines)+'\n'
def foldprod(xs):
    if len(xs)==1:return xs[0]
    k=len(xs)//2
    return 'change('+foldprod(xs[:k])+','+foldprod(xs[k:])+')'
if __name__=='__main__':
    for n in [6,8]:
        name,src=prog(n)
        p=root/(name+'.obl')
        if '--build' in sys.argv:p.write_text(src)
        assert p.read_text()==src
        print(p.name,len(src),'bytes',src.count('turn('),'literal turns')
