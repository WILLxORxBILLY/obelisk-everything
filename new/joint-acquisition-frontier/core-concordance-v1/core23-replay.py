#!/usr/bin/env python3
"""Core XXIII exact menu, signed controller and native fixture generator."""
import argparse,json
from pathlib import Path
D=json.loads(r'''{"E":[22,41,73,134,97,146,148,104],"U":[230,217,185,118,110,157,155,103],"ME":[363,235,366,249,129,144,33,399],"MU":[252,380,249,366,318,303,33,399],"menu":{"b":[140,134,3,112,63,104,5,102],"extra":10,"e":[65535,19],"u":[65535,24],"selector":3,"attempt":1,"costs":[{"x":140,"e":24,"u":24,"we":2,"wu":2,"cost":4,"same":true},{"x":134,"e":10,"u":10,"we":2,"wu":2,"cost":4,"same":true},{"x":3,"e":384,"u":384,"we":2,"wu":2,"cost":4,"same":true},{"x":112,"e":48,"u":48,"we":2,"wu":2,"cost":4,"same":true},{"x":63,"e":6,"u":6,"we":2,"wu":2,"cost":4,"same":true},{"x":104,"e":72,"u":96,"we":2,"wu":2,"cost":4,"same":false},{"x":5,"e":5,"u":5,"we":2,"wu":2,"cost":4,"same":true},{"x":102,"e":308,"u":139,"we":4,"wu":4,"cost":8,"same":false}],"extraCost":{"x":10,"e":18,"u":18,"we":2,"wu":2,"cost":4,"same":true}},"paths":[{"a":5,"b":48,"x":12293,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,9,2,8,13,7,15,8],"repair":[],"valid":true},{"a":10,"b":48,"x":12298,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,9,2,8,13,15,8,17],"repair":[],"valid":true},{"a":53,"b":48,"x":12341,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":5,"word":[10,15,17,9,13,1,1],"repair":[1,1],"valid":true},{"a":64,"b":48,"x":12352,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":4,"word":[9,17,10,5,13,7,15],"repair":[],"valid":true},{"a":140,"b":48,"x":12428,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":2,"word":[9,8,15,17,10,13,8],"repair":[],"valid":true},{"a":5,"b":53,"x":13573,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":7,"word":[13,17,9,10,17],"repair":[],"valid":true},{"a":48,"b":53,"x":13616,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":5,"word":[10,17,9,13,7,1,1],"repair":[1,1],"valid":true},{"a":5,"b":58,"x":14853,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,5,15,17,10,5,13,2,7],"repair":[],"valid":true},{"a":5,"b":64,"x":16389,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4],"repair":[4,4],"valid":true},{"a":5,"b":185,"x":47365,"we":6,"wu":6,"max":6,"sum":12,"common":true,"seed":1,"word":[10,17,13,2,7],"repair":[],"valid":true},{"a":5,"b":51,"x":13061,"we":10,"wu":10,"max":10,"sum":20,"common":true,"seed":7,"word":[13,8,11,15,8,17,9,10,17,1,1],"repair":[1,1],"valid":true},{"a":5,"b":40,"x":10245,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4,4,9,16,1,14,2,4,9,17,16,4,2],"repair":[],"valid":true},{"a":24,"b":48,"x":12312,"we":10,"wu":6,"max":10,"sum":16,"common":false,"seed":7,"word":[13,8,15,17,10,12,17,9,8,4,4,4,9,6,9,12,17,9,12,17,7],"repair":[],"valid":true},{"a":3,"b":37,"x":9475,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":7,"word":[13,8,11,15,8,17,9,10,17,1,1,1,7,12,16,1,3,1,1],"repair":[1,1],"valid":true},{"a":26,"b":37,"x":9498,"we":10,"wu":10,"max":10,"sum":20,"common":false,"seed":4,"word":[9,17,10,5,13,7,15,8,11,12,16,3,5],"repair":[],"valid":true}],"witness":[["E",65536,[[5,49,52],[108,235,135],[0,29,29],[6,144,150],[0,148,148],[0,104,104],[76,72,4],[6,2,4],[30,30,0],[148,148,0],[104,104,0],[55,55,0],[240,240,0],[0,240,240],[3,0,3],[0,3,3]]],["U",65536,[[5,62,59],[108,20,120],[0,226,226],[6,144,150],[0,155,155],[0,103,103],[188,183,11],[6,13,11],[225,225,0],[155,155,0],[103,103,0],[56,56,0],[240,240,0],[0,240,240],[3,0,3],[0,3,3]]]]}''')
BASIS=D['menu']['b']
AXES=BASIS+[x<<8 for x in BASIS]+[D['menu']['extra']]
def p(x):return x.bit_count()&1
def B(t,a,b):return sum(p(t[i]&b) for i in range(8) if a>>i&1)&1
def eta(t,a,b):return sum(((b>>i)&1)^p(t[i]&b&((1<<i)-1)) for i in range(8) if a>>i&1)&1
def C(t,x,y):return B(t,x&255,y>>8)^B(t,y&255,x>>8)
def q(t,x):return B(t,x&255,x>>8)
def e(t,x,y):return eta(t,x&255,y>>8)^eta(t,x>>8,y&255)
def mp(m,a):
    z=0
    for i,v in enumerate(m):
        if a>>i&1:z^=v
    return z
def rank(xs):
    d={}
    for x in xs:
        while x:
            k=x.bit_length()-1
            if k in d:x^=d[k]
            else:d[k]=x;break
    return len(d)
def signed(t,seed,word):
    x,sgn=AXES[seed-1],0
    for i in word:
        a=AXES[i-1]
        if C(t,a,x):
            y=x^a
            z=1+q(t,a)+q(t,x)-q(t,y)
            assert z%2==0
            sgn^=(z//2&1)^e(t,a,x)
            x=y
    return x,sgn
def orbit(t):
    masks=[sum(C(t,1<<i,a)<<i for i in range(16)) for a in AXES]
    queue=[AXES[0]]; dist={queue[0]:0}
    for x in queue:
        for a,m in zip(AXES,masks):
            if p(x&m):
                y=x^a
                if y not in dist:
                    dist[y]=dist[x]+1;queue.append(y)
    return len(dist),max(dist.values())
def expr(x):
    names=[f'p{i}' for i in range(16) if x>>i&1]
    if not names:return 'other(p0,p0)'
    out=names[0]
    for y in names[1:]:out=f'other({out},{y})'
    return out
def emit(t,outdir,chart,witness):
    names=[f'p{i}' for i in range(16)]
    lines=[f'model CoreXXIII{chart} {{ port ['+','.join(names)+']',
           'compare = '+str([[C(t,1<<i,1<<j) for j in range(16)] for i in range(16)])+' }',
           'case bank = ['+','.join(names)+']',
           'read zero = ['+','.join('0' for _ in names)+']','root = '+expr(6)]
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
    (outdir/f'CoreXXIII-{chart}.obl').write_text('\n'.join(lines)+'\n')
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--emit',type=Path);args=ap.parse_args()
    if args.emit:args.emit.mkdir(parents=True,exist_ok=True)
    E,U=D['E'],D['U'];me,mu=D['ME'],D['MU']
    for t,m in [(E,me),(U,mu)]:
        assert all(B(t,1<<i,1<<j)==p(m[i]&m[j]) for i in range(8) for j in range(8))
    em=[mp(me,i) for i in range(256)];um=[mp(mu,i) for i in range(256)]
    costs=[2*max(a.bit_count(),b.bit_count()) for a,b in zip(em,um)]
    cheap=[i for i in range(1,256) if costs[i]==4]
    same=[i for i in range(1,256) if em[i]==um[i]]
    assert len(cheap)==18 and rank(cheap)==7 and rank(same)==6
    # AXES are packed edge coordinates; price each installed grade rather than packed index
    mcost=sum(costs[(x&255) or (x>>8)] for x in AXES)
    assert rank(BASIS)==8 and mcost==76 and BASIS[0]^BASIS[1]==D['menu']['extra']
    assert sum(em[(x&255) or (x>>8)]!=um[(x&255) or (x>>8)] for x in AXES)==4
    print('rank inexpensive=7; common support=6; catalogue optimum=76; four changed supports')
    for name,t in [('E',E),('U',U)]:
        assert orbit(t)==(65535,19 if name=='E' else 24)
        for z in D['paths']:assert signed(t,z['seed'],z['word'])==(z['x'],0)
        rows=[6]+[z['x']^6 for z in D['paths']]
        masks=[sum(C(t,1<<i,x)<<i for i in range(16)) for x in rows]
        report=lambda x:sum(p(x&m)<<i for i,m in enumerate(masks))
        assert len(set(report(x) for x in range(65536)))==65536
        witness=next(row[2] for row in D['witness'] if row[0]==name)
        for i,(a,mid,b) in enumerate(witness):assert mid==a^b and report(a|(b<<8))==1<<i
        if args.emit:emit(t,args.emit,name,witness)
        print(name,'orbit, signed commands, all 65536 reports and all deletions PASS')
    pulses=sum(2*len(z['word'])+1 for z in D['paths'])
    cs=[costs[(x&255) or (x>>8)] for x in AXES]
    resources=sum(cs[z['seed']-1]+2*sum(cs[i-1] for i in z['word']) for z in D['paths'])
    assert (pulses,resources)==(341,1532);print('signed pulses',pulses,'per-pulse fresh resource upper',resources)
if __name__=='__main__':main()
