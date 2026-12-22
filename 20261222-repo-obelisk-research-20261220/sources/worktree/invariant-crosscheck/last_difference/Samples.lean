import Shared

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p a b : P}

abbrev World (H : Op P) (p : P) := {r : ℤ → P // Uniform H p r}
def motion (w : World H p) := edge H p w.val 0
def readAt (sites : ℤ → Prop) (w : World H p) := (p,fun i : {j // sites j} => w.val i.val)
def TwoSites (sites : ℤ → Prop) := ∃ i j, sites i ∧ sites j ∧ i < j

theorem propagate (h : Axiom H) (m : Room P) (w : World H p) (i : ℤ) :
    s H p (w.val i) (w.val (i-1)) = w.val (i+1) := by
  by_cases k : p ≠ w.val i
  · exact (localStep h m k (w.property i)).2.2.2.2.2
  have e := (dichotomy h m w.property).resolve_right (fun f => k (f.1 i))
  rw [e,e,e,diag,id_eq]

theorem determines (h : Axiom H) (m : Room P) {w v : World H p} {i : ℤ}
    (x : w.val i = v.val i) (y : w.val (i+1) = v.val (i+1)) : w = v := by
  have step (k : ℤ) (e : w.val k = v.val k ∧ w.val (k+1) = v.val (k+1)) :
      (w.val (k-1) = v.val (k-1) ∧ w.val (k-1+1) = v.val (k-1+1)) ∧
      (w.val (k+1) = v.val (k+1) ∧ w.val (k+1+1) = v.val (k+1+1)) := by
    have back (u : World H p) : s H p (u.val k) (u.val (k+1)) = u.val (k-1) := by
      rw [← propagate h m u k,((axiom_iff H).mp h).twice]
    rw [sub_add_cancel,← back w,← back v,← propagate h m w (k+1),← propagate h m v (k+1),
      add_sub_cancel_right,e.1,e.2]
    exact ⟨⟨rfl,rfl⟩,rfl,rfl⟩
  apply Subtype.ext
  funext j
  exact (spread (fun k => w.val k = v.val k ∧ w.val (k+1) = v.val (k+1))
    step (i := i) ⟨x,y⟩ j).1

theorem missingNeighbor (h : Axiom H) (m : Room P) (w : World H p)
    {i j : ℤ} (lt : i < j) :
    divide H p (w.val i) (w.val j) (j-i).toNat = w.val (i+1) := by
  rcases dichotomy h m w.property with allp|⟨n,_⟩
  · rw [allp,allp,allp]
    have all (n : ℕ) : ray H p p p n = p := by
      induction n using Nat.twoStepInduction with
      | zero => rfl
      | one => rfl
      | more n i j => simp [ray,i,j]
    simp [divide,all]
  have e := along h m w.property n i (j-i).toNat
  rw [show i + ((j-i).toNat:ℤ) = j by omega] at e
  rw [e]
  exact decodeStride h (n i) (n (i+1)) (localStep h m (n i) (w.property i)).2.2.2.1 (by omega)

theorem enough (h : Axiom H) (m : Room P) {sites : ℤ → Prop} (two : TwoSites sites) :
    Function.Injective (readAt (H := H) (p := p) sites) := by
  obtain ⟨i,j,si,sj,lt⟩ := two
  intro w v e
  have eq := congrArg Prod.snd e
  have x : w.val i = v.val i := congrFun eq ⟨i,si⟩
  have y : w.val j = v.val j := congrFun eq ⟨j,sj⟩
  apply determines h m x
  rw [← missingNeighbor h m w lt,← missingNeighbor h m v lt,x,y]

theorem seed (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (i : ℤ) :
    ∃ w : World H p, w.val i = a ∧ motion w a = b ∧ (∀ j, p ≠ w.val j) := by
  obtain ⟨r,u,x,y⟩ := through h pa pb ab
  let t := fun j : ℤ => r (j-i)
  have e : Uniform H p t := by
    intro j
    change s H (r (j-1-i)) (r (j+1-i)) (r (j-i)) = p
    rw [show j-1-i=j-i-1 by omega,show j+1-i=j-i+1 by omega]
    exact u (j-i)
  have pos : t i = a := by simp [t,x]
  have nxt : t (i+1) = b := by rw [show t (i+1) = r 1 by simp [t],y]
  have m := of_triple pa pb ab
  have z := away h m e (z := i) (by rw [pos];exact pa)
  refine ⟨⟨t,e⟩,pos,?_,z⟩
  change edge H p t 0 a = b
  rw [← pos, (translation h m e z 0).1,nxt]

theorem collision (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {sites : ℤ → Prop} (few : ¬ TwoSites sites) :
    ∃ w v : World H p, readAt sites w = readAt sites v ∧ motion w ≠ motion v ∧
      (∀ j, p ≠ w.val j) ∧ (∀ j, p ≠ v.val j) := by
  have single : ∃ i, ∀ j, sites j → j = i := by
    by_cases ex : ∃ i, sites i
    · obtain ⟨i,si⟩ := ex
      refine ⟨i,fun j sj => ?_⟩
      have l : ¬ i < j := fun k => few ⟨_,_,si,sj,k⟩
      have r : ¬ j < i := fun k => few ⟨_,_,sj,si,k⟩
      omega
    exact ⟨0,fun j sj => (ex ⟨j,sj⟩).elim⟩
  obtain ⟨i,atSite⟩ := single
  obtain ⟨w,u,q,l⟩ := seed h pa pb ab i
  obtain ⟨cp,ca,cb,_⟩ := h.fourth p a b pa pb ab
  obtain ⟨v,t,g,r⟩ := seed h pa cp.symm ca.symm i
  refine ⟨w,v,Prod.ext rfl ?_,fun e => cb (g.symm.trans ((congrFun e a).symm.trans q)),l,r⟩
  funext j
  change w.val j.val = v.val j.val
  rw [atSite _ j.property,u,t]

theorem exactRepair (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    (sites : ℤ → Prop) :
    (Encounter.Rec (readAt (H := H) (p := p) sites) motion ↔ TwoSites sites) ∧
    (Encounter.Rec (readAt (H := H) (p := p) sites) Subtype.val ↔ TwoSites sites) := by
  simp only [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres]
  have unique := enough (p := p) (sites := sites) h (of_triple pa pb ab)
  constructor
  · refine ⟨fun f => ?_,fun g w v e => congrArg motion (unique g e)⟩
    by_contra few
    obtain ⟨w,v,same,ne,_⟩ := collision h pa pb ab few
    exact ne (f w v same)
  · refine ⟨fun f => ?_,fun g w v e => congrArg Subtype.val (unique g e)⟩
    by_contra few
    obtain ⟨w,v,same,ne,_⟩ := collision h pa pb ab few
    exact ne (congrArg motion (Subtype.ext (f w v same)))

#print axioms propagate
#print axioms determines
#print axioms missingNeighbor
#print axioms enough
#print axioms seed
#print axioms collision
#print axioms exactRepair
end
end LastDifference
