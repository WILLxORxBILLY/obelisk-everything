import Charge

/-! Twelve ordered settings grouped by d = x + y. Each weight is an integer,
so the result includes nonnegative counts. Diagonal weights are unused.
No invariance under relabeling is assumed. -/
set_option autoImplicit false
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

abbrev Weights := G → G → Int

def signed (b : Bool) (n : Int) : Int := if b then -n else n
def sum4 (f : G → Int) := f zero + f gX + f gZ + f gXZ

/-- Agreement minus disagreement, once per scheduled occurrence. -/
def blockScore (w : Weights) (p q d : G) :=
  sum4 fun x => signed (read p q x (add x d)) (w x (add x d))

def schedule (w : Weights) (p q : G) :=
  blockScore w p q gX + blockScore w p q gZ + blockScore w p q gXZ

def byDifference (w : Weights) :=
  ∀ x y : G, x ≠ y → w x y = w zero (add x y)

private theorem signed_add (b : Bool) (m n : Int) :
    signed b (m+n) = signed b m + signed b n := by
  cases b <;> simp [signed] <;> omega

private theorem split_bit (p q x d : G) :
    read p q x (add x d) = xor (chiB d q) (chiB x (add p q)) := by
  revert p q x d
  decide +kernel

private theorem signed_xor (b c : Bool) (n : Int) :
    signed (xor b c) n = signed b (signed c n) := by
  cases b <;> cases c <;> simp [signed]

def walsh (f : G → Int) (r : G) := sum4 fun x => signed (chiB x r) (f x)

private theorem split_block (w : Weights) (p q d : G) :
    blockScore w p q d =
      signed (chiB d q) (walsh (fun x => w x (add x d)) (add p q)) := by
  simp only [blockScore,walsh,sum4,split_bit,signed_xor,signed_add]

/-- A constant combination of the three nontrivial characters vanishes. -/
private theorem constant_signs (a b t c : Int)
    (h : ∀ q, signed (chiB gX q) a + signed (chiB gZ q) b +
      signed (chiB gXZ q) t = c) : c = 0 ∧ a = 0 ∧ b = 0 ∧ t = 0 := by
  have h₀ : a + b + t = c := h zero
  have h₁ : a + -b + -t = c := h gX
  have h₂ : -a + b + -t = c := h gZ
  have h₃ : -a + -b + t = c := h gXZ
  omega

private theorem nonzero (d : G) (hd : d ≠ zero) : d = gX ∨ d = gZ ∨ d = gXZ := by
  revert d
  decide

private theorem walsh_zero (f : G → Int) :
    (∀ r, r ≠ zero → walsh f r = 0) ↔ ∀ x, f x = f zero := by
  constructor
  · intro h x
    have hx : f zero + f gX + -(f gZ) + -(f gXZ) = 0 := h gX (by decide)
    have hz : f zero + -(f gX) + f gZ + -(f gXZ) = 0 := h gZ (by decide)
    have ht : f zero + -(f gX) + -(f gZ) + f gXZ = 0 := h gXZ (by decide)
    by_cases e : x = zero
    · rw [e]
    rcases nonzero x e with rfl | rfl | rfl <;> omega
  · intro h r hr
    simp only [walsh,sum4,h gX,h gZ,h gXZ]
    rcases nonzero r hr with rfl | rfl | rfl <;>
      simp [chiB,gX,gZ,gXZ,zero,signed] <;> omega

private theorem shift (r q : G) : add (add r q) q = r ∧ (add r q ≠ q ↔ r ≠ zero) := by
  revert r q
  decide

private theorem vanish (w : Weights) (c : Int) (h : ∀ p q, p ≠ q → schedule w p q = c)
    (r : G) (hr : r ≠ zero) :
    c = 0 ∧ ∀ d : G, d ≠ zero → walsh (fun x => w x (add x d)) r = 0 := by
  have k (q : G) := h (add r q) q ((shift r q).2.mpr hr)
  simp only [schedule,split_block,(shift r _).1] at k
  obtain ⟨hc,hx,hz,ht⟩ := constant_signs _ _ _ _ k
  refine ⟨hc,?_⟩
  intro d hd
  rcases nonzero d hd with rfl | rfl | rfl
  · exact hx
  · exact hz
  · exact ht

theorem schedule_rigidity (w : Weights) (c : Int) :
    (∀ p q : G, p ≠ q → schedule w p q = c) ↔ c = 0 ∧ byDifference w := by
  constructor
  · intro h
    refine ⟨(vanish w c h gX (by decide)).1,?_⟩
    intro x y hxy
    have aux : ∀ x y : G, x ≠ y → add x y ≠ zero ∧
        add x (add x y) = y ∧ add zero (add x y) = add x y := by decide
    obtain ⟨hd,e,k⟩ := aux x y hxy
    have e' := (walsh_zero (fun z => w z (add z (add x y)))).mp
      (fun r hr => (vanish w c h r hr).2 _ hd) x
    simpa only [e,k] using e'
  · rintro ⟨rfl,h⟩ p q hpq
    have aux : ∀ x d : G, d ≠ zero → x ≠ add x d ∧
        add x (add x d) = d ∧ add zero d = d := by decide
    have hr : add p q ≠ zero := (show ∀ p q : G, p ≠ q → add p q ≠ zero by decide) p q hpq
    have v (d : G) (hd : d ≠ zero) : blockScore w p q d = 0 := by
      have eq : ∀ x, w x (add x d) = w zero (add zero d) := by
        intro x
        obtain ⟨ne,e,k⟩ := aux x d hd
        rw [h x (add x d) ne,e,k]
      rw [split_block,(walsh_zero _).mpr eq _ hr]
      simp [signed]
    rw [schedule,v gX (by decide),v gZ (by decide),v gXZ (by decide)]
    rfl

end SharedProbe.Charge
#print axioms SharedProbe.Charge.schedule_rigidity
