import Converse

namespace Blueprint19
set_option autoImplicit false
variable {I : Type} {m : Nat}

/-- Nested lists with exactly q entries. -/
def Blocks (I : Type) : Nat → Type
  | 0 => Unit
  | q+1 => Blocks I q × I

def many (K : I → I → Bool) :
    (q : Nat) → Blocks I q → Blocks I q → Bool
  | 0, _, _ => false
  | q+1, x, y => many K q x.1 y.1 ^^ K x.2 y.2

def blank (e : I) : (q : Nat) → Blocks I q
  | 0 => ()
  | q+1 => (blank e q,e)

theorem blankRow {K : I → I → Bool} {e : I}
    (he : ∀ i, K i e = false) (q : Nat) (u : Blocks I q) :
    many K q u (blank e q) = false := by
  induction q with
  | zero => rfl
  | succ q ih => simp only [many,blank,ih,he]; rfl

def pack (w : W m → I) :
    (q : Nat) → W (m*q) → Blocks I q
  | 0,_ => ()
  | q+1,v => (pack w q (v.extractLsb' m (m*q)), w (v.extractLsb' 0 m))

theorem independent {K : I → I → Bool} {e : I} (he : ∀ i, K i e = false)
    {w : W m → I} (sep : ∀ a b, (∀ y, K (w a) y = K (w b) y) → a = b)
    (q : Nat) (a b : W (m*q)) (h : ∀ y, many K q (pack w q a) y = many K q (pack w q b) y) :
    a = b := by
  induction q with
  | zero => apply BitVec.eq_of_toNat_eq; have h1 := a.isLt; have h2 := b.isLt
            simp at h1 h2; omega
  | succ q ih =>
    have top : a.extractLsb' m (m*q) = b.extractLsb' m (m*q) := by
      apply ih
      intro y
      have hy := h (y,e)
      simpa [many,pack,he] using hy
    have bot : a.extractLsb' 0 m = b.extractLsb' 0 m := by
      apply sep
      intro y
      have hy := h (blank e q,y)
      simpa [many,pack,blankRow he] using hy
    have both : (a.extractLsb' m (m*q)) ++ (a.extractLsb' 0 m) =
                (b.extractLsb' m (m*q)) ++ (b.extractLsb' 0 m) := by rw [top,bot]
    rw [BitVec.extractLsb'_append_extractLsb',BitVec.extractLsb'_append_extractLsb'] at both
    exact both

theorem directSum {K : I → I → Bool} {e : I} (he : ∀ i, K i e = false)
    {w : W m → I} (sep : ∀ a b, (∀ y, K (w a) y = K (w b) y) → a = b)
    (q : Nat) {k : Nat} (P : Pairing k) (F : Blocks I q → W k)
    (accounts : ∀ x y, many K q x y = P (F x) (F y)) : m*q ≤ k :=
  defectBound _ P F accounts (pack w q) (independent he sep q)

theorem rankSixMany (q : Nat) {k : Nat} (P : Pairing k) (F : Blocks (W 6) q → W k)
    (accounts : ∀ x y, many K q x y = P (F x) (F y)) : 4*q ≤ k := by
  have quiet : ∀ x, K x 0 = false := by
    intro x
    unfold K
    rw [(defect x 0).1]
    simp [dot6]
  exact directSum quiet enough q P F accounts

theorem three {k : Nat} (P : Pairing k) (F : Blocks (W 6) 3 → W k)
    (accounts : ∀ x y, many K 3 x y = P (F x) (F y)) : 12 ≤ k :=
  rankSixMany 3 P F accounts

#print axioms independent
#print axioms directSum
#print axioms rankSixMany
#print axioms three
end Blueprint19
