import ObeliskV6.Analysis.Substrate.CliffordDivisibility

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.CliffordDivisibility`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.CliffordDivisibility — `ObeliskV6/Analysis/Substrate/CliffordDivisibility.lean` -/

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.sw' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.sw

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.sw.{u_1} {R : Type u_1} [Ring R] {x y : R} (h : x * y = -(y * x))
  (t : R) : x * (y * t) = -(y * (x * t))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.sw

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.sq1' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.sq1

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.sq1.{u_1} {R : Type u_1} [Ring R] {x : R} (h : x * x = 1) (t : R) :
  x * (x * t) = t
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.sq1

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_comm' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_comm

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_comm.{u_1} {R : Type u_1} [Ring R] {a b x : R} (ha : a * a = 1)
  (hba : b * a = -(a * b)) (hxa : x * a = -(a * x)) : a * b * x * a = a * (a * b * x)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_comm

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_sq' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_sq

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_sq.{u_1} {R : Type u_1} [Ring R] {a b x : R} (ha : a * a = 1)
  (hb : b * b = 1) (hx : x * x = 1) (hba : b * a = -(a * b)) (hxa : x * a = -(a * x)) (hxb : x * b = -(b * x)) :
  a * b * x * (a * b * x) = -1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_sq

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_anti' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_anti

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_anti.{u_1} {R : Type u_1} [Ring R] {a b x y : R} (ha : a * a = 1)
  (hb : b * b = 1) (hba : b * a = -(a * b)) (hxa : x * a = -(a * x)) (hya : y * a = -(a * y)) (hxb : x * b = -(b * x))
  (hyb : y * b = -(b * y)) (hyx : y * x = -(x * y)) : a * b * x * (a * b * y) = -(a * b * y * (a * b * x))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.id_anti

/--
info: def ObeliskV6.Analysis.Substrate.CliffordDivisibility.plus.{u_1, u_2} : {K : Type u_1} →
  [inst : Field K] →
    {V : Type u_2} → [inst_1 : AddCommGroup V] → [inst_2 : Module K V] → Module.End K V → Submodule K V :=
fun {K : Type u_1} [Field K] {V : Type u_2} [AddCommGroup V] [Module K V] (A : Module.End K V) => (A - 1).ker
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.CliffordDivisibility.plus

/--
info: def ObeliskV6.Analysis.Substrate.CliffordDivisibility.minus.{u_1, u_2} : {K : Type u_1} →
  [inst : Field K] →
    {V : Type u_2} → [inst_1 : AddCommGroup V] → [inst_2 : Module K V] → Module.End K V → Submodule K V :=
fun {K : Type u_1} [Field K] {V : Type u_2} [AddCommGroup V] [Module K V] (A : Module.End K V) => (A + 1).ker
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.CliffordDivisibility.minus

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_plus' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_plus

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_plus.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] (A : Module.End K V) (v : V) :
  v ∈ ObeliskV6.Analysis.Substrate.CliffordDivisibility.plus A ↔ (A : V → V) v = v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_plus

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_minus' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_minus

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_minus.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] (A : Module.End K V) (v : V) :
  v ∈ ObeliskV6.Analysis.Substrate.CliffordDivisibility.minus A ↔ (A : V → V) v = -v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.mem_minus

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.halve' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.halve

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.halve.{u_1, u_2} {K : Type u_1} [Field K] (h2 : 2 ≠ 0) {V : Type u_2}
  [AddCommGroup V] [Module K V] [FiniteDimensional K V] (A B : Module.End K V) (hA : A * A = 1) (hB : B * B = 1)
  (hAB : A * B = -(B * A)) :
  Module.finrank K V = 2 * Module.finrank K ↥(ObeliskV6.Analysis.Substrate.CliffordDivisibility.plus A)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.halve

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_even' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_even

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_even.{u_1, u_2} {K : Type u_1} [Field K] [IsAlgClosed K]
  (h2 : 2 ≠ 0) (m : ℕ) (V : Type u_2) [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  (A : Fin (2 * m) → Module.End K V) :
  (∀ (i : Fin (2 * m)), A i * A i = 1) →
    (∀ (i j : Fin (2 * m)), i ≠ j → A i * A j = -(A j * A i)) → 2 ^ m ∣ Module.finrank K V
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_even

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_finrank' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_finrank

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_finrank.{u_1, u_2} {K : Type u_1} [Field K] [IsAlgClosed K]
  (h2 : 2 ≠ 0) (n : ℕ) {V : Type u_2} [AddCommGroup V] [Module K V] [FiniteDimensional K V] (A : Fin n → Module.End K V)
  (hsq : ∀ (i : Fin n), A i * A i = 1) (hanti : ∀ (i j : Fin n), i ≠ j → A i * A j = -(A j * A i)) :
  2 ^ (n / 2) ∣ Module.finrank K V
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_finrank

/--
info: 'ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_matrix_rat' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_matrix_rat

/--
info: ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_matrix_rat (n d : ℕ) (A : Fin n → Matrix (Fin d) (Fin d) ℚ)
  (hsq : ∀ (i : Fin n), A i * A i = 1) (hanti : ∀ (i j : Fin n), i ≠ j → A i * A j = -(A j * A i)) : 2 ^ (n / 2) ∣ d
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.CliffordDivisibility.dvd_matrix_rat
