import Std
namespace Absorption
variable {D : Type} (F : D → D → D)

-- A symmetric change relation and one common result on moving pairs.
theorem shared
    (motion : ∀ q x, F q x ≠ x → F x q ≠ q)
    (common : ∀ q x, F q x ≠ x → F q x = F x q)
    {q x : D} (diff : x ≠ q) : F q x ≠ q := by
  intro h
  have m : F q x ≠ x := fun k => diff (k.symm.trans h)
  exact motion q x m ((common q x m).symm.trans h)

theorem fixed (undo : D → D → D) (inv : ∀ q x, undo q (F q x) = x)
    (self : ∀ q, F q q = q) {q x : D} (diff : x ≠ q) : F q x ≠ q := by
  intro h
  apply diff
  calc
    x = undo q (F q x) := (inv q x).symm
    _ = undo q (F q q) := by rw [h, self]
    _ = q := inv q q

def pair (p : D × D) := (F p.2 p.1, F p.1 p.2)

theorem simultaneous (self : ∀ q, F q q = q)
    (inj : ∀ u v, pair F u = pair F v → u = v)
    {q x : D} (diff : x ≠ q) : F q x ≠ F x q := by
  intro h
  have e : pair F (q,x) = pair F (F q x,F q x) := by simp only [pair,self,h]
  have eq := inj _ _ e
  exact diff ((congrArg Prod.snd eq).trans (congrArg Prod.fst eq).symm)

def overwrite (B : D → D → Bool) (q x : D) := if B q x then q else x

theorem swap (B : D → D → Bool) (sym : ∀ q x, B q x = B x q) (p : D × D) :
    pair (overwrite B) (pair (overwrite B) p) = p := by
  obtain ⟨q,x⟩ := p
  have h := sym x q
  cases e : B q x <;> simp [pair,overwrite,h,e]

#print axioms shared
#print axioms fixed
#print axioms simultaneous
#print axioms swap
end Absorption

namespace Absorption
-- Factor a simultaneous shared response through one directed update.
def hold {D : Type} (f : D → D → D) (p : D × D) := (p.1, f p.1 p.2)
def first {D : Type} (f : D → D → D) (p : D × D) := (f p.2 p.1, p.2)
theorem factor {D : Type} (B : D → D → Bool) (E : D → D → D)
    (same : ∀ q x, B q x = true → E q x = E x q)
    (quiet : ∀ q x, B q x = false → E q x = x)
    (keep : ∀ q x, B (E x q) x = B q x) (p : D × D) :
    pair E p = hold (overwrite B) (first E p) := by
  obtain ⟨q,x⟩ := p
  simp only [pair,hold,first,overwrite,keep]
  cases e : B q x with
  | false => simp [quiet q x e]
  | true => simp [same q x e]
#print axioms factor
end Absorption
