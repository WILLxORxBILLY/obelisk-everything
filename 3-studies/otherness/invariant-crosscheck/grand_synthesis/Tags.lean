import Obelisk.Recovery
import Mathlib.Data.Fintype.Pigeonhole

/- The collision classification is supplied by the quartet calculation in Four.md.
   These theorems certify the exact consequences for arbitrary observation types. -/
namespace Tags
variable {W R : Type}

def conflict (i j : ℕ) :=
  i < j ∧ (j ≤ i + 4 ∨ (i = 0 ∨ i = 1) ∧ (j = 9 ∨ j = 11))

def classified (read : W → R) (label : W → ℕ) :=
  ∀ i j, i < j → ((∃ a b, label a = i ∧ label b = j ∧ read a = read b) ↔ conflict i j)

def record {k : ℕ} (read : W → R) (label : W → ℕ) (tag : ℕ → Fin k) (x : W) :=
  (read x,tag (label x))

def Works {k : ℕ} (read : W → R) (label : W → ℕ) (tag : ℕ → Fin k) :=
  ∃ d : {y // ∃ a, record read label tag a = y} → ℕ,
    ∀ a, d ⟨_,a,rfl⟩ = label a

variable {read : W → R} {label : W → ℕ}

theorem colour_iff {k : ℕ} (c : classified read label) (tag : ℕ → Fin k) :
    Works read label tag ↔ ∀ i j, conflict i j → tag i ≠ tag j := by
  unfold Works
  rw [Obelisk.recovery_iff_constant_on_fibres (record read label tag) label]
  constructor
  · intro h i j e same
    obtain ⟨a,b,rfl,rfl,r⟩ := (c i j e.1).mpr e
    exact e.1.ne (h a b (Prod.ext r same))
  intro h a b eq
  have r : read a = read b := congrArg Prod.fst eq
  have t : tag (label a) = tag (label b) := congrArg Prod.snd eq
  rcases lt_trichotomy (label a) (label b) with l|l|l
  · exact (h _ _ ((c _ _ l).mp ⟨a,b,rfl,rfl,r⟩) t).elim
  · exact l
  exact (h _ _ ((c _ _ l).mp ⟨b,a,rfl,rfl,r.symm⟩) t.symm).elim

theorem lower {k : ℕ} (c : classified read label) (tag : ℕ → Fin k)
    (ok : Works read label tag) : 6 ≤ k := by
  by_contra small
  let f (i : ℕ) : Fin 5 := ⟨(tag i).val, by omega⟩
  have neq (i j) (t : conflict i j) : f i ≠ f j := by
    intro e
    exact (colour_iff c tag).mp ok i j t (Fin.ext (congrArg (fun q : Fin 5 => q.val) e))
  have periodic (n : ℕ) : f n = f (n+5) := by
    let g (i : Fin 5) := f (n+i.val)
    have inj : Function.Injective g := by
      intro i j e
      change f (n+i.val) = f (n+j.val) at e
      rcases lt_trichotomy i.val j.val with h|h|h
      · exact (neq _ _ ⟨by omega,.inl (by omega)⟩ e).elim
      · exact Fin.ext h
      exact (neq _ _ ⟨by omega,.inl (by omega)⟩ e.symm).elim
    obtain ⟨i,hi⟩ := Finite.surjective_of_injective inj (f (n+5))
    change f (n+i.val) = f (n+5) at hi
    by_cases z : i.val = 0
    · rwa [z,Nat.add_zero] at hi
    exact (neq _ _ ⟨by omega,.inl (by omega)⟩ hi).elim
  exact neq 1 11 ⟨by decide,.inr ⟨.inr rfl,.inr rfl⟩⟩ ((periodic 1).trans (periodic 6))

def six (i : ℕ) : Fin 6 := ⟨if i = 1 then 5 else i%5,by split <;> omega⟩

theorem upper (c : classified read label) : Works read label six := by
  rw [colour_iff c six]
  intro i j e h
  have z := congrArg Fin.val h
  simp only [six] at z
  unfold conflict at e
  split at z <;> split at z <;> omega

theorem reencode (c : classified read label) :
    let X := {a : W // ∃ n, label a = 5*n}
    let r := fun a : X => read a.val
    ∃ d : {y // ∃ a, r a = y} → ℕ, ∀ a, d ⟨_,a,rfl⟩ = label a.val / 5 := by
  intro X r
  rw [Obelisk.recovery_iff_constant_on_fibres r (fun a => label a.val / 5)]
  intro a b eq
  obtain ⟨i,ia⟩ := a.property
  obtain ⟨j,jb⟩ := b.property
  have nn (i j : ℕ) : ¬ conflict (5*i) (5*j) := by unfold conflict; omega
  rcases lt_trichotomy i j with l|l|l
  · exact (nn i j ((c _ _ (by omega)).mp ⟨a.val,b.val,ia,jb,eq⟩)).elim
  · omega
  exact (nn j i ((c _ _ (by omega)).mp ⟨b.val,a.val,jb,ia,eq.symm⟩)).elim

end Tags

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Tags.colour_iff
#print axioms Tags.lower
#print axioms Tags.upper
#print axioms Tags.reencode
