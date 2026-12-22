import FirstContact
namespace Dihedral
open Direction
variable {X : Type}
abbrev Perm (X : Type) := Equiv.Perm X
def holds (P : X → Prop) (g : Perm X) (k : ℤ) := safe P ⇑(g^k)
lemma identity (P : X → Prop) (g : Perm X) : holds P g 0 := by
  unfold holds;rw [zpow_zero];exact fun _ p => p
lemma add {P : X → Prop} {g : Perm X} {a b : ℤ}
    (ha : holds P g a) (hb : holds P g b) : holds P g (a+b) := by
  unfold holds;rw [zpow_add]
  exact fun _ h => ha _ (hb _ h)
lemma scale {P : X → Prop} {g : Perm X} {k : ℤ} (h : holds P g k) (n : ℕ) :
    holds P g ((n:ℤ)*k) := by
  induction n with
  | zero => simpa using identity P g
  | succ n ih => rw [Nat.cast_succ,add_mul,one_mul];exact add ih h
theorem signed {P : X → Prop} {g : Perm X} {k d : ℤ} (a : holds P g k)
    (w : writes P ⇑(g^k)) (b : holds P g d) (opposite : k*d < 0) : False := by
  have back : holds P g (-k) := by
    by_cases pos : 0 < k
    · have m : d < 0 := lt_of_not_ge (fun e => (not_lt_of_ge (mul_nonneg pos.le e)) opposite)
      have t := add (scale a (-d-1).toNat) (scale b k.toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ -d-1),Int.toNat_of_nonneg pos.le,
        show (-d-1)*k+k*d = -k by ring] at t
      exact t
    · have m : 0 < d := lt_of_not_ge (fun e => (not_lt_of_ge
        (mul_nonneg_of_nonpos_of_nonpos (le_of_not_gt pos) e)) opposite)
      have t := add (scale a (d-1).toNat) (scale b (-k).toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ d-1),Int.toNat_of_nonneg (by omega : 0 ≤ -k),
        show (d-1)*k+-k*d = -k by ring] at t
      exact t
  obtain ⟨x,l,r⟩ := w
  have q := back _ r
  rw [zpow_neg] at q
  change P ((g ^ k).symm ((g ^ k) x)) at q
  rw [Equiv.symm_apply_apply] at q
  exact l q
theorem positive {P : X → Prop} {g : Perm X} (h : arrow P g) (k : ℤ) :
    holds P g k ↔ 0 ≤ k := by
  have e : holds P g 1 := by unfold holds;rw [zpow_one];exact h.1
  constructor
  · intro a;by_contra! b
    exact signed e (by rw [zpow_one];exact h.2) a (by simpa using b)
  · intro a;simpa [Int.toNat_of_nonneg a] using scale e k.toNat
def port (F : Bool → X → X) (h : Return.involutions F) (b : Bool) : Perm X :=
  ⟨F b,F b,h b,h b⟩
variable (F : Bool → X → X) (h : Return.involutions F)
def rot := port F h true * port F h false
def odd (k : ℤ) := (rot F h)^k * port F h false
def eval : List Bool → Perm X
  | [] => 1
  | b::w => port F h b * eval w
lemma reflection (b : Bool) (k : ℤ) :
    port F h b * rot F h ^ k = rot F h ^ (-k) * port F h b := by
  have e : SemiconjBy (port F h b) (rot F h) (rot F h)⁻¹ := by
    apply Equiv.ext;intro x
    change F b (F true (F false x)) = F false (F true (F b x))
    cases b <;> simp [h true _]
  rw [zpow_neg,← inv_zpow];exact e.zpow_right k
lemma invol (b : Bool) : port F h b * port F h b = 1 := Equiv.ext (h b)
lemma normal (w : List Bool) : (∃ k : ℤ, eval F h w = rot F h ^ k) ∨
    (∃ k, eval F h w = odd F h k) := by
  induction w with
  | nil => left;exact ⟨0,by rw [eval,zpow_zero]⟩
  | cons b w ih =>
    have head : ∃ d : ℤ, port F h b = rot F h ^ d * port F h false := by
      cases b
      · exact ⟨0,by rw [zpow_zero,one_mul]⟩
      · exact ⟨1,by rw [zpow_one,rot,mul_assoc,invol,mul_one]⟩
    obtain ⟨d,t⟩ := head
    rcases ih with ⟨k,hk⟩|⟨k,hk⟩
    · right;refine ⟨d + -k,?_⟩
      rw [eval,hk,t,mul_assoc,reflection,← mul_assoc,← zpow_add];rfl
    · left;refine ⟨d + -k,?_⟩
      rw [eval,hk,odd,t,← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
        mul_assoc,invol,mul_one,zpow_add]
theorem oddInvolution (k : ℤ) : Function.Involutive (odd F h k) := by
  have eq : odd F h k * odd F h k = 1 := by
    unfold odd
    rw [← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
      mul_assoc,invol,mul_one,← zpow_add,add_neg_cancel,zpow_zero]
  exact fun u => DFunLike.congr_fun eq u
lemma reverses (k z : ℤ) (x : X) :
    (rot F h ^ z) (odd F h k ((rot F h ^ z) x)) = odd F h k x := by
  have eq : rot F h ^ z * odd F h k * rot F h ^ z = odd F h k := by
    unfold odd
    rw [mul_assoc, mul_assoc,reflection,← mul_assoc,← mul_assoc,← zpow_add,← zpow_add,
      show z+k+ -z=k by omega]
  exact DFunLike.congr_fun eq x
theorem everyReflection (P : X → Prop) (z : ℤ) (a : arrow P ⇑(rot F h ^ z)) (k : ℤ) :
    ∃ y, Function.Injective (fun n : ℕ => (⇑(rot F h ^ z))^[n] y) ∧
      ∀ n, resets P (odd F h k) ((⇑(rot F h ^ z))^[n] y) :=
  infinity P _ _ (rot F h ^ z).bijective (oddInvolution F h k) (reverses F h k z) a
theorem exactMenu (P : X → Prop) (a : arrow P (rot F h)) (w : List Bool) :
    safe P (eval F h w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval F h w = rot F h ^ k := by
  constructor
  · intro p
    rcases normal F h w with ⟨k,e⟩ | ⟨k,e⟩
    · rw [e] at p;exact ⟨k,(positive a k).mp p,e⟩
    · obtain ⟨y,_,reset⟩ := everyReflection F h P 1 (by rw [zpow_one];exact a) k
      rw [e] at p
      exact ((reset 0).2 (p _ (reset 0).1)).elim
  · rintro ⟨k,e,t⟩;rw [t];exact (positive a k).mpr e
