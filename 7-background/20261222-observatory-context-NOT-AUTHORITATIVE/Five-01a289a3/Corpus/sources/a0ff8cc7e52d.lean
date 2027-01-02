import Cost

/-! A name-symmetric sixteen-state witness. Each question undoes
itself. No independent auxiliary machine can carry the surplus. -/
namespace Physical.Twist
open ChangeQuestion Return
set_option autoImplicit false

abbrev T := P × P
def origin : T := (none,none)
def machine : Machine Q T where
  answer i t := N.answer i t.1
  step i t := (N.step i t.1, if N.answer i t.1 then N.step i t.2 else t.2)

theorem path (t : T) (u : Word) : (go machine t u).1 = go N t.1 u := by
  induction u generalizing t with
  | nil => rfl
  | cons i w ih => exact ih _

theorem indistinguishable : Exact machine origin := fun u i =>
  congrArg (N.answer i) (path origin u)

theorem self_inverse : invol machine := by
  unfold invol
  simp only [Prod.forall,Option.forall]
  decide +kernel

def rename (f : Q → Q) (t : T) : T := (t.1.map f,t.2.map f)

theorem symmetry (a b : Q) (i : Q) (t : T) :
    let f := Charge.swap a b
    machine.answer (f i) (rename f t) = machine.answer i t ∧
    machine.step (f i) (rename f t) = rename f (machine.step i t) := by
  dsimp only [machine,rename]
  rw [Sharp.native_sym.answer, Sharp.native_sym.step, Sharp.native_sym.step]
  split <;> exact ⟨rfl,rfl⟩

def loop : P → Word
  | none => []
  | some i => [first i,first (first i),first i,first (first i)]

theorem home : ∀ x : P, go machine origin (loop x) = (none,x) := by
  simp only [Option.forall]; decide +kernel

theorem full : live machine origin := by
  rintro ⟨p,x⟩
  refine ⟨loop x ++ rep p,?_⟩
  rw [Return.append,home]
  cases p <;> rfl

theorem twist : go machine origin [0,1] ≠ go machine origin [1,0] ∧
    state [0,1] = state [1,0] := by decide +kernel

theorem extra : ¬ small machine origin := by
  intro h
  obtain ⟨p,e⟩ := h (loop (some 0))
  rw [home] at e
  cases p <;> cases e

set_option maxHeartbeats 2000000 in
theorem central : ∀ (x : P) (i : Q) (t : T),
    go machine (machine.step i t) (loop x) = machine.step i (go machine t (loop x)) := by
  simp only [Prod.forall,Option.forall]
  decide +kernel

theorem commute (x : P) (u : Word) (t : T) :
    go machine (go machine t u) (loop x) = go machine (go machine t (loop x)) u := by
  induction u generalizing t with
  | nil => rfl
  | cons i w ih => rw [go,ih,central]; rfl

variable {A : Type} (h : T → A)
def autonomous := ∀ s t, h s = h t → ∀ i, h (machine.step i s) = h (machine.step i t)
def independent := ∀ p x, ∃ y, h (p,x) = h (none,y)

theorem stable (a : autonomous h) {s t : T} (e : h s = h t) (u : Word) :
    h (go machine s u) = h (go machine t u) := by
  induction u generalizing s t with
  | nil => exact e
  | cons i w ih => exact ih (a s t e i)

theorem blind (a : autonomous h) (r : independent h) (i j : Q) :
    h (go machine origin [i,j]) = h (go machine origin [j,i]) := by
  obtain ⟨x,ex⟩ := r (some i) none
  obtain ⟨y,ey⟩ := r (some j) none
  rw [← home] at ex ey
  change h (machine.step i origin) = _ at ex
  change h (machine.step j origin) = _ at ey
  change h (machine.step j (machine.step i origin)) = h (machine.step i (machine.step j origin))
  rw [a _ _ ex j,a _ _ ey i,← central,← central,
    stable h a ey (loop x),stable h a ex (loop y),commute]

theorem no_product (a : autonomous h) (r : independent h) :
    ¬ Function.Injective (fun t : T => (t.1,h t)) := by
  intro inj
  exact twist.1 (inj (Prod.ext ((path origin [0,1]).trans (twist.2.trans (path origin [1,0]).symm)) (blind h a r 0 1)))

end Physical.Twist
#print axioms Physical.Twist.indistinguishable
#print axioms Physical.Twist.self_inverse
#print axioms Physical.Twist.symmetry
#print axioms Physical.Twist.full
#print axioms Physical.Twist.twist
#print axioms Physical.Twist.extra
#print axioms Physical.Twist.central
#print axioms Physical.Twist.commute
#print axioms Physical.Twist.blind
#print axioms Physical.Twist.no_product
