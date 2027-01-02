import TransportClasses

/-! Classification and composition of rational rank-one transports.
The index of a representative records support and loop character. -/
open ObeliskV6.Bridges.QuaternionClass (Q mul)
namespace TwistStudy.Memory
set_option maxHeartbeats 9000000

theorem support (p : Bool → Bool) (equiv : ∀ s g, p (site s g) = site (p s) g) :
    ∀ s, p s = (s ^^ p false) := by
  intro s
  have h := equiv false (sec s)
  cases s
  · simp
  · change p true = (p false ^^ true) at h
    simpa only [Bool.xor_comm] using h

theorem mul_valid {t e f : Bool} {u v : T} (p : Valid t e u) (q : Valid t f v) :
    Valid t (e ^^ f) (composeT e u v) := by
  intro s g h
  obtain ⟨m,hm⟩ := p s g h
  obtain ⟨n,hn⟩ := q (s ^^ e) g h
  have k : ∀ t e f a b, (factor t e a b + factor t f a b)%4 = factor t (e ^^ f) a b%4 := by decide
  obtain ⟨r,hr⟩ := fromNat _ _ (k t e f g h)
  refine ⟨m+n+r,?_⟩
  unfold composeT
  rw [show (site s h ^^ e) = site (s ^^ e) h by
    unfold site; simp only [Bool.xor_assoc,Bool.xor_comm (ObeliskV6.Bridges.QuaternionClass.y h == 1) e]]
  push_cast at *; grind

def Represents (t : Bool) (e : Bool) (u : T) (a : E) :=
  shift a = e ∧ Gauge u (canon t a)

theorem complete {t e : Bool} {u : T} (p : Valid t e u) : ∃ a, Represents t e u a := by
  let b : E := if e then 4 else 0
  have hb : shift b = e := by cases e <;> rfl
  have q := canonical t b
  rw [hb] at q
  obtain ⟨k,hk⟩ := (powers (diff p q)).2.2.2
  change u false 1 - canon t b false 1 = (k : Rat) at hk
  let r : Fin 4 := ⟨(k%4).toNat,by omega⟩
  have small : b.val ≤ 4 := by unfold b; split <;> decide
  let a : E := ⟨b.val + r.val,by omega⟩
  have he : shift a = e ∧ phase t a false 1 = phase t b false 1 + r.val := by
    have law : ∀ t e (r : Fin 4), ∀ a b : E, b = (if e then 4 else 0) →
        a.val = b.val + r.val → shift a = e ∧ phase t a false 1 = phase t b false 1 + r.val :=
      by decide +kernel
    exact law t e r a b rfl rfl
  have qa := canonical t a
  rw [he.1] at qa
  refine ⟨a,he.1,(gauge_iff p qa).mpr ⟨k/4,?_⟩⟩
  have ar : k = (r.val : Int) + 4*(k/4) := by unfold r; simp; omega
  have eq := congrArg (fun z : Int => (z : Rat)) ar
  unfold canon at *
  rw [he.2]; push_cast at *; grind

theorem unique {t e : Bool} {u : T} (p : Valid t e u) (a b : E)
    (ha : Represents t e u a) (hb : Represents t e u b) : a = b := by
  have qa := canonical t a
  have qb := canonical t b
  rw [ha.1] at qa; rw [hb.1] at qb
  obtain ⟨m,hm⟩ := (gauge_iff p qa).mp ha.2
  obtain ⟨n,hn⟩ := (gauge_iff p qb).mp hb.2
  have eq : ((phase t a false 1 : Int) : Rat) - ((phase t b false 1 : Int) : Rat) =
      ((4*(n-m) : Int) : Rat) := by unfold canon at *; push_cast; grind
  have k : (phase t a false 1 : Int) - phase t b false 1 = 4*(n-m) := by
    have e : (((phase t a false 1 : Int) - phase t b false 1 : Int) : Rat) = ((4*(n-m) : Int) : Rat) := by push_cast at *; exact eq
    exact congrArg Rat.num e
  have inj : ∀ t a b, shift a = shift b →
      phase t a false 1 %4 = phase t b false 1 %4 → a = b := by decide +kernel
  exact inj t a b (ha.1.trans hb.1.symm) (by omega)

theorem multiply {t : Bool} (a b : E) {u v : T}
    (p : Valid t (shift a) u) (q : Valid t (shift b) v)
    (hu : Gauge u (canon t a)) (hv : Gauge v (canon t b)) :
    Represents t (shift a ^^ shift b) (composeT (shift a) u v) (prod t a b) := by
  obtain ⟨k,hk⟩ := hu
  obtain ⟨l,hl⟩ := hv
  obtain ⟨m,hm⟩ := hk false 1
  obtain ⟨n,hn⟩ := hl (shift a) 1
  have loop : ∀ s, site s 1 = s := by decide
  rw [loop] at hm hn
  obtain ⟨he,h⟩ := loop_product t a b
  obtain ⟨r,hr⟩ := fromNat _ _ h
  have qc := canonical t (prod t a b)
  rw [he] at qc
  refine ⟨he,(gauge_iff (mul_valid p q) qc).mpr ⟨m+n+r,?_⟩⟩
  unfold composeT
  rw [Bool.false_xor]
  unfold canon at hm hn ⊢
  push_cast at *; grind

#print axioms support
#print axioms mul_valid
#print axioms complete
#print axioms unique
#print axioms multiply
end TwistStudy.Memory
