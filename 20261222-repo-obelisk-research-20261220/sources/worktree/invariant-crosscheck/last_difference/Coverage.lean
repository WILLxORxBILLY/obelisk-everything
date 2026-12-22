import Samples
import Network
namespace LastDifference
open Obelisk.One Classical
noncomputable section
variable {P I : Type} {H : Op P} {p a b : P} {L R : I → I}

def install (e : ℤ → I) (w : World H p) (i : I) :=
  if k : ∃ z, e z = i then w.val k.choose else p

theorem inserted (e : ℤ → I) (inj : Function.Injective e) (w : World H p) (z : ℤ) :
    install e w (e z) = w.val z := by
  have k : ∃ l, e l = e z := ⟨z,rfl⟩
  simp only [install,dite_eq_left k,inj k.choose_spec]

theorem realizes (h : Axiom H) (symm : Mutual L R) {e : ℤ → I}
    (inj : Function.Injective e) (path : Track (via L R) e)
    (w : World H p) (i : I) : run H L R (install e w) i = p := by
  by_cases k : ∃ z, e z = i
  · obtain ⟨z,rfl⟩ := k
    rw [onPath h (path z),inserted _ inj,inserted _ inj,inserted _ inj]
    exact w.property z
  have off (j : I) (v : touches L R i j) : install e w j = p := by
    have bad : ¬ ∃ z, e z = j := by
      rintro ⟨z,rfl⟩
      have q := symm _ _ v
      apply k
      rcases path z with ⟨l,g⟩|⟨g,l⟩ <;> rcases q with q|q
      · exact ⟨_,l.symm.trans q⟩
      · exact ⟨_,g.symm.trans q⟩
      · exact ⟨_,l.symm.trans q⟩
      · exact ⟨_,g.symm.trans q⟩
    simp [install,bad]
  rw [run,off (L i) (.inl rfl),off (R i) (.inr rfl)]
  simp [install,k]

abbrev Fibre (H : Op P) (L R : I → I) (p : P) := {x : I → P // ∀ i, run H L R x i = p}
def see (S : I → Prop) (x : Fibre H L R p) := (p,fun i : {v // S v} => x.val i.val)
def covers (L R : I → I) (S : I → Prop) :=
  ∀ e : ℤ → I, Function.Injective e → Track (via L R) e → TwoSites (S ∘ e)

theorem restore (h : Axiom H) (m : Room P) (symm : Mutual L R)
    {S : I → Prop} (cover : covers L R S) :
    Function.Injective (see (H := H) (L := L) (R := R) (p := p) S) := by
  intro x y eq
  have atPoint (w v : Fibre H L R p) (readEq : see S w = see S v) (i : I)
      (nz : p ≠ w.val i) : w.val i = v.val i := by
    obtain ⟨e,e0,t,inj,g⟩ := necessity h m symm w.property nz
    have two := cover e (fun _ _ q => inj (congrArg w.val q)) t
    let r : World H p := ⟨_,g⟩
    let u : World H p := ⟨v.val ∘ e,fun z =>
      (onPath h (x := v.val) (t z)).symm.trans (v.property _)⟩
    have pair : readAt (S ∘ e) r = readAt (S ∘ e) u := by
      refine Prod.ext rfl ?_
      funext z
      exact congrFun (congrArg Prod.snd readEq) ⟨e z.val,z.property⟩
    have k := enough h m two pair
    have same : w.val (e 0) = v.val (e 0) := congrArg (fun l : World H p => l.val 0) k
    exact e0 ▸ same
  apply Subtype.ext
  funext i
  by_cases a : p = x.val i
  · by_cases b : p = y.val i
    · exact a.symm.trans b
    exact (atPoint y x eq.symm i b).symm
  exact atPoint x y eq i a

theorem everyComponent (h : Axiom H) (symm : Mutual L R) (pa : p ≠ a) (pb : p ≠ b)
    (ab : a ≠ b) (S : I → Prop) :
    Encounter.Rec (see (H := H) (L := L) (R := R) (p := p) S) Subtype.val ↔ covers L R S := by
  rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun c _ _ q => congrArg Subtype.val (restore h (of_triple pa pb ab) symm c q)⟩
  intro decoder e inj t
  by_contra few
  obtain ⟨w,v,k,d,_,_⟩ := collision h pa pb ab few
  let row (r : World H p) : Fibre H L R p := ⟨_,realizes h symm inj t r⟩
  have same : see S (row w) = see S (row v) := by
    refine Prod.ext rfl ?_
    funext j
    change install e w j.val = install e v j.val
    by_cases z : ∃ n, e n = j.val
    · obtain ⟨n,zn⟩ := z
      rw [← zn,inserted _ inj,inserted _ inj]
      exact congrFun (congrArg Prod.snd k) ⟨n,show S (e n) by rw [zn]; exact j.property⟩
    simp [install,z]
  have de := decoder (row w) (row v) same
  apply d
  apply congrArg motion
  apply Subtype.ext
  funext j
  exact (inserted e inj w j).symm.trans ((congrFun de (e j)).trans (inserted e inj v j))

#print axioms inserted
#print axioms realizes
#print axioms restore
#print axioms everyComponent
end
end LastDifference
