import Answers
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace Single
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

-- A finite family of existing production words, branching only on the
-- readings already seen. This only quantifies over possible experiments.
inductive Test (n : Nat) where
  | stop
  | ask (actor : Bool → P n) (next : Bool → Test n)

def tape (p : P n) : Test n → P n → List Bool
  | .stop, x => [B p x]
  | .ask r next, x => B p x :: tape p (next (B p x)) (F (r (B p x)) x)

def fixed : List (P n) → Test n
  | [] => .stop
  | r::w => .ask (fun _ => r) (fun _ => fixed w)

def separates (X : P n → Prop) (readings : P n → List Bool) :=
  ∀ x, X x → ∀ y, X y → readings x = readings y → x = y

-- Every assignment of bits on the candidates is the restriction of
-- a comparison. For finite X this is full row rank over the binary field.
def free (X : P n → Prop) :=
  ∀ f : P n → Bool, ∃ r, ∀ x, X x → B r x = f x

-- On a set where p reads one, complementing a linear question uses p.
def flip (p r : P n) (b : Bool) := if b then p +ₒ r else r

theorem flip_read {p x : P n} (e : B p x = true) (r : P n) (b : Bool) :
    B (flip p r b) x = xor b (B r x) := by
  cases b <;> simp [flip,Routing.add,e]

-- Until the first miss, all targets have undergone the same translation.
-- A miss can occur on at most one surviving input in a successful test.
theorem necessary (p : P n) (t : Test n) (X : P n → Prop)
    (positive : ∀ x, X x → B p x = true)
    (z : P n) (sep : separates X (fun x => tape D p t (z +ₒ x))) :
    free D X := by
  induction t generalizing z X with
  | stop =>
    have uniq : ∀ x, X x → ∀ y, X y → x = y := by
      intro x a y b
      exact sep x a y b (by simp only [tape,Routing.addR,positive x a,positive y b])
    intro f
    by_cases h : ∃ x, X x ∧ f x = true
    · obtain ⟨x,e,w⟩ := h
      exact ⟨p,fun y k => (positive y k).trans (by rw [uniq y k x e,w])⟩
    · refine ⟨p +ₒ p,fun x a => ?_⟩
      have e : f x = false := Bool.eq_false_iff.mpr (fun b => h ⟨x,a,b⟩)
      simp [Routing.add,e]
  | ask r next ih =>
    let c := xor (B p z) true
    let a := r c
    let hit := fun x => B a (z +ₒ x)
    let Y := fun x => X x ∧ hit x = true
    have top (x) (e : X x) : B p (z +ₒ x) = c := by rw [Routing.addR,positive x e]
    have step (x) (e : X x) :
        tape D p (.ask r next) (z +ₒ x) =
        c :: tape D p (next c) (F a (z +ₒ x)) := by rw [tape,top x e]
    have drops : ∀ x, X x → hit x = false → ∀ y, X y → hit y = false → x = y := by
      intro x b u y d v
      apply sep x b y d
      dsimp only
      unfold hit at u v
      rw [step x b,step y d,produceProfile,produceProfile,u,v]
      rfl
    have keep (x) (e : Y x) : F a (z +ₒ x) = (a +ₒ z) +ₒ x := by
      rw [produceProfile,ite_eq_left e.2]
      funext j; exact (Bool.xor_assoc _ _ _).symm
    have sub : separates Y (fun x => tape D p (next c) ((a +ₒ z) +ₒ x)) := by
      intro x b y d w
      apply sep x b.1 y d.1
      dsimp only at w ⊢
      rw [step x b.1,step y d.1,keep x b,keep y d,w]
    intro f
    obtain ⟨s,u⟩ := ih c Y (fun x e => positive x e.1) (a +ₒ z) sub f
    by_cases h : ∀ x, X x → B s x = f x
    · exact ⟨s,h⟩
    have ex := Classical.not_forall.mp h
    obtain ⟨x,v⟩ := ex
    obtain ⟨b,ne⟩ := Classical.not_imp.mp v
    have m : hit x = false := Bool.eq_false_iff.mpr (fun k => ne (u x ⟨b,k⟩))
    let q := flip p a (B a z)
    have row (y) (d : X y) : B q y = hit y := by
      unfold hit q
      rw [flip_read D (positive y d),Routing.addR]
    refine ⟨s +ₒ (p +ₒ q),fun y d => ?_⟩
    rw [Routing.add,Routing.add,positive y d,row y d]
    cases j : hit y with
    | true => simp [u y ⟨d,j⟩]
    | false =>
      rw [drops y d j x b m]
      cases e : B s x <;> cases g : f x <;> simp_all only [Bool.xor_true,
        Bool.true_xor,Bool.not_true,Bool.not_false,not_true_eq_false]

theorem start (p : P n) (t : Test n) (X : P n → Prop)
    (positive : ∀ x, X x → B p x = true) (sep : separates X (tape D p t)) :
    free D X := by
  apply necessary D p t X positive O
  have e (x : P n) : O +ₒ x = x := by funext i; simp [otherProfile]
  simpa only [e] using sep

include sym diag
theorem twice (a x : P n) :
    F a (F a x) = if B a x then x else O := by
  cases e : B a x with
  | false => simp [produceProfile,e,zero_read]
  | true =>
    have u : B a (a +ₒ x) = true := by rw [Routing.addR,pairD_self D sym diag,e]; rfl
    simp [produceProfile,e,u,Activity.cancel]

-- Remove one candidate with a word [a,a]. Every other candidate
-- returns to its original value, and the removed one reads zero.
theorem sufficient (p : P n) (xs : List (P n))
    (positive : ∀ x ∈ xs, B p x = true) (h : free D (fun x => x ∈ xs)) :
    ∃ w, w.length ≤ 2 * (xs.length - 1) ∧
      separates (fun x => x ∈ xs) (tape D p (fixed w)) := by
  classical
  induction xs with
  | nil => exact ⟨[],by simp,fun x e => (List.not_mem_nil e).elim⟩
  | cons x xs ih =>
    by_cases e : xs = []
    · subst xs
      exact ⟨[],by simp,fun y j z k _ => (List.mem_singleton.mp j).trans
        (List.mem_singleton.mp k).symm⟩
    obtain ⟨a,hit⟩ := h (fun y => decide (y ≠ x))
    obtain ⟨w,len,ok⟩ := ih (fun y m => positive y (List.mem_cons_of_mem _ m))
      (fun f => by
        obtain ⟨r,l⟩ := h f
        exact ⟨r,fun y m => l y (List.mem_cons_of_mem _ m)⟩)
    refine ⟨a::a::w,?_,?_⟩
    · have := List.length_pos_iff.mpr e
      simp only [List.length_cons]; omega
    intro y j z k u
    simp only [fixed,tape,List.cons.injEq] at u
    have g := u.2.2
    rw [twice D sym diag,twice D sym diag,hit y j,hit z k] at g
    have head (x y : P n) (e : tape D p (fixed w) x = tape D p (fixed w) y) :
        B p x = B p y := by
      cases w <;> simp only [fixed,tape,List.cons.injEq] at e <;> exact e.1
    by_cases t : y = x <;> by_cases l : z = x
    · exact t.trans l.symm
    · simp only [t,ne_eq,not_true_eq_false,decide_false,Bool.false_eq_true,↓reduceIte,
        decide_eq_true l] at g
      have m := head _ _ g
      rw [zero_read,positive z k] at m
      contradiction
    · simp only [l,ne_eq,not_true_eq_false,decide_false,Bool.false_eq_true,↓reduceIte,
        decide_eq_true t] at g
      have m := head _ _ g
      rw [zero_read,positive y j] at m
      contradiction
    · simp only [decide_eq_true t,decide_eq_true l,↓reduceIte] at g
      exact ok y ((List.mem_cons.mp j).resolve_left t) z ((List.mem_cons.mp k).resolve_left l) g

theorem criterion (p : P n) (xs : List (P n)) (positive : ∀ x ∈ xs, B p x = true) :
    (∃ t, separates (fun x => x ∈ xs) (tape D p t)) ↔
    free D (fun x => x ∈ xs) := by
  constructor
  · rintro ⟨t,e⟩
    exact start D p t _ positive e
  · intro h
    obtain ⟨w,_,e⟩ := sufficient D sym diag p xs positive h
    exact ⟨fixed w,e⟩
end Single
#print axioms Single.flip_read
#print axioms Single.necessary
#print axioms Single.start
#print axioms Single.twice
#print axioms Single.sufficient
#print axioms Single.criterion
