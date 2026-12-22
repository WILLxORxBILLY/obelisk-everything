import Obelisk.Recovery
import Cross
import Reconstruction
namespace OrderTrace
open Reconstruction
open Cross (Rec)
variable {V : Type} [DecidableEq V] {G : Graph V}
def seq (e f : Move G) := turn (turn G.edge e) f
def legal (e f : Move G) := Fires (turn G.edge e) f
def out (e f : Move G) (b : Bool) := if b then seq e f else seq f e
theorem test {Z : Type} (r : Bool → Z) : Rec r id ↔ r true ≠ r false := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have d : true = false := h _ _ e
    contradiction
  · intro h i j eq
    cases i <;> cases j
    · rfl
    · exact False.elim (h eq.symm)
    · exact False.elim (h eq)
    · rfl

theorem passive (e f : Move G) (h : e.dst ≠ f.src) (k : f.dst ≠ e.src) :
    seq e f = seq f e := by
  have commute : ∀ a b c : Bool, xor (xor a b) c = xor (xor a c) b := by decide
  have d := distinct e
  have g := distinct f
  funext x y
  unfold seq turn
  by_cases z : x = y
  · simp [z]
  have S := G.symm e.src f.src
  have T : ∀ a b c d : Bool, xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by decide
  have L := G.loop e.src
  have M := G.loop f.src
  have xorB : ∀ u v : Bool, xor u v = ((u && !v) || (!u && v)) := by decide
  simp only [xorB]
  grind (splits := 30)

theorem chain (e f : Move G) (h : e.dst = f.src) (k : f.dst ≠ e.src)
    (ok : legal e f) :
    seq e f f.src f.dst = true ∧ seq f e f.src f.dst = false := by
  have t := distinct f
  have d := distinct e
  have a := e.ok
  have b := f.ok
  have l := G.loop f.src
  unfold legal Fires turn at ok
  unfold seq turn
  rw [h] at a d ok ⊢
  simp [t,k.symm,l,b] at ok ⊢
  have sym := G.symm f.src e.src
  grind

def outside (e : Move G) := ∃ x, x ≠ e.src ∧ x ≠ e.dst ∧
  (G.edge e.src x = true ∨ G.edge e.dst x = true)
theorem backPair (e f : Move G) (h : e.dst = f.src) (k : f.dst = e.src) :
    seq e f ≠ seq f e ↔ outside e := by
  have d := distinct e
  have L := G.loop e.src
  have M := G.loop e.dst
  have xorB : ∀ u v : Bool, xor u v = ((u && !v) || (!u && v)) := by decide
  constructor
  · intro neq
    apply Classical.byContradiction
    intro no
    apply neq
    funext x y
    have hx : x ≠ e.src → x ≠ e.dst → ¬(G.edge e.src x = true ∨ G.edge e.dst x = true) :=
      fun i j b => no ⟨x,i,j,b⟩
    have hy : y ≠ e.src → y ≠ e.dst → ¬(G.edge e.src y = true ∨ G.edge e.dst y = true) :=
      fun i j b => no ⟨y,i,j,b⟩
    unfold seq turn
    simp only [xorB]
    grind (splits := 30)
  · rintro ⟨x,i,j,p⟩ eq
    have l := congrFun (congrFun eq e.src) x
    have m := congrFun (congrFun eq e.dst) x
    unfold seq turn at l m
    simp only [xorB] at l m
    grind (splits := 30)

theorem classification (e f : Move G) (a : legal e f) (b : legal f e) :
    Rec (out e f) id ↔
    (e.dst = f.src ∧ f.dst ≠ e.src) ∨ (f.dst = e.src ∧ e.dst ≠ f.src) ∨
    (e.dst = f.src ∧ f.dst = e.src ∧ outside e) := by
  rw [test]
  change seq e f ≠ seq f e ↔ _
  by_cases h : e.dst = f.src
  · by_cases k : f.dst = e.src
    · rw [backPair e f h k]
      simp [h,k]
    · have c := chain e f h k a
      have z : seq e f ≠ seq f e := fun eq => by rw [eq,c.2] at c; contradiction
      exact iff_of_true z (.inl ⟨h,k⟩)
  · by_cases k : f.dst = e.src
    · have c := chain f e k h b
      have z : seq e f ≠ seq f e := fun eq => by
        have d := c.2
        rw [eq,c.1] at d
        contradiction
      exact iff_of_true z (.inr (.inl ⟨k,h⟩))
    · simp [passive e f h k,h,k]

theorem reverseTurn (r : Rel V) (diag : ∀ i, r i i = false) (e : Move G) :
    turn (turn r e) e = r := by
  have d := distinct e
  funext x y
  have xx := diag x
  have l := diag e.src
  have xorB : ∀ u v : Bool, xor u v = ((u && !v) || (!u && v)) := by decide
  unfold turn
  simp only [xorB]
  grind (splits := 22)

theorem survives (r : Rel V) (diag : ∀ i, r i i = false) (e : Move G) : Fires (turn r e) e ↔ Fires r e := by
  simp [Fires,turn,distinct e,diag]

theorem undoBoth (e f : Move G) (ok : legal e f) :
    Fires (seq e f) f ∧ Fires (turn (seq e f) f) e ∧
    turn (turn (seq e f) f) e = G.edge := by
  have l : ∀ x, turn G.edge e x x = false := fun x => by simp [turn]
  unfold seq
  rw [survives _ l,reverseTurn _ l,survives _ G.loop,reverseTurn _ G.loop]
  exact ⟨ok,e.ok,rfl⟩

theorem detectable {Q Y : Type} (p : Q → Bool → Y) :
    Rec (fun w q => p q w) id ↔ ∃ q, p q true ≠ p q false := by
  classical
  rw [test]
  constructor
  · intro n
    apply Classical.byContradiction
    intro h
    exact n (funext fun q => Classical.byContradiction fun d => h ⟨q,d⟩)
  · rintro ⟨q,n⟩ e
    exact n (congrFun e q)

theorem repair {Y Z : Type} (r : Bool → Y) (h : ¬Rec r id) (z : Bool → Z) :
    Rec (fun w => (r w,z w)) id ↔ z true ≠ z false := by
  rw [test] at h ⊢
  have eq := Classical.byContradiction h
  simp [eq]

namespace Four
abbrev N := Fin 4
def g : Graph N where
  edge i j := decide (i ≠ j ∧ (i ≠ 2 ∧ j ≠ 2 ∨ i = 1 ∨ j = 1))
  symm := by decide +kernel
  loop := by decide +kernel
def ab : Move g := ⟨0,1,rfl⟩
def bc : Move g := ⟨1,2,rfl⟩
def π (i : N) : N := if i = 1 then 3 else if i = 3 then 1 else i
def readB (w : Bool) := out ab bc w 1 2
theorem moves : legal ab bc ∧ legal bc ab ∧
    turn g.edge ab 1 3 ≠ g.edge 1 3 ∧ turn g.edge bc 0 2 ≠ g.edge 0 2 ∧
    seq ab bc 0 2 ≠ turn g.edge ab 0 2 ∧
    seq bc ab 1 2 ≠ turn g.edge bc 1 2 ∧
    readB true = true ∧ readB false = false := by unfold legal Fires; decide +kernel
theorem iso : (∀ i, π (π i) = i) ∧ π 0 = 0 ∧ π 2 = 2 ∧
    ∀ i j, seq ab bc i j = seq bc ab (π i) (π j) := by decide +kernel

theorem anonymous {Y : Type} (p : Rel N → Y)
    (sym : ∀ r, p (fun i j => r (π i) (π j)) = p r) :
    ¬Rec (fun w => p (out ab bc w)) id ∧
    Rec (fun w => (p (out ab bc w),readB w)) id := by
  have eq : seq ab bc = (fun i j => seq bc ab (π i) (π j)) :=
    funext fun i => funext fun j => iso.2.2.2 i j
  have h : ¬Rec (fun w => p (out ab bc w)) id := by
    rw [test]
    intro n
    exact n ((congrArg p eq).trans (sym _))
  exact ⟨h,(repair _ h readB).mpr (by decide +kernel)⟩
end Four
#print axioms test
#print axioms passive
#print axioms chain
#print axioms backPair
#print axioms classification
#print axioms reverseTurn
#print axioms survives
#print axioms undoBoth
#print axioms detectable
#print axioms repair
#print axioms Four.moves
#print axioms Four.iso
#print axioms Four.anonymous
end OrderTrace

namespace OrderTrace.Four
open Cross (Rec)
open Reconstruction
def mid (w : Bool) := if w then turn g.edge ab else turn g.edge bc
def hasTwo (r : Rel N) : Prop := ∃ i j : N, i ≠ j ∧ r 2 i = true ∧ r 2 j = true
theorem middle : ¬hasTwo (mid true) ∧ hasTwo (mid false) ∧
    hasTwo (out ab bc true) ∧ hasTwo (out ab bc false) := by
  unfold hasTwo
  decide +kernel
theorem twoInvariant (r : Rel N) (p : N → N) (inv : ∀ i, p (p i) = i) (fix : p 2 = 2) :
    hasTwo (fun i j => r (p i) (p j)) ↔ hasTwo r := by
  have inj : Function.Injective p := fun i j e =>
    (inv i).symm.trans ((congrArg p e).trans (inv j))
  constructor
  · rintro ⟨i,j,n,h,k⟩
    exact ⟨p i,p j,fun d => n (inj d),by simpa [fix] using h,by simpa [fix] using k⟩
  · rintro ⟨i,j,n,h,k⟩
    exact ⟨p i,p j,fun d => n (inj d),by simp [fix,inv,h],by simp [fix,inv,k]⟩
theorem during : Rec (fun w => hasTwo (mid w)) id := by
  rw [test]
  intro eq
  exact middle.1 (eq.mpr middle.2.1)
#print axioms middle
#print axioms twoInvariant
#print axioms during
end OrderTrace.Four
