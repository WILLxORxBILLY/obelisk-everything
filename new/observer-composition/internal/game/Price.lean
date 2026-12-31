import Std
namespace JointPrice
set_option autoImplicit false

-- A public query is a tag bit (true for a polar probe) and a binary test.
variable {A : Type}
inductive Plan (A : Type) where
  | done
  | ask (polar : Bool) (test : A → Bool) (no yes : Plan A)

def pays : Plan A → A → Nat
  | .done, _ => 0
  | .ask b f l r, a => if f a then pays r a + (if b then 0 else 1) else pays l a + 1

def hits : Plan A → A → Nat
  | .done, _ => 0
  | .ask b f l r, a => if f a then hits r a + (if b then 1 else 0) else hits l a

def calls : Plan A → A → Nat
  | .done, _ => 0
  | .ask _ f l r, a => (if f a then calls r a else calls l a)+1

theorem bill (T : Plan A) (a : A) : calls T a = pays T a + hits T a := by
  induction T with
  | done => rfl
  | ask b f l r il ir =>
    cases h : f a <;> cases b <;> simp [calls,pays,hits,h,il,ir] <;> omega

def Legal (admitTest : Bool → (A → Bool) → Prop) : Plan A → List A → Prop
  | .done, x => x.length ≤ 1
  | .ask b f l r, x => admitTest b f ∧ Legal admitTest l (x.filter fun a => !(f a)) ∧
                        Legal admitTest r (x.filter f)

-- Lower potentials need only pass Bellman inequalities. Constant tests
-- loop on one child with nonnegative cost. Empty children cannot witness a bound.
structure Lower (P : Bool → (A → Bool) → Prop) (w : List A → Nat) : Prop where
  terminal : ∀ x, x.length ≤ 1 → w x = 0
  bellman : ∀ x b f, P b f →
    let l := x.filter (fun a => !(f a))
    let r := x.filter f
    (l ≠ [] ∧ w x ≤ w l + 1) ∨ (r ≠ [] ∧ w x ≤ w r + (if b then 0 else 1))

theorem bound {P : Bool → (A → Bool) → Prop} {w : List A → Nat}
    (hw : Lower P w) {T : Plan A} {x : List A} (hx : x ≠ []) (ht : Legal P T x) :
    ∃ a ∈ x, w x ≤ pays T a := by
  induction T generalizing x with
  | done =>
    have z := hw.terminal x ht
    cases x with
    | nil => contradiction
    | cons a l => exact ⟨a,by simp,by rw [z];exact Nat.zero_le _⟩
  | ask b f l r il ir =>
    obtain ⟨p,h1,h2⟩ := ht
    rcases hw.bellman x b f p with ⟨ne,g⟩|⟨ne,g⟩
    · obtain ⟨a,am,ha⟩ := il ne h1
      obtain ⟨m,q⟩ := List.mem_filter.mp am
      have v : f a = false := by simpa using q
      exact ⟨a,m,by simp [pays,v]; omega⟩
    · obtain ⟨a,am,ha⟩ := ir ne h2
      obtain ⟨m,q⟩ := List.mem_filter.mp am
      exact ⟨a,m,by simp [pays,q]; omega⟩

theorem full {P : Bool → (A → Bool) → Prop} {w : List A → Nat}
    (hw : Lower P w) {T : Plan A} {x : List A} (hx : x ≠ []) (ht : Legal P T x)
    (m : Nat) (positive : ∀ a ∈ x, m ≤ hits T a) :
    ∃ a ∈ x, m + w x ≤ calls T a := by
  obtain ⟨a,am,h⟩ := bound hw hx ht
  have u := positive a am
  exact ⟨a,am,by rw [bill]; omega⟩

#print axioms bill
#print axioms bound
#print axioms full
end JointPrice
