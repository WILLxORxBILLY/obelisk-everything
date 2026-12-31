"""Generate checks on actual profile expressions without accessing final answers as inputs."""
import json
from pathlib import Path
from synth import axes,B,turn,run
cases=json.loads(Path('data.json').read_text())
def model(d):
    row=lambda xs:'['+','.join(xs)+']'
    return ['model R {','port '+row([f'p{i}' for i in axes(d)]),
        'compare = '+row([row([str(B(i,j)) for i in axes(d)]) for j in axes(d)]),'}',
        'p0 = other(p1,p1)']
def binary(x):
    if x==0 or x&(x-1)==0:return f'p{x}'
    a=x&-x
    return f'other(p{a},{binary(x-a)})'
def expression(x,w):
    for a in w:x=f'turn({binary(a)},{x})'
    return x
def vector(lines,label,terms):
    lines.append(f'case {label} = ['+','.join(terms)+']')
def check(lines,r,u,v,t=True):
    lines.append(('prove' if t else 'refute')+f' force({r},0,other({u},{v}),0)')
def obs(x,label):return f'compare({binary(x)},{label})'
def emit(c,name):
    n,U,W,A,M=(c[k] for k in ['n','U','W','A','machine'])
    k,m=M['k'],M['m']
    lines=model(n+m)
    lines.append('# Low k wires retained by reading only comparisons supported on this independent block.')
    inputs=[binary(x) for x in range(1<<n)]
    vector(lines,'src',inputs)
    vector(lines,'loaded',[expression(x,M['load']) for x in inputs])
    lines.append('read blank = compare(p0,src)')
    D=M['decoder']
    for a,b in zip(W,D):check(lines,'blank',obs(a,'src'),obs(b,'loaded'))
    check(lines,'blank',obs(W[0],'src'),obs(D[-1],'loaded'),False)
    # The following exhaustive live test has only physical carrier inputs, including off-image points.
    vector(lines,'live',[binary(x) for x in range(1<<k)])
    for a in A:
        g=M['commands'][str(a)]
        vector(lines,f'z{a}',[expression(binary(x),g+g[::-1]) for x in range(1<<k)])
        lines.append('read empty'+str(a)+' = compare(p0,live)')
        for j in axes(k):check(lines,f'empty{a}',obs(j,'live'),obs(j,f'z{a}'))
        # An end-to-end measurement on loaded inputs validates every successor bit.
        vector(lines,f't{a}',[expression(x,M['load']+g) for x in inputs])
        vector(lines,f'r{a}',[expression(x,[a]) for x in inputs])
        for w,d in zip(W,D):check(lines,'blank',obs(w,f'r{a}'),obs(d,f't{a}'))
    Path(name+'.obl').write_text('\n'.join(lines)+'\n')
emit(cases[3],'Separate')
emit(cases[2],'Guard')
lines=model(4)
for q,labels in enumerate([[2,6],[turn(2,1),turn(6,1)],[run(x,[1,5]) for x in [2,6]]]):
    assert labels==[[2,6],[3,7],[6,2]][q]
    vector(lines,'stage'+str(q),[expression(binary(x),[1,5][:q]) for x in [2,6]])
lines.append('read nil = compare(p0,stage0)')
for i in [1,2,5]:check(lines,'nil',obs(i,'stage0'),obs(i,'stage2'))
check(lines,'nil',obs(2,'stage0'),obs(2,'stage1'),False)
check(lines,'nil',obs(8,'stage0'),obs(8,'stage2'),False)
lines.append('refute covers(compare(p1,stage2),compare(p8,stage2))')
Path('Loop.obl').write_text('\n'.join(lines)+'\n')
