"""Independent adapted replay. Does not supply PanelEntropy or alter any archived file."""
import argparse, os, re, tempfile, subprocess, sys
from pathlib import Path
sys.dont_write_bytecode = True
import replay

# Inclusive, one-based lines of StandardComplexity.lean, concatenated unedited.
spans=[(46,49),(52,77),(82,88),(93,520),(1536,1669),(1671,1675),(1687,1689)]
def generate():
    q=(replay.here/'prerequisite/Perp.lean').read_text().splitlines(True)[7]
    assert q.strip()=='abbrev Question (X : Type) := X → Bool'
    v=(replay.src/'StandardComplexity.lean').read_text().splitlines(True)
    return '''-- Adapted Std-only excerpt. Local predicate notation, no imported panel theorems.
import Std
namespace Perp
'''+q+'''end Perp
open Perp
-- Direct expansion of the historical two-line orth predicate, with Nat for ℕ.
def Asymptotic.orth {X : Type} (b : Question X) (d : Nat → X × X) : Prop :=
  ∃ N, ∀ n ≥ N, b (d n).1 = b (d n).2
theorem List.replicate_add {α : Type} (m n : Nat) (x : α) :
    List.replicate (m+n) x = List.replicate m x ++ List.replicate n x := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.succ_add, List.replicate_succ, List.replicate_succ, ih, List.cons_append]
def Set (α : Type) := α → Prop
instance {α : Type} : Membership α (Set α) := ⟨fun s x => s x⟩
instance {α : Type} : HasSubset (Set α) := ⟨fun s t => ∀ ⦃x⦄, x ∈ s → x ∈ t⟩
macro "{" x:ident " | " p:term "}" : term => `(fun $x => $p)
''' + ''.join(''.join(v[i-1:j]) for i,j in spans)+'end ObeliskStandardComplexity\n'

def main():
    if not __debug__:raise RuntimeError('Enable Python assertions')
    cli=argparse.ArgumentParser()
    cli.add_argument('--stdout',action='store_true',help='Print the adapted excerpt instead of checking it')
    o=cli.parse_args()
    if o.stdout:
        print(generate(),end='')
        return
    replay.audit()
    with tempfile.TemporaryDirectory() as d:
        Path(d,'Excerpt.lean').write_text(generate())
        lean=os.environ.get('LEAN','lean')
        run=subprocess.run([lean,'-j2','-s','160000','Excerpt.lean'],cwd=d,env=dict(os.environ,LEAN_PATH=d),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        print(run.stdout,end='')
        run.check_returncode()
        assert 'sorryAx' not in run.stdout
        def messages(s):
            return {k:replay.norm(v) for k,v in re.findall(r"'([^']+)' depends on axioms: (\[[^\]]*\])",s)}
        old=messages((replay.here/'StandardComplexity.log').read_text())
        fresh=messages(run.stdout)
        assert len(fresh)==8 and fresh.keys()<=old.keys()
        print('Adapted excerpt. Identical axiom lists',sum(old[k]==v for k,v in fresh.items()),'of',len(fresh))
        for k,v in fresh.items():
            if old[k]!=v: print('Changed for',k,'archived',old[k],'adapted',v)

if __name__=='__main__':main()
