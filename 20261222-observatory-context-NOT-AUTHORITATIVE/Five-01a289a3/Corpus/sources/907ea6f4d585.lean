import Unit
namespace Coding
open Recursive Recursive.Term Complement UnitTest
abbrev Gate := Bool → Bool → Bool
def enc (c x : Bool) := xor x c
def gate (c : Bool) (x y : Bool) := enc c (xor x y)
def valid (c : Bool) (g : Gate) :=
  ∀ x y, g (enc c x) (enc c y) = enc c (xor x y)

theorem sound : ∀ c, valid c (gate c) := by unfold valid; decide
theorem unique (c : Bool) (g : Gate) (h : valid c g) : g = gate c := by
  funext x y
  have h' := h (enc c x) (enc c y)
  have cancel : ∀ b t, enc b (enc b t) = t := by decide
  rw [cancel,cancel] at h'
  have k := sound c (enc c x) (enc c y)
  rw [cancel,cancel] at k
  exact h'.trans k.symm

theorem diagonal (c : Bool) (g : Gate) (h : valid c g) (x : Bool) : g x x = c := by
  rw [unique c g h]
  cases x <;> cases c <;> rfl
theorem no_shared_gate (g : Gate) : ¬ (valid false g ∧ valid true g) := by
  rintro ⟨h,k⟩
  exact Bool.false_ne_true ((diagonal false g h false).symm.trans (diagonal true g k false))
theorem no_swap (f : Bool → Bool) (inj : ∀ x y, f x = f y → x = y)
    (pres : ∀ x y, f (xor x y) = xor (f x) (f y)) : ∀ x, f x = x := by
  have h := pres false false
  simp at h
  intro x
  cases x
  · exact h
  · cases e : f true
    · exact inj true false (e.trans h.symm) |>.symm
    · rfl

variable {A : Type}
def run (g : Gate) (u : A → Bool) : Term A → Bool
 | atom x => u x
 | diff p q => g (run g u p) (run g u q)
theorem transport (c : Bool) (u : A → Bool) (t : Term A) :
    run (gate c) (fun x => enc c (u x)) t = enc c (Recursive.read u t) := by
  induction t with
  | atom x => rfl
  | diff p q i j => rw [run,i,j,sound]; rfl

-- Encode every atomic comparison and use the same calibrated gate at both levels.
def table (D : A → A → Bool) (t : Term A) (c : Bool) (p : Term A) :=
  run (gate c) (fun x => run (gate c) (fun y => enc c (D x y)) p) t
theorem whole (D : A → A → Bool) (t : Term A) (c : Bool) (p : Term A) :
    table D t c p = enc c (pair D t p) := by
  unfold table pair
  simp only [transport]

theorem both (D : A → A → Bool) : Decodes (full D) (table D) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  funext c p
  rw [whole,whole,show pair D x p = pair D y p from congrFun e p]

theorem no_grade : ¬ Decodes (table K) grade := by
  intro h
  apply triangle_loss
  have k := both K
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at h k ⊢
  exact fun x y e => h x y (k x y e)
#print axioms sound
#print axioms unique
#print axioms diagonal
#print axioms no_shared_gate
#print axioms no_swap
#print axioms transport
#print axioms whole
#print axioms both
#print axioms no_grade
end Coding

namespace Coding
open Recursive Recursive.Term Complement UnitTest
variable {A : Type}

-- The code is unknown. Require the result in the same code as the inputs.
abbrev World := Bool × Bool × Bool
def raw (w : World) := (enc w.1 w.2.1, enc w.1 w.2.2)
def semantic (w : World) := xor w.2.1 w.2.2
def required (w : World) := enc w.1 (semantic w)
def self (w : World) := enc w.1 (xor w.2.1 w.2.1)
theorem no_bit_needed : Decodes raw semantic := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]
  decide
theorem raw_loss : ¬ Decodes raw required := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h (false,false,false) (true,true,true) rfl
  contradiction
theorem calibration : Decodes (fun w => (raw w,self w)) required := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]
  decide

-- The calibrated three-argument function is independent of the names of the bits.
def tri (x y z : Bool) := xor (xor x y) z
theorem ternary : ∀ c x y z : Bool, tri (enc c x) (enc c y) (enc c z) =
    enc c (tri x y z) := by decide
theorem calibrates : ∀ w : World, tri (raw w).1 (raw w).2 (self w) = required w := by
  simp only [Prod.forall]
  decide
theorem only_three (f : Bool → Bool → Bool → Bool)
    (h : ∀ x y, f x x y = y ∧ f x y x = y ∧ f y x x = y) :
    ∀ x y z, f x y z = tri x y z := by
  intro x y z
  have k : ∀ a b c : Bool, a = b ∨ a = c ∨ b = c := by decide
  rcases k x y z with rfl|rfl|rfl
  · rw [(h _ _).1]; unfold tri; simp
  · rw [(h _ _).2.1]; cases x <;> cases y <;> rfl
  · rw [(h _ _).2.2]; cases x <;> cases y <;> rfl

def opposite (u : A → Bool) := fun x => !(u x)
theorem leaf_only (u : A → Bool) (t : Term A) :
    Recursive.read (opposite u) t = xor (Recursive.read u t) (grade t) := by
  induction t with
  | atom a => simp [opposite,Recursive.read,grade]
  | diff p q i j =>
    simp only [Recursive.read,i,j,grade]
    cases Recursive.read u p <;> cases Recursive.read u q <;>
      cases Recursive.read (fun _ => true) p <;> cases Recursive.read (fun _ => true) q <;> rfl

def relative (u : A → Bool) (t s : Term A) :=
  xor (Recursive.read u t) (Recursive.read u s)

theorem same_sector (u : A → Bool) (t s : Term A) :
    relative u t s = relative (opposite u) t s ↔ grade t = grade s := by
  unfold relative
  rw [leaf_only,leaf_only]
  cases Recursive.read u t <;> cases Recursive.read u s <;>
    cases grade t <;> cases grade s <;> decide

-- Retain the old data and require only the stability of a relative comparison.
def stable (u : A → Bool) (p : A) (t : Term A) :=
  decide (relative u t (atom p) = relative (opposite u) t (atom p))
theorem stable_is_grade (u : A → Bool) (p : A) (t : Term A) :
    stable u p t = grade t := by
  apply Bool.eq_iff_iff.mpr
  rw [stable,decide_eq_true_eq,same_sector]
  rfl
theorem minimum_stability {Y Z : Type} (obs : Term A → Y) (aug : Term A → Z)
    (u : A → Bool) (p : A) (keep : Decodes aug obs) :
    Decodes aug (stable u p) ↔ Decodes aug (fun t => (obs t,grade t)) := by
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at keep
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  simp only [stable_is_grade]
  exact ⟨fun k a b e => Prod.ext (keep _ _ e) (k a b e),fun k _ _ e => congrArg Prod.snd (k _ _ e)⟩
#print axioms no_bit_needed
#print axioms raw_loss
#print axioms calibration
#print axioms ternary
#print axioms calibrates
#print axioms only_three
#print axioms leaf_only
#print axioms same_sector
#print axioms stable_is_grade
#print axioms minimum_stability
end Coding

namespace Coding
open Recursive Recursive.Term Complement
variable {A : Type}
theorem binary_obstruction (g : Gate) (s : ∀ x y, g x y = g y x) :
    ¬ ∀ x y, g (!x) (!y) = !(g x y) := by
  intro h
  have k := h false true
  change g true false = !(g false true) at k
  rw [s true false] at k
  cases e : g false true <;> simp [e] at k

theorem stays_typed (u : A → Bool) (t : Term A) :
    Recursive.read (opposite u) t = !(Recursive.read u t) ↔ grade t = true := by
  rw [leaf_only]
  cases Recursive.read u t <;> cases grade t <;> decide

-- Odd terms can always be evaluated by ternary combinations only.
inductive OddForm (A : Type) where
 | leaf : A → OddForm A
 | join : OddForm A → OddForm A → OddForm A → OddForm A
def val (u : A → Bool) : OddForm A → Bool
 | .leaf a => u a
 | .join a b c => tri (val u a) (val u b) (val u c)
theorem odd_cov (u : A → Bool) (t : OddForm A) :
    val (opposite u) t = !(val u t) := by
  induction t with
  | leaf a => rfl
  | join a b c i j k =>
    rw [val,val,i,j,k]
    cases val u a <;> cases val u b <;> cases val u c <;> rfl
def leaves : Term A → List A
 | atom a => [a]
 | diff p q => leaves p ++ leaves q
def total (u : A → Bool) : List A → Bool
 | [] => false
 | a::as => xor (u a) (total u as)
theorem concat (u : A → Bool) (l m : List A) :
    total u (l++m) = xor (total u l) (total u m) := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    simp only [List.cons_append,total,ih]
    cases u a <;> cases total u l <;> cases total u m <;> rfl
theorem flatten_read (u : A → Bool) (t : Term A) :
    total u (leaves t) = Recursive.read u t := by
  induction t with
  | atom a => simp [total,leaves,Recursive.read]
  | diff x y i j => rw [leaves,concat,i,j]; rfl
theorem pack : ∀ l : List A, total (fun _ => true) l = true →
    ∃ f : OddForm A, ∀ u, val u f = total u l
 | [],h => by contradiction
 | [a],_ => ⟨.leaf a,fun u => by simp [val,total]⟩
 | a::b::l,h => by
    have k : total (fun _ => true) l = true := by
      simp [total] at h; exact h
    obtain ⟨f,e⟩ := pack l k
    refine ⟨.join (.leaf a) (.leaf b) f, fun u => ?_⟩
    simp only [val,e,total,tri]
    cases u a <;> cases u b <;> cases total u l <;> rfl
theorem odd_language (t : Term A) : grade t = true ↔
    ∃ f : OddForm A, ∀ u, val u f = Recursive.read u t := by
  constructor
  · intro h
    obtain ⟨f,k⟩ := pack (leaves t) (by rw [flatten_read]; exact h)
    exact ⟨f,fun u => (k u).trans (flatten_read u t)⟩
  · rintro ⟨f,e⟩
    apply (stays_typed (fun _ => false) t).mp
    rw [← e,← e,odd_cov]
#print axioms binary_obstruction
#print axioms stays_typed
#print axioms odd_cov
#print axioms odd_language
end Coding
