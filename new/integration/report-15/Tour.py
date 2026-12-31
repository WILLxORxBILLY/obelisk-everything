"""One rule per installation. The operand itself chooses the next positive actor."""
from native15 import *

def install(i):
    t=installation()[i]
    opts=[[a for a in actors if B(a,t) and split(a)[1]==y] for y in range(1,16)]
    a,b,c=next(z[:3] for z in opts if len(z)>=3)
    assert i!=26 or (a,b,c)==(3,19,67)
    def dual(vals):
        return next(h for h in range(1,256) if [B(h,j) for j in (a,b,c)]==vals)
    h,k=dual([1,0,1]),dual([0,1,1])
    def advance(r):
        v=a^(B(h,r^t)*(a^b))^(B(k,r^t)*(b^c))
        assert q(v) and B(v,r) and receipt(i,v)==receipt(i,a)
        return [r,v,turn(v,r)]
    cube={t^x^y^z for x in [0,a] for y in [0,b] for z in [0,c]}
    assert len(cube)==8 and {advance(x)[2] for x in cube}==cube
    steps=[advance(t)]
    for j in range(5):steps.append(advance(steps[-1][2]))
    assert len({x[0] for x in steps})==6 and steps[-1][-1]==t
    assert [x[1] for x in steps]==[a,b,c]*2
    return dict(site=i,h=h,k=k,word=receipt(i,a),steps=steps)

def source(u):
    assert u['site']==26
    def val(x):return xo(*['p1' if b==128 else 'a'+str(b) for b in axes(x)])
    lines=[Path('Header.txt').read_text().rstrip(),fixed(False)[0][0]]
    h,k=u['h'],u['k']
    a,b,c=[z[1] for z in u['steps'][:3]]
    def bit(m,r,wire):
        expr=diff(val(m),wire)
        for v in route(m,r):expr=tr(val(v),expr)
        return expr
    phases=['t26'];drives=[];taps=[]
    for j in range(6):
        cur=phases[-1]
        d=f'dx{j}';g=f'push{j}';n=f'next{j}';z=f'tap{j}'
        lines.extend([d+' = '+xo(cur,'t26'),
                      g+' = '+xo(val(a),bit(h,a^b,d),bit(k,b^c,d)),
                      n+' = '+tr(g,cur),z+' = '+xo(cur,n)])
        phases.append(n);drives.append(g);taps.append(z)
    terms='\n'.join(lines[2:])
    print('Six steps after calibration, turns and sums',terms.count("turn("),terms.count("other("))
    trials=[(phases[1:],2),(drives,1),(taps,1)]
    names=sum([z for z,k in trials],[])
    values=[x[k] for z,k in trials for x in u['steps']]
    lines+=['case run15 = '+arr(names),'read blanks = '+arr([0]*len(names))]
    for j in range(8):
        lines.append(f'read ex{j} = '+arr(B(1<<j,x) for x in values))
        lines.append(f'prove force(blanks,0,other(compare({val(1<<j)},run15),ex{j}),0)')
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    rows=[install(i) for i in sites]
    save('tours',rows)
    raw=source(rows[25])
    f=Path('Tour.obl')
    if '--write' in sys.argv:f.write_bytes(raw)
    assert f.read_bytes()==raw
    replay(f)
