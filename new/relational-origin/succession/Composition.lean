import Std

namespace Joint
-- Fix a query on one or two (or any nonempty specified set of) legs.
-- 0 = all absent, 1 = all present, 2 = some present, some absent.
inductive Touch where
  | absent | full | split
  deriving DecidableEq, Repr
open Touch
def score : Touch → Nat
  | absent => 0
  | full => 1
  | split => 2

def cost (x : List Touch) : Nat := (x.map score).sum
def after (A B : List Touch → Prop) (z : List Touch) :=
  ∃ x y, A x ∧ B y ∧ z = x ++ y
def All (A : List Touch → Prop) (n : Nat) := ∀ x, A x → cost x = n

theorem add (x y : List Touch) : cost (x ++ y) = cost x + cost y := by
  induction x with
  | nil => simp [cost]
  | cons a l ih =>
    unfold cost at *
    simp only [List.cons_append, List.map_cons, List.sum_cons, ih, Nat.add_assoc]

variable (A B : List Touch → Prop)
theorem alternative (n : Nat) :
    All (fun x => A x ∨ B x) n ↔ All A n ∧ All B n := by
  constructor
  · intro h; exact ⟨fun x a => h x (.inl a),fun x b => h x (.inr b)⟩
  · rintro ⟨a,b⟩ x (h|h)
    · exact a x h
    · exact b x h

theorem serial (a : ∃ x, A x) (b : ∃ y, B y) (n : Nat) :
    All (after A B) n ↔ ∃ i j, i+j=n ∧ All A i ∧ All B j := by
  constructor
  · intro h
    obtain ⟨x,hx⟩ := a
    obtain ⟨y,hy⟩ := b
    have H : ∀ u v, A u → B v → cost u + cost v = n := by
      intro u v hu hv
      rw [← add]
      exact h _ ⟨u,v,hu,hv,rfl⟩
    have t := H x y hx hy
    refine ⟨_,_,t,?_,?_⟩
    · intro u hu; have := H u y hu hy; omega
    · intro v hv; have := H x v hx hv; omega
  · rintro ⟨i,j,e,p,q⟩ z ⟨x,y,hx,hy,rfl⟩
    rw [add,p _ hx,q _ hy,e]

theorem joint (a : ∃ x, A x) (b : ∃ y, B y) :
    All (after A B) 1 ↔ (All A 1 ∧ All B 0) ∨ (All A 0 ∧ All B 1) := by
  rw [serial A B a b]
  constructor
  · rintro ⟨i,j,e,u,v⟩
    have h : (i=1 ∧ j=0) ∨ (i=0 ∧ j=1) := by omega
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact .inl ⟨u,v⟩
    · exact .inr ⟨u,v⟩
  · rintro (⟨u,v⟩|⟨u,v⟩)
    · exact ⟨1,0,rfl,u,v⟩
    · exact ⟨0,1,rfl,u,v⟩

-- One authentic suffix distinguishes zero from every other status.
theorem separate : All (after A (fun y => y = [full])) 1 ↔ All A 0 := by
  constructor
  · intro h x hx
    have p := h (x ++ [full]) ⟨x,[full],hx,rfl,rfl⟩
    rw [add] at p
    have t : cost [full] = 1 := rfl
    omega
  · rintro h z ⟨x,y,hx,rfl,rfl⟩
    rw [add,h _ hx];rfl

#print axioms alternative
#print axioms serial
#print axioms joint
#print axioms separate
end Joint
