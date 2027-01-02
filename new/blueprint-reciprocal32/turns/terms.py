"""Regenerate Lean input and native role words from the transfer searches."""
import os,sys,subprocess,json,hashlib,tempfile
from pathlib import Path
from itertools import permutations
from live import *
from rail import predicate,toffoli
here=Path(__file__).resolve().parent
def keep(f,text):
    f=here/f
    if '--write' in sys.argv:f.write_text(text)
    assert f.read_text()==text, f
    return f
def examples():
    yield 'direct',predicate(0,1,2),lambda a,b,c:(a,b,c^(a&b))
    yield 'chain',predicate(0,1,2,True),lambda a,b,c:(a,b,c^(a&b))
    w=[(1 if a==3 else 0 if a==2 else a,t-2) for a,t in reciprocal_gate(3,2)]
    yield 'recip',w,lambda a,b,c:(a,b^a,c)
def shape(bank):
    roots=chart_roots(bank)
    def line(v):
        return all(pair(a,b)==int(abs(i-j)==1) for i,a in enumerate(v) for j,b in enumerate(v))
    n=sum(line(row) for row in permutations(roots,4))
    print(bank,'ordered raw P4 count',n)
    assert (n>0)==(bank=='E')
    q=[roots[i] for i in path()]
    if bank=='U':
        q[-1]=turn(roots[5],roots[7]);assert q[-1]==160
        for k in range(256):
            assert turn(q[-1],k)==turn(roots[5],turn(roots[7],turn(roots[5],k)))
    assert line(q)
    chart={}
    for k in range(16):
        key=sum(1<<j for i,j in enumerate(path()) if k>>i&1)
        value=0
        for i,x in enumerate(q):
            if k>>i&1:value^=x
        chart[key]=value
    assert len(set(chart.values()))==16
    for a,b in product(chart,repeat=2):
        assert chart[turn(a,b)]==turn(chart[a],chart[b])
    return [sum(pair(a,b)<<j for j,b in enumerate(roots)) for a in roots]
def native(bank):
    rows=shape(bank)
    lines=['model Path {','port [p0,p1,p2,p3,p4,p5,p6,p7]','compare = '+str(rows),'}']
    actual=[];expected=[];widths=[];k=0
    for name,w,fn in examples():
        seq=list(unfold(bank,w));widths.append(len(seq))
        for bits in product((0,1),repeat=3):
            start=['p%d'%b for b in bits];reg=list(start)
            for word,goal in [(seq,fn(*bits)),(seq[::-1],bits)]:
                for a,t in word:
                    x=('p%d'%(-1-a)) if a<0 else reg[a]
                    z=f'z{k}';k+=1
                    lines.append(f'{z} = turn({x},{reg[t]})')
                    reg[t]=z
                for s,b in zip(reg,goal):
                    actual.extend(f'compare(p{i},{s})' for i in range(8))
                    expected.extend(str((rows[b]>>i)&1) for i in range(8))
    lines+=['read out = ['+','.join(actual)+']','read want = ['+','.join(expected)+']','read diff = other(out,want)','read zero = other(want,want)','prove force(zero,0,diff,0)','refute covers(zero,out)']
    keep('Path'+bank+'.obl','\n'.join(lines)+'\n')
    for flip in (-1,-2,0):
        src=lines[:]
        if flip<0:
            s,t=src[flip].split(' ',1)
            src[flip]=('prove' if s=='refute' else 'refute')+' '+t
        with tempfile.TemporaryDirectory() as tmp:
            f=Path(tmp)/'probe.obl';f.write_text('\n'.join(src)+'\n')
            p=subprocess.run([os.environ['OBL'],'run',f],capture_output=True)
            assert p.returncode==(2 if flip else 0),(p.returncode,p.stderr[:200],p.stdout[:100])
            r=json.loads(p.stdout)['payload']['result'];v=r['values']
            assert v['out']==v['want'] and not any(v['diff'])
            assert [j['index'] for j in r['judgments'] if not j['satisfied']]==([flip+2] if flip else [])
    print(bank,'native turns per gate',widths,'full calls',k,'observations',len(actual),'flips',2)
def lean():
    p="""import Std
namespace Carrier
set_option maxRecDepth 4000
set_option maxHeartbeats 1800000
abbrev V := Bool × Bool × Bool × Bool
def f (a b : V) : V :=
  let (x,y,h,j) := a
  let (u,v,p,q) := b
  if ((x && (v ^^ p)) ^^ (y && (u ^^ q)) ^^ (h && u) ^^ (j && v))
  then (x ^^ u,y ^^ v,h ^^ p,j ^^ q) else b
def data (x : Bool) : V := (!x,x,false,false)
def leaf (x : Bool) : V := (false,false,!x,x)
def v3 (x : Fin 3) : V := (x.val != 1,x.val != 0,false,false)
theorem rankTwo : ∀ x y : Fin 3, f (v3 x) (v3 y) = v3 ⟨(6-x.val-y.val)%3,by omega⟩ := by decide +kernel
#print axioms rankTwo
"""
    for name,w,_ in examples():
        goal='(data x, data (x ^^ y), data z)' if name=='recip' else '(data x, data y, data (z ^^ (x && y)))'
        p+=f'def {name} (x y z : Bool) : V × V × V :=\n'
        regs=['data x','data y','data z']
        for k,(a,t) in enumerate(w):
            act={-1:'data false',-2:'data true',-3:'leaf false',-6:'leaf true'}[a] if a<0 else regs[a]
            p+=f'  let c{k} := f ({act}) ({regs[t]})\n'
            regs[t]=f'c{k}'
        p+='  ('+', '.join(regs)+')\n'
        p+=f'theorem {name}OK : ∀ x y z : Bool, {name} x y z = {goal} := by decide +kernel\n#print axioms {name}OK\n'
    p+="""
def modPow : Nat → Nat → Nat → Nat → Nat
| 0,_,_,_ => 1
| k+1,b,e,m => ((if e%2==1 then b else 1) * modPow k (b*b%m) (e/2) m)%m
def ok (b m k : Nat) := modPow 12 b ((m-1)/k) m != 1
def trials (p : Nat) := ((List.range 41).all fun i => p%(i+2)!=0)
theorem orders :
  trials 101 && trials 1747 &&
  [2,3].all (fun b => (modPow 12 b 100 101 == 1) &&
                       (modPow 12 b 1746 1747 == 1) &&
                       [2,5].all (ok b 101) &&
                       [2,3,97].all (ok b 1747)) := by decide +kernel
#print axioms orders
end Carrier
"""
    file=keep('Pulse.lean',p)
    q=subprocess.run(['lean','-DwarningAsError=true',file.name],cwd=here,text=True,capture_output=True)
    assert q.returncode==0,(q.stdout[:800],q.stderr[:500])
    assert 'sorryAx' not in q.stdout
    print(q.stdout.strip())
if __name__=='__main__':
    lean();native('E');native('U')
