from pathlib import Path
import re,subprocess as sp,os,sys,tempfile,shutil
here=Path(__file__).resolve().parent
old=here.parents[1]/'blueprint-symbolic/lean'
def generate():
    src=(here.parent/'native/generated/branch.rs').read_text()
    terms=re.findall(r'let (x\d+) = (\w+) ([&^]) (\w+);',src)
    end=re.search(r'\[(x\d+),(x\d+)\]',src)
    assert len(terms)==src.count('let ') and end
    body=['namespace Branch27','def eval (p k c s a : Bool) : Bool × Bool :=']
    body += [f'  let {v} := {l} {op+op} {r}' for v,l,op,r in terms]
    body += ['  ('+end[1]+','+end[2]+')','theorem correct (p k c s a : Bool) :',
        '    eval p k c s a = (((p ^^ k ^^ c) && a), ((p ^^ k ^^ c) && a && s)) := by',
        '  cases p <;> cases k <;> cases c <;> cases s <;> cases a <;> rfl','end Branch27']
    return '\n'.join(body)+'\n'
if __name__=='__main__':
    write='--record' in sys.argv
    if write:(here/'Branch.lean').write_text(generate())
    assert (here/'Branch.lean').read_text()==generate()
    data=[];version=sp.check_output(['lean','--version'],text=True)
    assert '4.36.0' in version
    print(version.strip())
    with tempfile.TemporaryDirectory() as tmp:
        t=Path(tmp)
        for src in ['Streams','Crossing','Relabel','Triple','Imbalance','Residual','Reverse','Branch','Lanes']:
            source=(here if src in ['Branch','Lanes','Residual','Reverse'] else old)/(src+'.lean')
            v=source.read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide|sorryAx)\b',v)
            v=re.sub('^#print axioms .*$', '',v,flags=re.M)
            ns=re.search(r'^namespace (\w+)',v,re.M)[1]
            names=[ns+'.'+a for a in re.findall(r'^theorem (\w+)',v,re.M)]
            assert names
            (t/source.name).write_text(v+'\n'+'\n'.join('#print axioms '+k for k in names)+'\n')
            run=sp.run(['lean','-j2','-s','160000','-o',src+'.olean',source.name],cwd=t,env=dict(os.environ,LEAN_PATH=str(t)),text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
            if run.returncode:sys.exit(run.stdout)
            lines=run.stdout.strip().splitlines()
            if len(lines)!=len(names):sys.exit(run.stdout)
            for name,s in zip(names,lines):
                if s==f"'{name}' does not depend on any axioms":continue
                match=re.fullmatch("'"+re.escape(name)+r"' depends on axioms: \[(.*)\]",s)
                assert match and set(match[1].split(', '))<={'propext','Quot.sound','Classical.choice'},s
            print(src,len(names));data+=lines
    dest=here/'receipts.log'
    if write:dest.write_text('\n'.join(data)+'\n')
    assert dest.read_text().splitlines()==data
    print(len(data),'Lean theorem receipts checked')
