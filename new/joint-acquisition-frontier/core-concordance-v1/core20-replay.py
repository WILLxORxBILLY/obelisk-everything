#!/usr/bin/env python3
"""Core XX exact signed grade replay and native .obl fixture emitter.

No dependencies. Run with --emit DIRECTORY to generate unsigned native
continuation checks in original dictionary syntax. The .obl files check
grade comparisons and collisions, not the supplied physical phase contract.
"""
import argparse
from pathlib import Path
import json
DATA = json.loads(r'''{"E":[22,41,73,134,97,146,148,104],"U":[230,217,185,118,110,157,155,103],"panel":{"A":[102,50,194,67,227,162,15,167],"D":[196,32,90,41,167,168,170,220],"edges":[[0,1],[0,3],[0,4],[0,5],[1,6],[2,0],[2,4],[2,6],[3,1],[4,3],[5,2],[5,4],[6,1],[6,7],[7,2]],"vec":[8294,10598,42854,43110,43570,50370,42946,43714,8259,10723,23202,42914,8207,56335,23207],"chk":[[1,1,1,1,1,1],[1,1,1,1,1,1],[1,1,1,1,1,1],[1,1,1,1,1,1],[1,1,1,1,1,1],[1,1,1,1,0,0],[1,1,1,1,1,1],[1,1,1,1,0,0],[1,1,1,1,0,0],[1,1,1,1,1,1],[1,1,1,1,1,1],[1,1,1,1,0,0],[1,1,1,1,0,0],[1,1,1,1,1,1],[1,1,1,1,1,1]],"del":[15,15,15,15,15,15,15,15,15,15,15,15,15,15,15]},"direct":[{"grade":8294,"word":[13,17,9,14,3,13,17,7,9,6,13,17,5,5],"repair":[5,5],"valid":true},{"grade":10598,"word":[10,17,12,3,14,17,11,9,17,7,6,11,10],"repair":[],"valid":true},{"grade":42854,"word":[11,17,9,3,7,14,16,6,10],"repair":[],"valid":true},{"grade":43110,"word":[10,17,12,3,6,14,16,7,10],"repair":[],"valid":true},{"grade":43570,"word":[10,1,17,12,6,14,16,5,1,1,1],"repair":[1,1],"valid":true},{"grade":50370,"word":[11,17,12,2,7,8,12,17,16,15,1],"repair":[],"valid":true},{"grade":42946,"word":[10,1,17,11,7,14,17,16,8,2,9,3,3],"repair":[3,3],"valid":true},{"grade":43714,"word":[10,1,17,11,14,8,17,7,12,11,17,16,1],"repair":[],"valid":true},{"grade":8259,"word":[13,14,17,13,7,14,2,13,17],"repair":[],"valid":true},{"grade":10723,"word":[13,17,14,8,9,7,17,6,13,2,12,2,13,13],"repair":[13,13],"valid":true},{"grade":23202,"word":[10,17,12,2,6,8,15,13,2,2,2],"repair":[2,2],"valid":true},{"grade":42914,"word":[10,1,17,11,6,14,17,16,8,2,9],"repair":[],"valid":true},{"grade":8207,"word":[10,1,4,17,9,3,14,17,10,9,17],"repair":[],"valid":true},{"grade":56335,"word":[11,1,4,17,12,3,16,15,13],"repair":[],"valid":true},{"grade":23207,"word":[10,17,12,6,8,9,17,1,15,13,3,9,17,2,2],"repair":[2,2],"valid":true}],"bank":[{"grade":102,"pre":[[102,0],[102,0]],"repair":[],"word":[10,17,9,3,6,13,17,7,13,9,17,10],"final":[[102,0],[102,0]],"valid":true},{"grade":50,"pre":[[50,1],[50,1]],"repair":[10,10],"word":[10,17,9,2,5,6,9,17,1,10,10,10],"final":[[50,0],[50,0]],"valid":true},{"grade":194,"pre":[[194,1],[194,1]],"repair":[9,9],"word":[11,17,12,2,7,8,12,17,1,11,9,9],"final":[[194,0],[194,0]],"valid":true},{"grade":67,"pre":[[67,0],[67,0]],"repair":[],"word":[11,17,9,2,7,9,11,17,11,9],"final":[[67,0],[67,0]],"valid":true},{"grade":227,"pre":[[227,1],[227,1]],"repair":[13,13],"word":[13,14,17,13,14,2,8,14,17,7,6,13,13,13],"final":[[227,0],[227,0]],"valid":true},{"grade":162,"pre":[[162,1],[162,1]],"repair":[9,9],"word":[10,17,12,2,6,8,12,17,1,10,9,9],"final":[[162,0],[162,0]],"valid":true},{"grade":15,"pre":[[15,0],[15,0]],"repair":[],"word":[10,1,4,17,9,3,13,17,10,9,17,13],"final":[[15,0],[15,0]],"valid":true},{"grade":167,"pre":[[167,1],[167,1]],"repair":[11,11],"word":[10,17,12,6,8,10,17,3,2,12,11,11],"final":[[167,0],[167,0]],"valid":true},{"grade":50176,"pre":[[50176,0],[50176,0]],"repair":[],"word":[11,17,9,3,7,13,17,16,15,7,13,9,3,1],"final":[[50176,0],[50176,0]],"valid":true},{"grade":8192,"pre":[[8192,0],[8192,0]],"repair":[],"word":[10,1,17,10,14,17],"final":[[8192,0],[8192,0]],"valid":true},{"grade":23040,"pre":[[23040,0],[23040,0]],"repair":[],"word":[10,17,12,2,8,14,17,15,8,14,13,17],"final":[[23040,0],[23040,0]],"valid":true},{"grade":10496,"pre":[[10496,1],[10496,1]],"repair":[17,17],"word":[10,1,17,9,10,12,14,17,17,17],"final":[[10496,0],[10496,0]],"valid":true},{"grade":42752,"pre":[[42752,0],[42752,0]],"repair":[],"word":[11,4,16,17,9,14,17,1,10,4],"final":[[42752,0],[42752,0]],"valid":true},{"grade":43008,"pre":[[43008,0],[43008,0]],"repair":[],"word":[10,4,16,17,12,14,17,1,10,4],"final":[[43008,0],[43008,0]],"valid":true},{"grade":43520,"pre":[[43520,0],[43520,0]],"repair":[],"word":[10,4,16,17,10,14,17,2,12,4,10,17],"final":[[43520,0],[43520,0]],"valid":true},{"grade":56320,"pre":[[56320,0],[56320,0]],"repair":[],"word":[11,17,9,5,7,12,17,1,16,15,13,9,7,5],"final":[[56320,0],[56320,0]],"valid":true}],"deletions":[{"name":"E","w":[[0,41,41],[201,185,112],[198,63,249],[220,44,240],[213,213,0],[0,97,97],[245,245,0],[7,132,131],[244,149,97],[0,246,246],[0,249,249],[13,146,159],[11,120,115],[108,234,134],[108,108,0],[0,159,159]],"allDistinct":65536},{"name":"U","w":[[0,217,217],[201,73,128],[198,63,249],[44,220,240],[37,37,0],[0,110,110],[245,245,0],[8,123,115],[251,149,110],[0,246,246],[0,249,249],[2,157,159],[4,135,131],[108,26,118],[108,108,0],[0,159,159]],"allDistinct":65536}],"orbits":[{"name":"E","n":16,"orbit":120,"maxDepth":8},{"name":"E","n":17,"orbit":65535,"maxDepth":19},{"name":"U","n":16,"orbit":32640,"maxDepth":15},{"name":"U","n":17,"orbit":65535,"maxDepth":17}]}''')
AXES = [1<<i for i in range(16)]+[3]
def parity(v): return v.bit_count()&1
def B(t,a,b): return sum(parity(t[i]&b) for i in range(8) if a>>i&1)&1
def eta(t,a,b): return sum(((b>>i)&1)^parity(t[i]&b&((1<<i)-1)) for i in range(8) if a>>i&1)&1
def q(t,x): return B(t,x&255,x>>8)
def C(t,x,y): return B(t,x&255,y>>8)^B(t,y&255,x>>8)
def e(t,x,y): return eta(t,x&255,y>>8)^eta(t,x>>8,y&255)
def mask(t,a): return sum(C(t,1<<i,a)<<i for i in range(16))
def rank(rows):
    pivots={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k in pivots: v^=pivots[k]
            else:
                pivots[k]=v
                break
    return len(pivots)
def signed(t,word):
    x,sgn=1,0
    for g in word:
        a=AXES[g-1]
        if C(t,a,x):
            y=x^a
            f=1+q(t,a)+q(t,x)-q(t,y)
            assert f%2==0
            sgn^=(f//2&1)^e(t,a,x)
            x=y
    return x,sgn
def orbit(t,number):
    mm=[mask(t,a) for a in AXES[:number]]
    queue=[1]; dist={1:0}
    for x in queue:
        for a,m in zip(AXES,mm):
            if parity(m&x):
                y=x^a
                if y not in dist:
                    dist[y]=dist[x]+1
                    queue.append(y)
    return len(dist),max(dist.values())
def grade_expr(x):
    names=[f'p{i}' for i in range(16) if x>>i&1]
    if not names: return 'other(p0,p0)'
    s=names[0]
    for v in names[1:]: s=f'other({s},{v})'
    return s
def emit(t,name,outdir,rows,witnesses):
    names=[f'p{i}' for i in range(16)]
    add=lambda x,y: f'other({x},{y})'
    lines=['model CoreXX'+name+' { port ['+','.join(names)+']',
           'compare = '+str([[C(t,1<<i,1<<j) for j in range(16)] for i in range(16)])+' }',
           'case bank = ['+','.join(names)+']',
           'read zero = ['+','.join('0' for _ in names)+']',
           'root = '+grade_expr(6)]
    outputs=['root']
    for i,w in enumerate(DATA['direct']):
        expr='p0'
        for g in w['word']: expr=f'turn({grade_expr(AXES[g-1])},{expr})'
        lines.append(f's{i} = {expr}')
        lines.append(f'v{i} = turn(s{i},root)')
        outputs.append(f'v{i}')
        target=w['grade']
        expected=[C(t,target,1<<j) for j in range(16)]
        lines.append(f'read s_expected{i} = ['+','.join(map(str,expected))+']')
        lines.append(f'prove force(zero,0,other(s_expected{i},compare(s{i},bank)),0)')
        expected=[C(t,target^6,1<<j) for j in range(16)]
        lines.append(f'read v_expected{i} = ['+','.join(map(str,expected))+']')
        lines.append(f'prove force(zero,0,other(v_expected{i},compare(v{i},bank)),0)')
    # Actual two-case collision after deleting any one panel query.
    for k,(a,mid,b) in enumerate(witnesses):
        assert mid==a^b
        lines.append(f'case c{k} = ['+grade_expr(0)+','+grade_expr(a|(b<<8))+']')
        for i,n in enumerate(outputs):
            lines.append(f'read r{k}_{i} = compare({n},c{k})')
        kept=','.join(f'r{k}_{i}' for i in range(16) if i!=k)
        lines.append(f'refute covers([{kept}],r{k}_{k})')
        lines.append(f'prove covers([r{k}_{k},{kept}],r{k}_{k})')
    (outdir/f'CoreXX-{name}.obl').write_text('\n'.join(lines)+'\n')
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--emit',type=Path)
    args=ap.parse_args()
    if args.emit: args.emit.mkdir(parents=True,exist_ok=True)
    A=DATA['panel']['A']; D=DATA['panel']['D']; ed=DATA['panel']['edges']
    v=[A[i]|(D[j]<<8) for i,j in ed]; rows=[6]+[x^6 for x in v]
    assert rank(A)==rank(D)==8 and rank(rows)==16
    assert all(rank(rows[:i]+rows[i+1:])==15 for i in range(16))
    for name,table in [('E',DATA['E']),('U',DATA['U'])]:
        for k,expected in [(o['n'],(o['orbit'],o['maxDepth'])) for o in DATA['orbits'] if o['name']==name]:
            got=orbit(table,k); assert got==expected; print(name,k,got)
        for z in DATA['direct']+DATA['bank']:
            assert signed(table,z['word'])==(z['grade'],0)
        for i,j in ed:
            assert B(table,A[i],D[j])==B(table,6,D[j])==1
            assert eta(DATA['E'],A[i],D[j])==eta(DATA['U'],A[i],D[j])
        mm=[mask(table,a) for a in rows]
        report=lambda x:sum(parity(x&m)<<i for i,m in enumerate(mm))
        assert len({report(x) for x in range(65536)})==65536
        witnesses=next(d['w'] for d in DATA['deletions'] if d['name']==name)
        for i,(a,mid,b) in enumerate(witnesses):
            assert mid==a^b and report(a|(b<<8))==1<<i
        if args.emit: emit(table,name,args.emit,rows,witnesses)
        print(name,'all 65536 reports, all signed commands, all 16 deletion controls PASS')
    total=sum(2*len(z['word'])+1 for z in DATA['direct'])
    assert total==361
    print('signed pulse receipt', total)
if __name__=='__main__': main()

