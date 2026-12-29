"""Generate the native finite domains. All turn and comparison evaluations use .obl."""
from itertools import permutations

def profile(i):
    return "".join(k for n,k in enumerate("abcd") if i & (1<<n)) or 'o'

def shared(name,chain=False):
    compare='[[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]' if chain else '[[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]'
    lines=[f'model {name} {{','  port [a,b,c,d]',f'  compare = {compare}','}','o = other(a,a)']
    for i in range(1,16):
        k=profile(i)
        if len(k)>1:lines.append(f'{k} = other({k[:-1]},{k[-1]})')
    return lines

def domain(name,items):
    return 'case '+name+' = ['+','.join(items)+']'

def turn(x,word):
    for letter in word:
        x=f'turn({letter},{x})'
    return x

def moves(lines,suffix,order,lifts):
    keys=[profile(i) for i in lifts]
    lines.append(domain('lifts'+suffix,keys))
    lines.append(domain('change'+suffix,[f'other({x},{turn(x,order)})' for x in keys]))
    for k in 'abcd':
        lines.append(f'read {k.upper()}{suffix} = compare({k},lifts{suffix})')
        lines.append(f'read V{k.upper()}{suffix} = compare({k},change{suffix})')

def inside_out(lines,n):
    for i in range(1,16):
        passed='prove' if i<2**n else 'refute'
        lines.append(f'{passed} covers(displacement,compare({profile(i)},liftsF))')

def lift():
    lines=['# Two turns in chronological order a,b. The independent c,d plane stays fixed.',
           '# Align all sixteen input lifts by the displaced value 0,a,b,a+b.',
           '# F and G denote the two opposite words. No inverse displacement is chosen.']
    lines+=shared('Lift')
    moves(lines,'F','ab',[j+i for j in [0,4,8,12] for i in [0,3,1,2]])
    moves(lines,'G','ba',[j+i for j in [0,4,8,12] for i in [0,2,3,1]])
    lines.extend(['read zero = other(AF,AF)',
                  'read displacement = [VAF,VBF,VCF,VDF]',
                  'prove perp([AF,BF,CF,DF])','prove perp([AG,BG,CG,DG])',
                  'prove perp([VAF,VBF,CF,DF])',
                  'prove force(zero,0,VCF,0)','prove force(zero,0,VDF,0)',
                  'prove force(zero,0,VCG,0)','prove force(zero,0,VDG,0)',
                  'prove force(zero,0,other(VAF,VAG),0)',
                  'prove force(zero,0,other(VBF,VBG),0)',
                  '# The two orders split the comparison. AF = s_F(a,v), AG = s_G(a,v).',
                  'prove force(zero,0,other(other(AF,AG),VAF),0)',
                  'prove force(zero,0,other(other(BF,BG),VBF),0)',
                  'prove force(VAF,1,other(AF,AG),1)',
                  'prove force(VBF,1,other(BF,BG),1)',
                  '# X = VBF, Y = VAF are the coefficients of the displacement.',
                  'prove force(zero,0,other(AF,VBF),0)',
                  'prove force(zero,0,other(BF,other(VAF,VBF)),0)',
                  'prove covers([AF,BF],displacement)',
                  'prove covers(displacement,[AF,BF,AG,BG])',
                  'refute covers(displacement,[AF,BF,CF,DF])',
                  '# Test all fifteen nonzero probes. Exactly a,b,a+b descend.'])
    inside_out(lines,2)
    return '\n'.join(lines)+'\n'

def chain():
    lines=['# The comparison graph is a-b-c-d. Fire a,b,c in this order.',
           '# The displacement plane generalizes to a three-dimensional space.',
           '# Its restricted comparison has radical a+c.']
    lines+=shared('ChainOrder',True)
    moves(lines,'F','abc',list(range(16)))
    lines.extend(['read zero = other(AF,AF)',
                  'read displacement = [VAF,VBF,VCF,VDF]',
                  '# Coordinates of the net displacement X a + Y b + Z c',
                  'read X = other(VBF,VDF)','read Y = VAF','read Z = VDF',
                  'prove perp([AF,BF,CF,DF])',
                  'prove force(zero,0,other(VAF,VCF),0)',
                  'prove perp([X,Y,Z,DF])',
                  'prove covers(displacement,[X,Y,Z])',
                  'prove covers([X,Y,Z],displacement)',
                  '# Recover the chronological comparisons. Each row has a diagonal 1.',
                  '# AF = X, BF = X+Y and CF = Y+Z give a before b and b before c.',
                  'prove force(zero,0,other(AF,X),0)',
                  'prove force(zero,0,other(BF,other(X,Y)),0)',
                  'prove force(zero,0,other(CF,other(Y,Z)),0)',
                  'prove covers(displacement,[AF,BF,CF])',
                  'prove covers([AF,BF,CF],displacement)',
                  '# A nonzero displacement a+c has no internal comparison witness.',
                  '# Probe d sees its c-coordinate. The order form retains its row.',
                  'refute covers([VAF,VBF,VCF],Z)',
                  'refute covers([VAF,VBF,VCF],[AF,BF,CF])',
                  'prove covers([VAF,VBF,VCF],compare(ac,liftsF))',
                  'read radicalHit = change(X,change(other(Y,Z),Z))',
                  'prove force(radicalHit,1,change(AF,change(BF,CF)),1)',
                  'prove force(radicalHit,1,other(VAF,other(VBF,VCF)),0)',
                  'prove force(radicalHit,1,DF,"free")',
                  'prove covers([VAF,VBF,VCF,VDF],compare(ac,liftsF))',
                  '# Test all fifteen nonzero probes. Exactly span(a,b,c) descends.'])
    inside_out(lines,3)
    perms=[''.join(w) for w in permutations('abc')]
    lines.extend(['', '# A separate six-case domain. Each actor occurs once.',
                  '# Chronological orders '+', '.join(perms)+'.',
                  '# The next three lists label the given permutations.'])
    for x,y in ['ab','bc','ac']:
        label=','.join(str(int(w.index(x)<w.index(y))) for w in perms)
        lines.append(f'read before{x.upper()}{y.upper()} = [{label}]')
    for x in 'abcd':
        lines.append(domain('out'+x.upper(),[turn(x,w) for w in perms]))
    lines.extend(['read bitB = compare(b,outA)','read bitD = compare(d,outA)',
                  'read blank = other(bitB,bitB)',
                  'prove force(blank,0,other(bitD,beforeBC),0)',
                  'prove force(blank,0,other(other(bitB,bitD),beforeAB),0)',
                  'read directions = [beforeAB,beforeBC]',
                  'read probePair = [bitB,bitD]'])
    full=','.join(f'compare({k},out{x})' for x in 'ABCD' for k in 'abcd')
    lines.extend([f'read fullmap = [{full}]',
                  'prove covers(probePair,fullmap)',
                  'prove covers(directions,fullmap)',
                  'prove covers(fullmap,directions)',
                  'refute covers(bitB,fullmap)',
                  'refute covers(bitD,fullmap)',
                  'refute covers(fullmap,beforeAC)',
                  'prove force(change(beforeAB,beforeBC),1,beforeAC,1)',
                  'prove force(change(beforeAB,other(beforeBC,beforeAB)),1,beforeAC,"free")',
                  'prove force(change(beforeBC,other(beforeBC,beforeAB)),1,beforeAC,"free")'])
    return '\n'.join(lines)+'\n'

def render():
    return {'Lift.obl':lift(),'ChainOrder.obl':chain()}

if __name__=='__main__':
    from pathlib import Path
    for k,v in render().items():Path(k).write_text(v)
