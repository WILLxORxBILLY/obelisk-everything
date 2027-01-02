import Generated
import Native

/-! If the missing charge is respected on every triple of distinct charges,
the return time of a reference progression is divisible by three. -/
namespace Universal.Exchange
open Forcing.Progression
open ObeliskV6.Bridges.DistinctionGroup (Name)

def Respects {P : Type} (L : Exchange P) (c : P → Name) : Prop :=
  ∀ a b x, c a ≠ c b → c a ≠ c x → c b ≠ c x →
    c (L.s a b x) = Native.s (c a) (c b) (c x)

noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

theorem double (e : A) : N L.T 2 e = L.R e 0 := by
  rw [show 2 = 1+1 by rfl, ← succ, one L.generated]
  have h := L.rc (L.mid e) 0 (L.R (L.mid e) 0)
  rw [L.rr,L.mid_spec] at h
  exact h

theorem consecutive (e : A) (n : ℕ) :
    L.R (N L.T (n+1) e) (N L.T n e) = N L.T (n+2) e := by
  induction n with
  | zero =>
    rw [Nat.zero_add,one L.generated]
    exact (L.double e).symm
  | succ n ih =>
    have eq (x y : A) : L.T e (L.R x y) = L.R (L.T e x) (L.T e y) := by
      unfold T
      rw [L.rc 0 x y,L.rc]
    rw [← succ (n+1) e, ← succ n e, ← eq, succ (T := L.T) n e, ih,succ (T := L.T)]

theorem split_iff (e : A) : L.R e 0 ≠ L.R 0 e ↔ N L.T 3 e ≠ 0 := by
  have h : L.T e (L.R 0 e) = 0 := by
    rw [T,L.rr]
    have k := L.rr (L.mid e) 0
    rwa [L.mid_spec] at k
  rw [show 3 = 2+1 by rfl,← succ,L.double]
  have inj : Function.Injective (L.T e) := by
    intro a b eq
    have d := congrArg (L.R 0 ∘ L.R (L.mid e)) eq
    simpa only [Function.comp_apply,T,L.rr] using d
  exact not_congr ⟨fun d => by rw [d,h], fun d => inj (d.trans h.symm)⟩

variable {L : Exchange (Option A)} {c : Option A → Name} {e : A}

structure Frame (L : Exchange (Option A)) (c : Option A → Name) (e : A) : Prop where
  respects : L.Respects c
  top : c none = .isNot
  origin : c (some 0) = .is
  unit : c (some e) = .both

theorem Frame.nonzero (f : L.Frame c e) : e ≠ 0 := by
  intro h
  have k := f.unit
  rw [h,f.origin] at k
  contradiction

theorem Frame.next (f : L.Frame c e) (n : ℕ) {a b d : Name}
    (p : c (some (N L.T n e)) = a) (q : c (some (N L.T (n+1) e)) = b)
    (ha : Name.isNot ≠ a) (hb : Name.isNot ≠ b) (hba : b ≠ a)
    (hd : Native.s .isNot b a = d) : c (some (N L.T (n+2) e)) = d := by
  rw [← L.consecutive e n, ← L.point, f.respects _ _ _ (by rwa [f.top,q])
    (by rwa [f.top,p]) (by rwa [q,p]), f.top,q,p,hd]

theorem Frame.cycle (f : L.Frame c e) (k : ℕ) :
    c (some (N L.T (3*k) e)) = .is ∧
    c (some (N L.T (3*k+1) e)) = .both ∧
    c (some (N L.T (3*k+2) e)) = .neither := by
  have pair : c (some (N L.T (3*k) e)) = .is ∧
      c (some (N L.T (3*k+1) e)) = .both := by
    induction k with
    | zero => rw [Nat.mul_zero, Nat.zero_add,one L.generated]; exact ⟨f.origin,f.unit⟩
    | succ k ih =>
      have h2 := f.next (3*k) (d := .neither) ih.1 ih.2 (by decide) (by decide)
        (by decide) (by decide)
      have h3 := f.next (3*k+1) (d := .is) ih.2 h2 (by decide) (by decide)
        (by decide) (by decide)
      have h4 := f.next (3*k+2) (d := .both) h2 h3 (by decide) (by decide)
        (by decide) (by decide)
      rw [Nat.mul_succ]
      exact ⟨h3,h4⟩
  exact ⟨pair.1,pair.2,f.next _ pair.1 pair.2 (by decide) (by decide) (by decide) (by decide)⟩

theorem Frame.return_time (f : L.Frame c e) (n : ℕ) (h : N L.T n e = 0) :
    ∃ k : ℕ, n = 3*k := by
  let k := n/3
  have hh : n = 3*k ∨ n = 3*k+1 ∨ n = 3*k+2 := by unfold k; omega
  have eq : c (some (N L.T n e)) = .is := by rw [h,f.origin]
  rcases hh with h0|h1|h2
  · exact ⟨k,h0⟩
  · rw [h1,(f.cycle k).2.1] at eq
    contradiction
  · rw [h2,(f.cycle k).2.2] at eq
    contradiction
end
end Universal.Exchange
#print axioms Universal.Exchange.split_iff
#print axioms Universal.Exchange.Frame.cycle
#print axioms Universal.Exchange.Frame.return_time
