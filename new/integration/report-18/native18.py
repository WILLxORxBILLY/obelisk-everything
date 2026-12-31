"""Actual native echo witnesses with an equal comparison-row alternative."""
from echo import *
from native import replay
def generate(n):
    F,C,Z,B,turn,raw=bank(n)
    a,b=F; tot=(1<<n)-1;t=Z[tot]
    pin=1 if n==6 else 64
    name=lambda x:'p'+str(x)
    ports=a+b[:4]+[1]
    pnames=list(map(name,ports[:-1]))+['copya']
    mat=[[B(x,y) for y in ports]for x in ports]
    def vector(seq):return '['+','.join(map(str,seq))+']'
    s=['model Echo {',' port '+vector(pnames),' compare = '+str(mat),'}','zero = other(p1,p1)']
    def fold(seq):
        if not seq:return 'zero'
        if len(seq)==1:return seq[0]
        return 'other('+seq[0]+','+fold(seq[1:])+')'
    def send(x):return fold([name(v) for v in a if x&v])
    # Actual good, final two swapped, first matched by equal copy, all omitted.
    rows=[(f,list(map(name,f))) for f in F]+[(f,list(map(name,f[:-2]+f[-2:][::-1])))for f in F]+[(a,['copya']+list(map(name,a[1:]))),(a,['zero']*n)]
    for label,vals in [('blank',[0]*6),('real',[1,1,0,0,0,0]),('arm',[0,1,0,1,0,0]),('good',[1,1,0,0,1,0])]:
        s.append('read '+label+' = '+vector(vals))
    def shot(k,x,y,restore=False):
        s.extend([k+'x = '+send(x),k+'y = '+send(y)])
        used={};terms=[]
        for f,g in rows:
            seq=[]
            for v,w in zip(f,g):
                p=name(v)
                if (p,w) not in used:
                    var=k+'v'+str(len(used))
                    used[p,w]=var
                    z=k+'y'
                    for actor in ([p,k+'x',w]+([w,k+'x',p] if restore else [])):
                        z='turn('+actor+','+z+')'
                    s.append(var+' = other('+k+'y,'+z+')')
                seq.append(used[p,w])
            terms.append(fold(seq))
        s.append('case '+k+' = '+vector(terms))
    for k,x,y in [('signal',16,32),('again',32,16),('back',16,32)]:
        shot(k,x,y,k=='back')
        s.append('read '+k+'bit = compare('+name(pin)+','+k+')')
    s.extend(['prove force(blank,0,backbit,0)','refute covers([signalbit],real)',
              'refute covers([backbit],arm)'])
    panel=[]
    for j,e in enumerate(a):
        y=turn(t,Z[e])
        u='r'+str(j);v='s'+str(j)
        shot(u,t,y);shot(v,0,y)

        for i,h in enumerate(a):
            if i==(j+1)%n:continue
            l='m'+str(j)+'b'+str(i)
            correction=e^(B(tot,y)*t)
            line='other(compare('+send(Z[h])+','+u+'),compare('+send(Z[h])+','+v+'))'
            if correction&h:
                line='other(ones,other(compare('+send(Z[h])+','+u+'),compare('+send(Z[h])+','+v+')))'
            s.append('read '+l+' = '+line)
            panel.append(l)
    s.insert(5,'read ones = '+vector([1]*6))
    # Public Boolean OR of disagreements uses XOR and AND.
    v='blank'
    for j,h in enumerate(panel):
        k='err'+str(j)
        s.append('read '+k+' = other(other('+v+','+h+'),change('+v+','+h+'))')
        v=k
    s.extend(['prove force(blank,0,other(other(ones,'+v+'),good),0)',
              'prove force(good,1,other(signalbit,arm),0)',
              'prove force(good,1,other(againbit,arm),0)',
              'refute covers('+vector(panel+['signalbit','againbit','backbit'])+',real)'])
    return ('\n'.join(s)+'\n').encode()
if __name__=='__main__':
    for n in [6,8]:
        p=Path('Echo%d.obl'%n)
        if '--write' in sys.argv:p.write_bytes(generate(n))
        assert p.read_bytes()==generate(n)
        replay(p)
