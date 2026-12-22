import Boundary

namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P Q V : Type} {H : Op P} {K : Op Q}

theorem restricted_law (h : Axiom H) (i : Q → P) (inj : Function.Injective i)
    (eval : ∀ a b c, i (s K a b c) = s H (i a) (i b) (i c)) : Axiom K := by
  intro a b c r t u v p q x y z ab ac rt uv
  dsimp only
  intro hp hq
  have carry {w} (k : sample K a b (s K r t) (s K u v) w) :
      sample H (i a) (i b) (s H (i r) (i t)) (s H (i u) (i v)) (i w) := by
    rcases k with rfl|⟨wa,j,ja,jb,rfl⟩
    · exact .inl rfl
    exact .inr ⟨inj.ne wa,i j,inj.ne ja,inj.ne jb,by simp only [eval]⟩
  have f : i (pull K a b p z) = pull H (i a) (i b) (i p) (i z) := by
    by_cases e : p = b <;> simp only [pull,inj.eq_iff,e,ite_true,ite_false,eval]
  have g : i (push K a b q z) = push H (i a) (i b) (i q) (i z) := by
    by_cases e : q = b <;> simp only [push,inj.eq_iff,e,ite_true,ite_false,eval]
  have main := h (i a) (i b) (i c) (i r) (i t) (i u) (i v) (i p) (i q) (i x) (i y) (i z)
    (inj.ne ab) (inj.ne ac) (by simpa only [inj.eq_iff]) (by simpa only [inj.eq_iff])
    (carry hp) (carry hq)
  rw [← inj.eq_iff]
  simp only [eval,f,g,main,inj.eq_iff]

def ends (x : Act H) : Finset P :=
  let a := choose x.property
  let b := choose (choose_spec x.property)
  {a,b}

theorem endpoints (h : Axiom H) (m : Room P) (x : Act H) (p : P) :
    p ∈ ends x ↔ x.val p = p := by
  unfold ends
  dsimp only
  obtain ⟨ne,eq⟩ := choose_spec (choose_spec x.property)
  rw [congrFun eq p,((axiom_iff H).mp h).fixed m _ _ ne]
  simp

def joinAt (e : V ≃ Act H) (p q : P) : Finset V :=
  if d : p ≠ q then {e.symm (pair H d)} else ∅

def batch (e : V ≃ Act H) (x y : V) : Finset V :=
  (ends (e y)).biUnion fun q =>
    (joinAt e q ((e x).val q)) ∪ ((ends (e x)).biUnion fun p => joinAt e p q)

def Closed (e : V ≃ Act H) (W : Set V) :=
  ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ batch e x y, z ∈ W

def seen (e : V ≃ Act H) (W : Set V) (p : P) :=
  ∃ x : W, (e x.val).val p = p

section
variable (h : Axiom H) (m : Room P) {e : V ≃ Act H} {W : Set V} (cl : Closed e W)
include h m cl
theorem joined {a b : P} (ab : a ≠ b) (ha : seen e W a) (hb : seen e W b) :
    e.symm (pair H ab) ∈ W := by
  obtain ⟨x,xa⟩ := ha
  obtain ⟨y,yb⟩ := hb
  exact cl _ x.property _ y.property _ (Finset.mem_biUnion.mpr
    ⟨b,(endpoints h m _ _).mpr yb,Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨a,(endpoints h m _ _).mpr xa,by simp [joinAt,ab]⟩)⟩)

theorem moves (x : W) {p : P} (a : seen e W p) : seen e W ((e x.val).val p) := by
  by_cases d : p = (e x.val).val p
  · rwa [← d]
  obtain ⟨y,yp⟩ := a
  have mem := cl _ x.property _ y.property (e.symm (pair H d)) (Finset.mem_biUnion.mpr
    ⟨p,(endpoints h m _ _).mpr yp,Finset.mem_union_left _ (by simp [joinAt,d])⟩)
  exact ⟨⟨_,mem⟩,by dsimp only; rw [e.apply_symm_apply,fixed h m]; exact .inr rfl⟩

theorem closed_s {a b c : P} (ha : seen e W a) (hb : seen e W b) (hc : seen e W c) :
    seen e W (s H a b c) := by
  by_cases ab : a = b
  · simpa only [ab,Obelisk.One.diag,id_eq] using hc
  have z := moves h m cl ⟨_,joined h m cl ab ha hb⟩ hc
  dsimp only at z
  rwa [e.apply_symm_apply] at z

abbrev Small (e : V ≃ Act H) (W : Set V) := {p // seen e W p}
def subOp (h : Axiom H) (m : Room P) (cl : Closed e W) : Op (Small e W) :=
  fun a b c => ⟨_,closed_s h m cl a.property b.property c.property⟩

theorem sub_eval (a b c : Small e W) :
    (s (subOp h m cl) a b c).val = s H a.val b.val c.val := by
  by_cases ab : a = b
  · simp [ab]
  rw [s,ite_eq_right ab]
  rfl

theorem sub_law : Axiom (subOp h m cl) :=
  restricted_law h Subtype.val Subtype.val_injective (sub_eval h m cl)

end
end
end Blind
-- AUDIT
#print axioms Blind.restricted_law
#print axioms Blind.endpoints
#print axioms Blind.joined
#print axioms Blind.moves
#print axioms Blind.closed_s
#print axioms Blind.sub_eval
#print axioms Blind.sub_law
