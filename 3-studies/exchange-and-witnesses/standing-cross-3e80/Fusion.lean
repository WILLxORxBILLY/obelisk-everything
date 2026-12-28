import Port
import Mathlib.SetTheory.Cardinal.NatCard
open Port Native
namespace Fusion
variable {V R : Type} [AddCommGroup V] [Monoid R] (F : Frame V) (p : V → V → R)

-- Fixed elementary menu. Right side of chronological F19 must typecheck.
def Closed (M : V → Prop) : Prop :=
  ∀ a b, M a → M b → M (turn F b a)
theorem promoted {M : V → Prop} (cl : Closed F M) {a b : V}
    (ha : M a) (hb : M b) (e : F.b a b = true) : M (a+b) := by
  simpa [turn,e] using cl a b ha hb

theorem loss {Y : Type} (label : Bool → Y) :
    (∃ d : {y // ∃ x, label x = y} → Bool, ∀ x, d ⟨label x,x,rfl⟩ = x) ↔
      Function.Injective label := by
  rw [Obelisk.recovery_iff_constant_on_fibres label (fun x => x)]
  exact ⟨fun h _ _ e => h _ _ e, fun h _ _ e => h e⟩

theorem reverseUnit [Finite R] {u v : R} (h : u*v=1) : v*u=1 := by
  have inj : Function.Injective (fun x : R => x*u) := by
    intro x y e
    simpa [mul_assoc,h] using congrArg (fun t => t*v) e
  obtain ⟨w,hw⟩ := Finite.surjective_of_injective inj 1
  change w*u = 1 at hw
  have eq : w = v := by calc
    w = w*(u*v) := by rw [h,mul_one]
    _ = v := by rw [← mul_assoc,hw,one_mul]
  exact eq ▸ hw

inductive Reach (x : V) : V → Prop
  | base : Reach x x
  | step {y z} : Reach x y → F.b y z = true → Reach x z

variable (add : ∀ x y, F.s x y = x+y) (two : ∀ x : V, x+x=0)
include add two
theorem witness (a b : V) (e : F.b a b = true) :
    finish F [b,a,b] (a+b) = a+b ∧ finish F [a+b] (a+b) = a+b ∧
    fired F [b,a,b] (a+b) = true ∧ fired F [a+b] (a+b) = false ∧
    effect F p [b,a,b] (a+b) = p (a+b) a * p a (a+b) ∧
    effect F p [a+b] (a+b) = 1 := by
  have d : F.b (a+b) b = true := by rw [F.sym,← add,F.add,F.alt,F.sym b a,e]; rfl
  have r : a+b+b=a := by rw [add_assoc,two,add_zero]
  simp [finish,turn,fired,update,effect,d,e,r,F.alt]

theorem propagate (h : F19 F p) (direct : ∀ u v : R, u*v=1 → v*u=1)
    {x y : V} (seed : Walk F p x x 1) (path : Reach F x y) : Walk F p y y 1 := by
  induction path with
  | base => exact seed
  | @step t z _ e ih =>
    have f : F.b z t = true := by rw [F.sym,e]
    have eq := same F p add two h (.snoc (.edge t z e) t f) ih
    have rev := direct _ _ eq
    exact rev ▸ (Walk.snoc (Walk.edge (F:=F) (p:=p) z t f) z e)

theorem collapseAll (h : F19 F p) (direct : ∀ u v : R, u*v=1 → v*u=1)
    (a b : V) (e : F.b a b = true)
    (fusion : effect F p [b,a,b] (a+b) = effect F p [a+b] (a+b))
    (x : V) (path : Reach F (a+b) x) (u v : List V)
    (eq : finish F u x = finish F v x) : effect F p u x = effect F p v x := by
  obtain ⟨_,_,_,_,l,r⟩ := witness F p add two a b e
  rw [l,r] at fusion
  have d : F.b a (a+b) = true := by rw [← add,F.add,F.alt,e]; rfl
  have f : F.b (a+b) a = true := by rw [F.sym,d]
  have seed : Walk F p (a+b) (a+b) 1 := by
    rw [← fusion]; exact .snoc (.edge _ _ f) _ d
  have atx := propagate F p add two h direct seed path
  have ret (w : List V) (endp : finish F w x = x) : effect F p w x = 1 := by
    have j := splitWord F p add w x
    rw [endp] at j
    split at j
    · exact same F p add two h j atx
    · exact j.2
  by_cases q : finish F v x = x
  · exact (ret u (eq.trans q)).trans (ret v q).symm
  have pos (w : List V) (k : finish F w x = finish F v x) : fired F w x = true := by
    have j := splitWord F p add w x
    split at j
    · assumption
    · exact (q (k.symm.trans j.1)).elim
  exact complete F p add two h x u v eq ((pos u eq).trans (pos v rfl).symm)
theorem finiteFusion [Finite R] (h : F19 F p) (a b : V) (e : F.b a b = true)
    (fusion : effect F p [b,a,b] (a+b) = effect F p [a+b] (a+b))
    (x : V) (path : Reach F (a+b) x) (u v : List V)
    (eq : finish F u x = finish F v x) : effect F p u x = effect F p v x :=
  collapseAll F p add two h (fun _ _ h' => reverseUnit h') a b e fusion x path u v eq

#print axioms finiteFusion
#print axioms promoted

#print axioms loss
#print axioms reverseUnit
#print axioms witness
#print axioms propagate
#print axioms collapseAll
end Fusion
