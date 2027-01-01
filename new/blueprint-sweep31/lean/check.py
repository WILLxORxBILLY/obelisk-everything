"""Build exact Lean circuits from the compiler. Require Lean 4.36.0 on PATH."""
from pathlib import Path
import os, sys, hashlib, subprocess, re
HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True
sys.path.insert(0,str(HERE.parent/'compiler'))
import sweep as c
from strict import Strict
sys.path.insert(0,str(HERE.parent/'four'))
from pitch import Compact

def render():
    lines=[]
    def prove(name,seq,ini,res):
        assert all(w in (2,4) and 0<=l and 0<=m and 0<=b and m&b==b for l,w,m,b in seq)
        body=',\n   '.join('⟨%d, %d, %d, %d⟩'%tuple(row) for row in seq)
        lines.append(f"""def {name} : List Op :=
  [{body}]

theorem {name}_exact : ∀ x y : Bool,
    play {name} ({ini}) = {res} := by decide +kernel
#print axioms {name}_exact
""")
    A='pair 1 4 x y';B='pair 1 3 x y';C='pair 1 2 x y'
    for name,ops,src,dst,k,mask in [
            ('slide',c.MOVE,A,B,56,45),('dock',c.DOCK,B,C,23,53),
            ('cx',c.CN,C,'pair 1 2 x (xor x y)',25,25)]:
        prove(name,ops,src,f'[{dst} ^^^ {k}]')
        prove(name+'Back',c.backward(ops,mask),dst+' ^^^ '+str(k),f'[{src}]')
    for key,ans in [('right','x (xor x y)'),('left','(xor x y) y'),('swap','y x'),('order',None)]:
        t=c.Line(2);t.adjacent(0,key)
        dst=f'[pair 2 5 {ans} ^^^ {t.offset}]' if ans else f'(if (!x && y) then [] else [{t.offset}])'
        prove('joint'+key.title(),t.ops,'pair 2 5 x y',dst)
    for tag,kind in [('strict',Strict),('compact',Compact)]:
        for key,ans in [('right','x (xor x y)'),('left','(xor x y) y'),('swap','y x'),('order',None)]:
            t=kind(2);t.adjacent(0,key)
            i,j=t.loc(0),t.loc(1)
            assert all(w==4 for a,w,m,b in t.ops)
            dst=f'[pair {i} {j} {ans} ^^^ {t.offset}]' if ans else f'(if (!x && y) then [] else [{t.offset}])'
            prove(tag+key.title(),t.ops,f'pair {i} {j} x y',dst)
    t=Compact(4);t.adjacent(1,'swap')
    prove('compactInner',t.ops,'pair 8 11 x y ^^^ pair 5 14 q r',f'[pair 8 11 y x ^^^ pair 5 14 q r ^^^ {t.offset}]')
    lines[-1]=lines[-1].replace('∀ x y : Bool','∀ x y q r : Bool')
    return (HERE/'Templates.in').read_text().replace('-- INSERT','\n'.join(lines))

if __name__=='__main__':
    assert __debug__
    update=sys.argv[1:]==["--record"]
    assert update or len(sys.argv)==1
    raw=render().encode()
    lean=HERE/'Exact.lean'
    if update:lean.write_bytes(raw)
    assert lean.read_bytes()==raw
    exe=os.environ.get('LEAN','lean')
    log=subprocess.check_output([exe,'-DwarningAsError=true',lean.name],cwd=HERE,text=True)
    names=re.findall(r'^theorem (\w+)',raw.decode(),re.M)
    rows=log.strip().splitlines()
    assert len(names)==len(rows)==34
    for name in names:
        key=f"'Fresh.{name}'"
        relevant=[s for s in rows if s.startswith(key+' ')]
        assert len(relevant)==1
        if relevant[0]==key+' does not depend on any axioms':continue
        match=re.fullmatch(re.escape(key)+r' depends on axioms: \[(.+)\]',relevant[0])
        assert match and set(match[1].split(', '))<={'propext','Quot.sound'}
    receipt='Exact.lean '+hashlib.sha256(raw).hexdigest()+'\n'+log
    file=HERE/'receipts.log'
    if update:file.write_text(receipt)
    assert file.read_text()==receipt
    print('Lean 34 kernel checks, nineteen local history counts, nine composition/translation lemmas, six gate results, dependencies verified')

