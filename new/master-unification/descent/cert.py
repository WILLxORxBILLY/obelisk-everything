"""Preserve all propositions. Replace exhaustive testing on four full-injection tables by proofs."""
from pathlib import Path
import sys,subprocess as sp,os,re,hashlib
def adapt(t):
    assert t.count('StandardComplexity')==1
    t=t.replace('import StandardComplexity','set_option maxRecDepth 20000\nset_option maxHeartbeats 20000000')
    if 'namespace Cert_Derived_bank' in t:
        # The emitted labels are literally 0,1,...,255 in every one of these tables.
        t=t.replace('(fibre_iff r_0 q_0).mp (checkFibre_sound rfl)','by intro x y h; exact h')
        t=t.replace('theorem j_2_compile_checked', '''private theorem rident : ∀ i, rec_cm_2 i = i.val := by decide +kernel
private theorem lident : ∀ i, lab_cm_2 i = i.val := by decide +kernel
private theorem fullReuse : Reusable mach_cm_2 rec_cm_2 lab_cm_2 := by
  intro s t a b eq al
  rw [rident, rident] at eq
  rw [lident, lident] at al
  rw [Fin.ext eq, Fin.ext al]
  exact ⟨rfl, rfl⟩
theorem j_2_compile_checked''')
        t=t.replace('⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩','''by
  refine ⟨by decide +kernel, ?_, fullReuse⟩
  intro x y eq
  change rec_cm_2 x = rec_cm_2 y at eq
  rw [rident, rident] at eq
  rw [Fin.ext eq]''')
        t=t.replace(':= checkReusable_sound rfl',':= fullReuse')
        t=t.replace('(by unfold ObeliskUnified.Covers; decide)','''(by
    refine ⟨fun x y h => h, ?_⟩
    have inv : ∀ a x, rstep_5 (rstep_5 x a) a = x := by decide +kernel
    intro a x y
    change rec_cm_2 x = rec_cm_2 y ↔ rec_cm_2 (rstep_5 x a) = rec_cm_2 (rstep_5 y a)
    rw [rident,rident,rident,rident]
    constructor
    · intro h; rw [Fin.ext h]
    · intro h
      have k := congrArg (fun t => rstep_5 t a) (Fin.ext h)
      change rstep_5 (rstep_5 x a) a = rstep_5 (rstep_5 y a) a at k
      rw [inv,inv] at k
      rw [k])''')
    return t
if __name__=='__main__':
    dst=Path(sys.argv[1]).resolve()
    os.environ['LEAN_PATH']=str(dst)
    binary=Path(sys.argv[2]).resolve()
    for m in ['Witness','Local_pair','Literal_words','Derived_bank','PortConcordance']:
        f=dst/(m+'.lean')
        old=sp.run([binary,'certify',dst/(m+'.obl'),f],cwd=dst,capture_output=True)
        if old.returncode:
            assert b'StandardComplexity' in old.stdout+old.stderr,(old.stdout+old.stderr)[:450]
        orig=f.read_text()
        new=adapt(orig)
        assert len(re.findall('^theorem j_',orig,re.M))==len(re.findall('^theorem j_',new,re.M))
        f.write_text(new)
        print(m,'original generator SHA256',hashlib.sha256(orig.encode()).hexdigest(),flush=True)
        check=sp.run(['lean','-j2','-DwarningAsError=true',f],cwd=dst,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
        (dst/(m+'.axioms')).write_text(check.stdout)
        if check.returncode:print(check.stdout[:800]);check.check_returncode()
        assert all('does not depend on any axioms' in v or ('depends on axioms:' in v and
           set(v.split('depends on axioms: [')[1][:-1].split(', '))<={'propext','Quot.sound','Classical.choice'}) for v in check.stdout.splitlines())
        n=orig.count('#print axioms')
        assert len(check.stdout.splitlines())==n
        print('judgments',len(re.findall('^theorem j_',orig,re.M)),'axiom reports',n,'PASS',flush=True)
