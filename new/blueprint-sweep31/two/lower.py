"""Render each constructive helper transfer and run literal, native, Rust and Lean controls."""
import os,sys,subprocess as sp
from pathlib import Path
from pins import pulses,product
here=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
import tools25 as a
def embed(i,b,rs):
    return [rs[j>>(1-i)&1] if j>>i&1==b else 0 for j in range(4)]
def sample():
    for i,b in product(range(2),repeat=2):
        for (j,p),(c,ops) in pulses(i,b).items():
            yield embed(i,b,[1,2]),ops,embed(j,c,p)
def lean(write):
    file=here/'lean/Pins.lean'
    code="""import Std
namespace Pins
abbrev V := Nat × Nat × Nat × Nat
def next (s : V) (k : Nat) : V :=
  let (a,b,c,d) := s
  match k with
  | 0 => (a,0,c,0)
  | 1 => (0,b,0,d)
  | 2 => (a,b,0,0)
  | 3 => (0,0,c,d)
  | _ => (a ^^^ b ^^^ d, b ^^^ a ^^^ c, c ^^^ d ^^^ b, d ^^^ c ^^^ a)
"""
    for j,(v,ops,w) in enumerate(sample()):
        seq=[4 if op=='D' else 2*i+b[0] for op,i,*b in ops]
        code+=f'theorem p{j} : List.foldl next {tuple(v)} {seq} = {tuple(w)} := by decide +kernel\n#print axioms p{j}\n'
    code+='end Pins\n'
    if write:file.write_text(code)
    assert file.read_text()==code
    log=sp.check_output(['lean','-DwarningAsError=true',str(file)],text=True)
    assert len(log.splitlines())==48 and all('does not depend on any axioms' in line or line.endswith('[propext]') for line in log.splitlines()),log[:220]
    print('Lean 48 pulse matrices',a.digest(code.encode()))
def rust(exe,v,ops,w):
    for s,z in enumerate(v):
        if not z:continue
        for f in range(4):
            text='2\n'+''.join('0 2 0 0\n' if k=='D' else f'0 0 {1<<i:x} {((b[0]^(s>>i&1))<<i):x}\n' for k,i,*b in ops)
            text+=f'0 0 3 {f^s:x}\n'
            ans=sp.check_output([exe],input=text,text=True)
            assert (int(ans.split()[-1])&1)==bool(z&w[f])
def main(exe):
    lean('--write' in sys.argv)
    lines=a.model('E')+['read r0 = [0,0,0,0]','read r1 = [0,1,0,1]','read r2 = [0,0,1,1]','read r3 = other(r1,r2)']
    expected=[];out=[];total=0
    for t,(v,ops,w) in enumerate(sample()):
        rust(exe,v,ops,w)
        y=[f'r{i}' for i in v]
        for u,(k,i,*b) in enumerate(ops):
            if k=='T':y=[x if j>>i&1==b[0] else 'r0' for j,x in enumerate(y)]
            else:
                names=[f'd{t}x{u}y{j}' for j in range(4)]
                for j,n in enumerate(names):
                    lines.append(f'read {n} = other(other({y[j]},{y[j^1]}),{y[j^3]})')
                    total+=2
                y=names
        out+=y;expected+=w
    s=next(o for o,z in zip(out,expected) if z==3)
    lines+=['terminal = '+a.arr(out),f'prove covers([r1,r2],{s})',f'refute covers(r1,{s})',f'refute covers(r2,{s})']
    r=a.lang('Pins','\n'.join(lines))
    assert r['terminal']==[[(z&b).bit_count()%2 for b in range(4)] for z in expected]
    a.save('evidence/pins.json',a.native)
    print('Rust 384 pinned counts including zero bins')
    print('Native 48 transfers, 4 parity inputs each, 192 terminal wires,',total+1,'other, 0 change, 3 reversed judgments')
if __name__=='__main__':main(sys.argv[1])

