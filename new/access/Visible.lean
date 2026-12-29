import Activity
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace Visible

-- Fixed probe p, any fixed menu of total dictionary productions.
-- The list order here is chronological. No transition is selected by the test.
variable {n : Nat} (D : Fin n → Fin n → Bool) (p : P n) (M : P n → Prop)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

def word (w : List (P n)) := ∀ a ∈ w, M a

def readout (x : P n) : List (P n) → Bool
  | [] => B p x
  | a::t => readout (F a x) t

def seen (x : P n) := ∃ w, word M w ∧ readout D p x w = true

def same (x y : P n) := ∀ w, word M w → readout D p x w = readout D p y w

def agree (x y : P n) := B p x = B p y ∧ ∀ a, M a → B a x = B a y

-- Graph on the probe and the offered actors with comparison-positive edges.
inductive walk : Nat → P n → Prop where
  | start : walk 0 p
  | step {k a b} : walk k a → M b → B a b = true → walk (k+1) b

theorem cons (a : P n) (w : List (P n)) :
    word M (a::w) ↔ M a ∧ word M w := by
  simp [word]

theorem silent (w : List (P n)) : readout D p Z w = false := by
  induction w with
  | nil => exact zero_read D _
  | cons a t ih => simpa [readout,produceProfile,zero_read] using ih

-- A positive hit in the graph gives a successful word of at most that length.
theorem to_word {k : Nat} {a : P n} (h : walk D p M k a) (x : P n) (pos : B a x = true) :
    ∃ w, word M w ∧ w.length ≤ k ∧ readout D p x w = true := by
  induction h generalizing x with
  | start => exact ⟨[],by simp [word],by simp,pos⟩
  | @step k a b _ mb ab ih =>
    cases e : B a x with
    | true =>
      obtain ⟨w,m,l,u⟩ := ih x e
      exact ⟨w,m,Nat.le.step l,u⟩
    | false =>
      have hit : B a (F b x) = true := by
        rw [produceProfile,ite_eq_left pos,Routing.addR,ab,e]; rfl
      obtain ⟨w,m,l,u⟩ := ih _ hit
      exact ⟨b::w,(cons M _ _).mpr ⟨mb,m⟩,Nat.succ_le_succ l,u⟩

-- A successful readout forces a graph witness no farther away.
theorem of_word (x : P n) (w : List (P n)) (m : word M w) (s : readout D p x w = true) :
    ∃ k a, walk D p M k a ∧ k ≤ w.length ∧ B a x = true := by
  induction w generalizing x with
  | nil => exact ⟨0,p,.start,Nat.le_refl _,s⟩
  | cons b w ih =>
    obtain ⟨mb,mw⟩ := (cons M _ _).mp m
    rw [readout,produceProfile] at s
    cases pos : B b x with
    | false => simp [pos,silent] at s
    | true =>
      rw [ite_eq_left pos] at s
      obtain ⟨k,a,g,l,h⟩ := ih _ mw s
      rw [Routing.addR] at h
      cases e : B a x with
      | true => exact ⟨k,a,g,Nat.le.step l,e⟩
      | false =>
        have ab : B a b = true := by simpa [e] using h
        exact ⟨k+1,b,.step g mb ab,Nat.succ_le_succ l,pos⟩

theorem distance (x : P n) (bound : Nat) :
    (∃ w, word M w ∧ w.length ≤ bound ∧ readout D p x w = true) ↔
    ∃ k a, walk D p M k a ∧ k ≤ bound ∧ B a x = true := by
  constructor
  · rintro ⟨w,m,l,h⟩
    obtain ⟨k,a,g,e,q⟩ := of_word D p M x w m h
    exact ⟨k,a,g,Nat.le_trans e l,q⟩
  · rintro ⟨k,a,g,l,h⟩
    obtain ⟨w,m,e,q⟩ := to_word D p M g x h
    exact ⟨w,m,Nat.le_trans e l,q⟩

theorem component (x : P n) :
    seen D p M x ↔ ∃ k a, walk D p M k a ∧ B a x = true := by
  constructor
  · rintro ⟨w,m,h⟩
    obtain ⟨k,a,g,_,e⟩ := of_word D p M x w m h
    exact ⟨k,a,g,e⟩
  · rintro ⟨k,a,g,h⟩
    obtain ⟨w,m,_,e⟩ := to_word D p M g x h
    exact ⟨w,m,e⟩

theorem sufficient {x y : P n} (e : agree D p M x y) : same D p M x y := by
  intro w m
  induction w generalizing x y with
  | nil => exact e.1
  | cons a t ih =>
    obtain ⟨ma,mt⟩ := (cons M _ _).mp m
    rw [readout,readout]
    apply ih _ mt
    have step (v : P n) (h : B v x = B v y) : B v (F a x) = B v (F a y) := by
      simp only [produceProfile,e.2 a ma]
      cases B a y <;> simp [Routing.addR,h]
    exact ⟨step p e.1,fun v mv => step v (e.2 v mv)⟩

variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)

include sym diag
-- A fixed suffix reading 1 can be reused to test any actor, reachable or not.
theorem repeat_test (x a : P n) (t : List (P n)) :
    readout D p x (a::a::t) = (B a x && readout D p x t) := by
  rw [readout,readout]
  cases hit : B a x with
  | false => simp [produceProfile,hit,zero_read,silent]
  | true =>
    have still : B a (otherProfile a x) = true := by
      rw [Routing.addR,pairD_self D sym diag,hit]; rfl
    simp [produceProfile,hit,still,Activity.cancel]

theorem necessary {x y : P n} (e : same D p M x y) (h : seen D p M x) :
    agree D p M x y := by
  obtain ⟨t,m,q⟩ := h
  have k := (e t m).symm.trans q
  refine ⟨e [] (by simp [word]),fun a ma => ?_⟩
  have u := e (a::a::t) (by simp [cons,ma,m])
  rwa [repeat_test D p sym diag,repeat_test D p sym diag,q,k,Bool.and_true,Bool.and_true] at u

theorem classes (x y : P n) :
    same D p M x y ↔ (¬ seen D p M x ∧ ¬ seen D p M y) ∨ agree D p M x y := by
  constructor
  · intro e
    by_cases h : seen D p M x
    · exact .inr (necessary D p M sym diag e h)
    · refine .inl ⟨h,?_⟩
      rintro ⟨w,m,u⟩
      exact h ⟨w,m,(e w m).trans u⟩
  · rintro (⟨f,g⟩|e)
    · intro w m
      have l : readout D p x w ≠ true := fun u => f ⟨w,m,u⟩
      have r : readout D p y w ≠ true := fun u => g ⟨w,m,u⟩
      exact (Bool.not_eq_true _ |>.mp l).trans (Bool.not_eq_true _ |>.mp r).symm
    · exact sufficient D p M e

end Visible
#print axioms Visible.cons
#print axioms Visible.silent
#print axioms Visible.to_word
#print axioms Visible.of_word
#print axioms Visible.distance
#print axioms Visible.component
#print axioms Visible.sufficient
#print axioms Visible.repeat_test
#print axioms Visible.necessary
#print axioms Visible.classes
