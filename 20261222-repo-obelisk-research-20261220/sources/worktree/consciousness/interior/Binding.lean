import Notice
set_option autoImplicit false
noncomputable section
namespace Interior.Binding
open Interior.Notice Interior.Revision Interior.Mutual

variable {H M R : Type}
theorem associated (read : H → R) (model : H → M) (pred : M → F) (actual : H → F)
    (hm : Recovers read model) :
    Recovers read (fun h => (model h,discrepancy (pred (model h)) (actual h))) ↔
      Recovers read (fun h => (model h,actual h)) := by
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp hm
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres,Recovers,
    Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k u v h
    have e := congrArg Prod.snd (k u v h)
    change pred (model u) + actual u = pred (model v) + actual v at e
    rw [eq u v h] at e
    exact Prod.ext (eq u v h) (add_left_cancel e)
  · intro k u v h
    have e : actual u = actual v := congrArg Prod.snd (k u v h)
    rw [eq u v h,e]

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)
def track (q y : V) : Nat → V
  | 0 => turn B y q
  | n+1 => turn B q (track q y n)

include alt in
theorem remembered (m q y : V) (silent : B m q = 0) (blind : B m y = 0) (n : Nat) :
    B (track B q y n) q = discrepancy (B m q) (B y q) ∧
    B m (track B q y n) = 0 := by
  induction n with
  | zero =>
    rw [track,(sense B alt q y).1,discrepancy,silent,zero_add]
    simp only [turn,map_add (B m),map_smul,silent,blind,smul_zero,add_zero,and_self]
  | succ n ih =>
    rw [track,same_probe B alt]
    refine ⟨ih.1,?_⟩
    unfold turn
    rw [map_add (B m),map_smul,silent,smul_zero,add_zero,ih.2]

include alt in
theorem moves (q y : V) (hit : B y q = 1) (n : Nat) :
    track B q y (n+1) = track B q y n + q ∧
    track B q y (n+2) = track B q y n ∧
    track B q y (n+1) ≠ track B q y n := by
  have e (k : Nat) : B (track B q y k) q = 1 := by
    induction k with
    | zero => rw [track,(sense B alt q y).1,hit]
    | succ k ih => rw [track,same_probe B alt,ih]
  have f (k : Nat) : track B q y (k+1) = track B q y k + q := by
    rw [track,turn,e,one_smul]
  have h : q ≠ 0 := by
    intro z
    rw [z,map_zero] at hit
    exact zero_ne_one hit
  refine ⟨f n,?_,?_⟩
  · rw [f (n+1),f n,add_assoc,twice,add_zero]
  · rw [f n]
    exact fun eq => h (add_left_cancel (eq.trans (add_zero _).symm))

-- All probe errors form the response of a unique charge if probes separate.
theorem delta (m y r : V) :
    discrepancy (B m r) (B y r) = B (m+y) r := by
  rw [map_add B,LinearMap.add_apply,discrepancy]

theorem forced (sep : ∀ u v, (∀ r, B u r = B v r) → u=v)
    (m y d : V) (h : ∀ r, B d r = discrepancy (B m r) (B y r)) :
    d = m+y := sep _ _ fun r => (h r).trans (delta B m y r)

-- Two sources and two update counts give the same raw terminal state.
include alt in
theorem merge (q y : V) (hit : B y q = 1) :
    B (y+q) q = 1 ∧ track B q (y+q) 0 = track B q y 1 := by
  have h : B (y+q) q = 1 := by rw [map_add B,LinearMap.add_apply,alt,hit,add_zero]
  refine ⟨h,?_⟩
  rw [(moves B alt q y hit 0).1,track,track,turn,turn,
    sym B alt q (y+q),h,sym B alt q y,hit,one_smul,one_smul,add_assoc]

abbrev Positive (q : V) := {y : V // B y q = 1}
abbrev Past (q : V) := Positive B q × Nat
def endState (q : V) (h : Past B q) := track B q h.1.val h.2
def target (m q r : V) (h : Past B q) := B (m+h.1.val) r

include alt in
theorem boundary (m q r : V) (y : Positive B q) :
    Recovers (endState B q) (target B m q r) ↔ B q r = 0 := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k
    obtain ⟨pos,e⟩ := merge B alt q y.val y.property
    have t := k (⟨y.val+q,pos⟩,0) (y,1) e
    change B (m+(y.val+q)) r = B (m+y.val) r at t
    rw [← add_assoc,map_add B,LinearMap.add_apply] at t
    exact add_left_cancel (t.trans (add_zero _).symm)
  · intro silent
    have inv (z : Positive B q) (n : Nat) : B (track B q z.val n) r = B z.val r := by
      induction n with
      | zero =>
        rw [track,turn,sym B alt q z.val,z.property,one_smul,map_add B,
          LinearMap.add_apply,silent,zero_add]
      | succ n ih =>
        rw [(moves B alt q z.val z.property n).1,map_add B,LinearMap.add_apply,
          silent,add_zero,ih]
    intro u v e
    change track B q u.1.val u.2 = track B q v.1.val v.2 at e
    have p := (inv u.1 u.2).symm.trans ((congrArg (fun z => B z r) e).trans (inv v.1 v.2))
    simp only [target,map_add B,LinearMap.add_apply,p]

#print axioms associated
#print axioms remembered
#print axioms moves
#print axioms forced
#print axioms merge
#print axioms boundary
end Interior.Binding

namespace Interior.Binding
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)
def phase : Nat → F
  | 0 => 1
  | n+1 => phase n+1

include alt in
theorem form (q : V) (y : Positive B q) (n : Nat) :
    track B q y.val n = y.val + phase n • q := by
  induction n with
  | zero => rw [track,turn,Mutual.sym B alt q y.val,y.property,phase,one_smul,one_smul,add_comm]
  | succ n ih =>
    rw [(moves B alt q y.val y.property n).1,ih,phase,add_smul,one_smul,add_assoc]

def allErrors (m q : V) (h : Past B q) (r : V) := target B m q r h
include alt in
theorem phase_min (m q : V) (y : Positive B q) {M : Type} [Fintype M] :
    (∃ save : Past B q → M, Recovers (fun h => (endState B q h,save h))
      (allErrors B m q)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,k⟩
    obtain ⟨pos,e⟩ := merge B alt q y.val y.property
    have ne : save (⟨y.val+q,pos⟩,0) ≠ save (y,1) := by
      intro h
      have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k
        (⟨y.val+q,pos⟩,0) (y,1) (Prod.ext e h)
      have t := congrFun eq y.val
      change B (m+(y.val+q)) y.val = B (m+y.val) y.val at t
      rw [← add_assoc,map_add B,LinearMap.add_apply,Mutual.sym B alt q y.val,y.property] at t
      exact one_ne_zero (add_left_cancel (t.trans (add_zero _).symm))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using h)
    refine ⟨fun w => f (phase w.2),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
    intro u v e
    have k : phase u.2 = phase v.2 := f.injective (congrArg Prod.snd e)
    have p := congrArg Prod.fst e
    change track B q u.1.val u.2 = track B q v.1.val v.2 at p
    rw [form B alt q u.1,form B alt q v.1,k] at p
    have l := add_right_cancel p
    funext r
    simp only [allErrors,target,l]
#print axioms form
#print axioms phase_min
end Interior.Binding
