import Init
set_option autoImplicit false
namespace First
variable {A S X : Type}
inductive Plan (A : Type) where
| stop
| ask (a : A) (no yes : Plan A)

structure Machine (A S : Type) where
  enabled : A → S → Prop
  bit : A → S → Bool
  post : A → S → S

variable (m : Machine A S) (q : X → Bool)
def run : Plan A → S → List Bool
| .stop, _ => []
| .ask a l r, s => m.bit a s :: (if m.bit a s then run r (m.post a s) else run l (m.post a s))
def legal : Plan A → S → Prop
| .stop, _ => True
| .ask a l r, s => m.enabled a s ∧ (if m.bit a s then legal r (m.post a s) else legal l (m.post a s))
def exactAt (u : X → S) (t : Plan A) :=
  (∀ x, legal m t (u x)) ∧ ∀ x y, run m t (u x) = run m t (u y) ↔ q x = q y

inductive Reach : (X → S) → Prop where
| hit (u : X → S) (a : A) (inv : Bool) (legalStep : ∀ x, m.enabled a (u x))
    (hit : ∀ x, m.bit a (u x) = (q x ^^ inv)) : Reach u
| prep (u : X → S) (a : A) (b : Bool) (legalStep : ∀ x, m.enabled a (u x))
    (same : ∀ x, m.bit a (u x) = b) (rest : Reach (fun x => m.post a (u x))) : Reach u

theorem strict_iff (u : X → S) (lo hi : X) (lq : q lo = false) (hq : q hi = true) :
    (∃ t, exactAt m q u t) ↔ Reach m q u := by
  constructor
  · rintro ⟨t,h⟩
    induction t generalizing u with
    | stop =>
      have z := (h.2 lo hi).mp rfl
      simp [lq,hq] at z
    | ask a l r il ir =>
      have enabled : ∀ x, m.enabled a (u x) := fun x => (h.1 x).1
      have equal : ∀ x y, q x = q y → m.bit a (u x) = m.bit a (u y) := by
        intro x y e
        have s := (h.2 x y).mpr e
        exact (List.cons.inj s).1
      by_cases e : m.bit a (u lo) = m.bit a (u hi)
      · have same : ∀ x, m.bit a (u x) = m.bit a (u lo) := by
          intro x
          cases z : q x
          · exact equal x lo (z.trans lq.symm)
          · exact (equal x hi (z.trans hq.symm)).trans e.symm
        apply Reach.prep u a _ enabled same
        cases b : m.bit a (u lo)
        · apply il
          constructor
          · intro x
            simpa [same x,b] using (h.1 x).2
          · intro x y
            simpa [run,same x,same y,b] using h.2 x y
        · apply ir
          constructor
          · intro x
            simpa [same x,b] using (h.1 x).2
          · intro x y
            simpa [run,same x,same y,b] using h.2 x y
      · apply Reach.hit u a (m.bit a (u lo)) enabled
        intro x
        cases z : q x
        · simpa using equal x lo (z.trans lq.symm)
        · rw [equal x hi (z.trans hq.symm)]
          cases b : m.bit a (u lo) <;> cases c : m.bit a (u hi) <;> simp_all
  · intro h
    induction h with
    | hit u a inv ok bits =>
      refine ⟨.ask a .stop .stop, ?_, ?_⟩
      · intro x
        simp [legal,ok]
      · intro x y
        cases inv <;> simp [run,bits]
    | prep u a b ok same _ ih =>
      obtain ⟨t,ht⟩ := ih
      refine ⟨.ask a t t, ?_, ?_⟩
      · intro x
        simp [legal,ok,ht.1]
      · intro x y
        simpa [run,same] using ht.2 x y
end First
#print axioms First.strict_iff
