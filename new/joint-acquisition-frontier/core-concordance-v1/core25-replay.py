#!/usr/bin/env python3
"""Core XXV signed class-preserving control and native fixture generator."""
import argparse,json
from pathlib import Path
D=json.loads(r'''{"E":[22,41,73,134,97,146,148,104],"U":[230,217,185,118,110,157,155,103],"ME":[363,235,366,249,129,144,33,399],"MU":[252,380,249,366,318,303,33,399],"menu":[{"a":63,"b":122,"x":31295,"we":6,"wu":6,"max":6,"common":true,"r":0.00026708515360951424},{"a":63,"b":5,"x":1343,"we":6,"wu":6,"max":6,"common":true,"r":0.015580328414216638},{"a":5,"b":69,"x":17669,"we":6,"wu":6,"max":6,"common":true,"r":0.024767807917669415},{"a":188,"b":252,"x":64700,"we":6,"wu":6,"max":6,"common":true,"r":0.03351100045256317},{"a":63,"b":58,"x":14911,"we":6,"wu":6,"max":6,"common":true,"r":0.03928956016898155},{"a":188,"b":134,"x":34492,"we":6,"wu":6,"max":6,"common":true,"r":0.04695955477654934},{"a":69,"b":53,"x":13637,"we":6,"wu":6,"max":6,"common":true,"r":0.05912136659026146},{"a":185,"b":140,"x":36025,"we":6,"wu":6,"max":6,"common":true,"r":0.06268100976012647},{"a":48,"b":53,"x":13616,"we":6,"wu":6,"max":6,"common":true,"r":0.07083064294420183},{"a":134,"b":58,"x":14982,"we":6,"wu":6,"max":6,"common":true,"r":0.09883134323172271},{"a":104,"b":148,"x":37992,"we":6,"wu":6,"max":6,"common":false,"r":0.10146207874640822},{"a":104,"b":252,"x":64616,"we":6,"wu":6,"max":6,"common":false,"r":0.26440311898477376},{"a":67,"b":112,"x":28739,"we":10,"wu":10,"max":10,"common":true,"r":0.00164973852224648},{"a":60,"b":57,"x":14652,"we":10,"wu":10,"max":10,"common":true,"r":0.0057301202323287725},{"a":69,"b":28,"x":7237,"we":10,"wu":10,"max":10,"common":false,"r":0.00004933634772896767},{"a":223,"b":69,"x":17887,"we":10,"wu":10,"max":10,"common":false,"r":0.0017124088481068611}],"paths":[{"a":5,"b":48,"x":12293,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[15,4,5,8,15,4,4],"repair":[4,4],"valid":true},{"a":10,"b":48,"x":12298,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":3,"word":[9,16,5,4,6,16,1,1],"repair":[1,1],"valid":true},{"a":53,"b":48,"x":12341,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[3,2,13,5,9,13,2,2,2],"repair":[2,2],"valid":true},{"a":64,"b":48,"x":12352,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[3,7,5,1,1],"repair":[1,1],"valid":true},{"a":140,"b":48,"x":12428,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[3,10,9],"repair":[],"valid":true},{"a":5,"b":53,"x":13573,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":2,"word":[16,5,6,16,8,1,1],"repair":[1,1],"valid":true},{"a":48,"b":53,"x":13616,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":9,"word":[],"repair":[],"valid":true},{"a":5,"b":58,"x":14853,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[3,2],"repair":[],"valid":true},{"a":5,"b":64,"x":16389,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[3,2,4,6],"repair":[],"valid":true},{"a":5,"b":185,"x":47365,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":2,"word":[10,6],"repair":[],"valid":true},{"a":5,"b":51,"x":13061,"we":10,"wu":10,"max":10,"sum":20,"common":true,"seed":1,"word":[3,2,7,8,14,13,2,4,4,4],"repair":[4,4],"valid":true},{"a":5,"b":40,"x":10245,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":1,"word":[6,10,2,12,10,8,4,3,11,8,5,5],"repair":[5,5],"valid":true},{"a":24,"b":48,"x":12312,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":1,"word":[3,6,8,10,9,12,7,5,2,4],"repair":[],"valid":true},{"a":3,"b":37,"x":9475,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":1,"word":[3,6,7,14,15,8],"repair":[],"valid":true},{"a":26,"b":37,"x":9498,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":3,"word":[7,10,14,15,16,7,5,4,4],"repair":[4,4],"valid":true}],"witness":[["E",65536,[[5,49,52],[108,235,135],[0,29,29],[6,144,150],[0,148,148],[0,104,104],[76,72,4],[6,2,4],[30,30,0],[148,148,0],[104,104,0],[55,55,0],[240,240,0],[0,240,240],[3,0,3],[0,3,3]]],["U",65536,[[5,62,59],[108,20,120],[0,226,226],[6,144,150],[0,155,155],[0,103,103],[188,183,11],[6,13,11],[225,225,0],[155,155,0],[103,103,0],[56,56,0],[240,240,0],[0,240,240],[3,0,3],[0,3,3]]]],"pairedMenu":{"b":[140,134,3,112,63,104,5,102],"extra":10,"e":[65535,19],"u":[65535,24],"selector":3,"attempt":1,"costs":[{"x":140,"e":24,"u":24,"we":2,"wu":2,"cost":4,"same":true},{"x":134,"e":10,"u":10,"we":2,"wu":2,"cost":4,"same":true},{"x":3,"e":384,"u":384,"we":2,"wu":2,"cost":4,"same":true},{"x":112,"e":48,"u":48,"we":2,"wu":2,"cost":4,"same":true},{"x":63,"e":6,"u":6,"we":2,"wu":2,"cost":4,"same":true},{"x":104,"e":72,"u":96,"we":2,"wu":2,"cost":4,"same":false},{"x":5,"e":5,"u":5,"we":2,"wu":2,"cost":4,"same":true},{"x":102,"e":308,"u":139,"we":4,"wu":4,"cost":8,"same":false}],"extraCost":{"x":10,"e":18,"u":18,"we":2,"wu":2,"cost":4,"same":true}},"pairedPaths":[{"a":5,"b":48,"x":12293,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,9,2,8,13,7,15,8],"repair":[],"valid":true},{"a":10,"b":48,"x":12298,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,9,2,8,13,15,8,17],"repair":[],"valid":true},{"a":53,"b":48,"x":12341,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":5,"word":[10,15,17,9,13,1,1],"repair":[1,1],"valid":true},{"a":64,"b":48,"x":12352,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":4,"word":[9,17,10,5,13,7,15],"repair":[],"valid":true},{"a":140,"b":48,"x":12428,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":2,"word":[9,8,15,17,10,13,8],"repair":[],"valid":true},{"a":5,"b":53,"x":13573,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":7,"word":[13,17,9,10,17],"repair":[],"valid":true},{"a":48,"b":53,"x":13616,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":5,"word":[10,17,9,13,7,1,1],"repair":[1,1],"valid":true},{"a":5,"b":58,"x":14853,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,5,15,17,10,5,13,2,7],"repair":[],"valid":true},{"a":5,"b":64,"x":16389,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4],"repair":[4,4],"valid":true},{"a":5,"b":185,"x":47365,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,13,2,7],"repair":[],"valid":true},{"a":5,"b":51,"x":13061,"we":10,"wu":10,"max":10,"sum":20,"common":true,"seed":7,"word":[13,8,11,15,8,17,9,10,17,1,1],"repair":[1,1],"valid":true},{"a":5,"b":40,"x":10245,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4,4,9,16,1,14,2,4,9,17,16,4,2],"repair":[],"valid":true},{"a":24,"b":48,"x":12312,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4,4,9,6,9,12,17,9,12,17,7],"repair":[],"valid":true},{"a":3,"b":37,"x":9475,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":7,"word":[13,8,11,15,8,17,9,10,17,1,1,1,7,12,16,1,3,1,1],"repair":[1,1],"valid":true},{"a":26,"b":37,"x":9498,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":4,"word":[9,17,10,5,13,7,15,8,11,12,16,3,5],"repair":[],"valid":true}]}''')
AXES=[z['x'] for z in D['menu']]
def p(x):return x.bit_count()&1
def B(t,a,b):return sum(p(t[i]&b) for i in range(8) if a>>i&1)&1
def eta(t,a,b):return sum(((b>>i)&1)^p(t[i]&b&((1<<i)-1)) for i in range(8) if a>>i&1)&1
def C(t,x,y):return B(t,x&255,y>>8)^B(t,y&255,x>>8)
def q(t,x):return B(t,x&255,x>>8)
def e(t,x,y):return eta(t,x&255,y>>8)^eta(t,x>>8,y&255)
def mp(m,a):
    z=0
    for i,x in enumerate(m):
        if a>>i&1:z^=x
    return z
def rank(xs):
    pivots={}
    for x in xs:
        while x:
            k=x.bit_length()-1
            if k in pivots:x^=pivots[k]
            else:pivots[k]=x;break
    return len(pivots)
def signed(t,seed,word):
    x,sgn=AXES[seed-1],0
    for i in word:
        a=AXES[i-1]
        assert q(t,a)==1
        if C(t,a,x):
            y=x^a
            z=1+q(t,a)+q(t,x)-q(t,y)
            assert z%2==0
            sgn^=(z//2&1)^e(t,a,x)
            x=y
            assert q(t,x)==1
    return x,sgn
def orbit(t):
    masks=[sum(C(t,1<<i,a)<<i for i in range(16)) for a in AXES]
    queue=[AXES[0]]; dist={queue[0]:0}
    for x in queue:
        for a,m in zip(AXES,masks):
            if p(x&m):
                y=x^a
                if y not in dist:dist[y]=dist[x]+1;queue.append(y)
    return len(dist),max(dist.values())
def expr(x):
    names=[f'p{i}' for i in range(16) if x>>i&1]
    if not names:return 'other(p0,p0)'
    a=names[0]
    for n in names[1:]:a=f'other({a},{n})'
    return a
def emit(t,outdir,chart,witness):
    names=[f'p{i}' for i in range(16)]
    lines=[f'model CoreXXV{chart} {{ port ['+','.join(names)+']',
        'compare = '+str([[C(t,1<<i,1<<j) for j in range(16)] for i in range(16)])+' }',
        'case bank = ['+','.join(names)+']','read zero = '+str([0]*16),'root = '+expr(6)]
    outputs=['root']
    for i,z in enumerate(D['paths']):
        f=expr(AXES[z['seed']-1])
        for a in z['word']:f=f'turn({expr(AXES[a-1])},{f})'
        lines.append(f's{i} = {f}');lines.append(f'v{i} = turn(s{i},root)');outputs.append(f'v{i}')
        for st,axis in [(f's{i}',z['x']),(f'v{i}',z['x']^6)]:
            expected=[C(t,axis,1<<j) for j in range(16)]
            lines.append(f'read exp_{st} = '+str(expected))
            lines.append(f'prove force(zero,0,other(exp_{st},compare({st},bank)),0)')
    for k,(a,mid,b) in enumerate(witness):
        assert mid==a^b
        lines.append(f'case c{k} = ['+expr(0)+','+expr(a|(b<<8))+']')
        for i,n in enumerate(outputs):lines.append(f'read r{k}_{i} = compare({n},c{k})')
        kept=','.join(f'r{k}_{i}' for i in range(16) if i!=k)
        lines.append(f'refute covers([{kept}],r{k}_{k})')
        lines.append(f'prove covers([r{k}_{k},{kept}],r{k}_{k})')
    (outdir/f'CoreXXV-{chart}.obl').write_text('\n'.join(lines)+'\n')
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--emit',type=Path);args=ap.parse_args()
    if args.emit:args.emit.mkdir(parents=True,exist_ok=True)
    E,U=D['E'],D['U']; me=[mp(D['ME'],i) for i in range(256)]; mu=[mp(D['MU'],i) for i in range(256)]
    cand=[]
    for a in range(1,256):
        for b in range(1,256):
            if B(E,a,b)==B(U,a,b)==1 and eta(E,a,b)==eta(U,a,b):
                we=sum(me[x].bit_count() for x in [a,b,a^b]);wu=sum(mu[x].bit_count() for x in [a,b,a^b])
                cand.append((a|(b<<8),max(we,wu),me[a]==mu[a] and me[b]==mu[b]))
    assert len(cand)==18304 and rank([x for x,c,s in cand if c<=6])==12 and rank([x for x,c,s in cand if c<=10])==16
    assert rank([x for x,c,s in cand if s])==12 and rank(AXES)==16
    lookup={x:(c,s) for x,c,s in cand}
    cs=[lookup[a][0] for a in AXES];assert sum(cs)==112 and sum(not lookup[a][1] for a in AXES)==4
    print('min catalogue 112; 4 chart-dependent supports; candidate span cutoffs 12/16')
    for name,t in [('E',E),('U',U)]:
        assert orbit(t)==(32640,15)
        for z in D['paths']:assert signed(t,z['seed'],z['word'])==(z['x'],0)
        rows=[6]+[z['x']^6 for z in D['paths']]
        masks=[sum(C(t,1<<i,x)<<i for i in range(16)) for x in rows]
        report=lambda x:sum(p(x&m)<<i for i,m in enumerate(masks))
        assert len({report(x) for x in range(65536)})==65536
        w=next(row[2] for row in D['witness'] if row[0]==name)
        assert all(mid==a^b and report(a|(b<<8))==(1<<i) for i,(a,mid,b) in enumerate(w))
        if args.emit:emit(t,args.emit,name,w)
        print(name,'all nonsingular grades, all signed paths, all 65536 reports and deletions PASS')
    pulses=sum(2*len(z['word'])+1 for z in D['paths'])
    res=sum(cs[z['seed']-1]+2*sum(cs[i-1] for i in z['word']) for z in D['paths'])
    assert (pulses,res)==(203,1338);print('signed pulses',pulses,'per-pulse fresh upper',res)
    pm=D['pairedMenu'];aa=pm['b']+[x<<8 for x in pm['b']]+[pm['extra']]
    seen={(0,0)}
    for z in D['pairedPaths']:
        v=w=0
        for i in list(reversed(z['word']))+[z['seed']]+z['word']:
            x=aa[i-1]
            v^=x if C(E,v,x)^q(E,x)^1 else 0
            w^=x if C(U,w,x)^q(U,x)^1 else 0
            assert q(E,v)==q(U,w)==0
            seen.add((v,w))
        assert v==w==0
    assert len(seen)==63;print('paired route visits 63 intermediate class pairs; charged route preserves class stepwise')
if __name__=='__main__':main()
