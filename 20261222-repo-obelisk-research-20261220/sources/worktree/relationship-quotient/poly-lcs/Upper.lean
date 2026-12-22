import Base
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
open ObeliskV6.Analysis.DetectorTransfer.Devices
namespace Poly
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000
variable {k n : ℕ}

def ok (x y : Digit) (p : Bool) : Bool :=
  ((index x == 0 || index y == 0) && pairing (transform x) (transform y) == p &&
   bit (label x) (label y) == p) || (x == 362 && y == 134 && !p)

def okBox (r : Box) : Bool :=
  let (a,b,c,d) := r
  ok a b false && ok c d false && ok a c false && ok b d false && ok a d true && ok c b true

theorem table : (pairs.all fun r => ok r.1 r.2 false) = true ∧ boxes.all okBox = true := by
  decide +kernel

theorem frame : (362,134,492) ∈ seed := by
  apply List.mem_of_mem_drop (i := 1068)
  decide +kernel

theorem rev {a : Digit → Op n} (h : SeedLaw a) (x y z) (e : a x * a y = a z) :
    a y * a x = a z := by
  simpa only [conjTranspose_mul,h.herm] using congrArg Matrix.conjTranspose e

theorem shift {X Y : Op n} {p : Bool} (e : Signs X Y p) (u v : Bool) :
    Signs (signed u X) (signed v Y) p := by
  unfold Signs at *
  cases u <;> cases v <;> cases p <;> simp [signed] at e ⊢ <;> simp [e]

theorem spinPair (x y : Digit) (h : index x = 0 ∨ index y = 0) :
    Signs (spin64 x) (spin64 y) (pairing (transform x) (transform y)) := by
  have s : Signs (localSpin x) (localSpin y) false := by
    rcases h with e|e <;> simp [localSpin,spinAt,e,Signs,signed]
  have t := shift ((ObeliskV6.Analysis.DetectorTransfer.Devices.word_sign (transform x)
    (transform y)).tensor_pair s) (minusSpin x) (minusSpin y)
  simpa only [Bool.xor_false,spin64,base] using t

theorem both (x y : Digit) (p : Bool) (h : ok x y p = true) :
    Signs (spin64 x) (spin64 y) p ∧ Signs (pauli128 x) (pauli128 y) p := by
  simp only [ok,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,show ∀ b : Bool, ((!b) = true) ↔ b = false by decide] at h
  rcases h with ⟨⟨s,t⟩,u⟩|⟨⟨rfl,rfl⟩,rfl⟩
  · exact ⟨t ▸ spinPair x y s,u ▸ pauli_sign x y⟩
  · have f {d : ℕ} {a : Digit → Op d} (l : SeedLaw a) :
        Signs (a 362) (a 134) false := by
      have e := l.row _ _ _ frame
      exact e.trans (rev l _ _ _ e).symm
    exact ⟨f spin_law,f pauli_law⟩

def liftAt (k : ℕ) (a : Digit → Op n) (u : Lab k) : Op (n^k) := power a (pureAt u.1 u.2)
theorem liftSign {a : Digit → Op n} (h : SeedLaw a) (i : Fin k) (x y : Digit)
    (p : Bool) (e : Signs (a x) (a y) p) :
    Signs (liftAt k a (i,x)) (liftAt k a (i,y)) p := by
  let c (j : Fin k) := if j=i then p else false
  have eq : xorAll k c = p := (single_bit c i (fun j ne => ite_eq_right ne)).trans (ite_eq_left rfl)
  rw [← eq]
  apply signs_stack
  intro j
  by_cases q : j = i
  · simpa [pureAt,c,q] using e
  · simp [pureAt,c,q,h.zero,Signs,signed]

theorem build (k : ℕ) {a : Digit → Op n} (h : SeedLaw a)
    (signs : ∀ x y p, ok x y p = true → Signs (a x) (a y) p) : Sol (liftAt k a) := by
  have l := power_law (k := k) h
  refine ⟨fun i => ?_,fun _ => l.herm _,fun _ => l.inv _,?_,?_,?_,?_⟩
  · have e : pureAt i 0 = fun _ => 0 := by funext j; simp [pureAt]
    simpa only [liftAt,e] using l.zero
  · intro i x y z t
    have e := l.row _ _ _ (.localRow i x y z t)
    exact ⟨e,by simpa only [conjTranspose_mul,l.herm,liftAt,signed,Bool.false_eq_true,ite_false] using congrArg Matrix.conjTranspose e⟩
  · intro i j ne x y
    unfold liftAt power
    rw [mul_stack,mul_stack]
    apply congrArg (stack n k)
    funext r
    by_cases e : r = i
    · simp [pureAt,e,ne,h.zero]
    · simp [pureAt,e,h.zero]
  · intro i x y hm
    have g := signs x y false (List.all_eq_true.mp table.1 (x,y) hm)
    exact ⟨_,rfl,(show _ = _ from liftSign h i _ _ _ g).symm⟩
  · intro i x y z w hm
    have b := List.all_eq_true.mp table.2 (x,y,z,w) hm
    simp only [okBox,Bool.and_eq_true] at b
    obtain ⟨⟨⟨⟨⟨ab,cd⟩,ac⟩,bd⟩,ad⟩,cb⟩ := b
    have go := fun u v p e => liftSign h i u v p (signs u v p e)
    exact grid (go x y false ab) (go z w false cd) (go x z false ac)
      (go y w false bd) (go x w true ad) (go z y true cb)

theorem unitary (k : ℕ) : Sol (liftAt k spin64) :=
  build k spin_law (fun x y p h => (both x y p h).1)

theorem largeSol (k : ℕ) : Sol (liftAt k pauli128) :=
  build k pauli_law (fun x y p h => (both x y p h).2)

-- Any common parenthesisation of signed single-qubit Pauli tensors.
inductive Shape : ℕ → Type
  | scalar : Shape 1
  | qubit : Shape 2
  | prod {d r} : Shape d → Shape r → Shape (d*r)
  | phase {d} : Shape d → Shape d

def Has : {d : ℕ} → Shape d → Op d → Prop
  | _,.scalar,X => X = 1
  | _,.qubit,X => ∃ u, X = digitQ u
  | _,.prod s t,X => ∃ A B, Has s A ∧ Has t B ∧ X = tensor A B
  | _,.phase s,X => ∃ p A, Has s A ∧ X = signed p A

theorem sign_of_has {s : Shape n} {X Y : Op n} (x : Has s X) (y : Has s Y) :
    ∃ e, Signs X Y e := by
  induction s with
  | scalar =>
    simp only [Has] at x y
    subst X Y
    exact ⟨false,rfl⟩
  | qubit =>
    obtain ⟨a,rfl⟩ := x
    obtain ⟨b,rfl⟩ := y
    exact ⟨_,digit_sign a b⟩
  | prod s t ih jh =>
    obtain ⟨A,B,a,b,rfl⟩ := x
    obtain ⟨C,D,c,d,rfl⟩ := y
    obtain ⟨_,u⟩ := ih a c
    obtain ⟨_,v⟩ := jh b d
    exact ⟨_,u.tensor_pair v⟩
  | phase s ih =>
    obtain ⟨p,A,a,rfl⟩ := x
    obtain ⟨q,B,b,rfl⟩ := y
    obtain ⟨_,u⟩ := ih a b
    exact ⟨_,shift u p q⟩

def Pauli (a : Lab k → Op n) := ∃ s : Shape n, ∀ x, Has s (a x)
theorem pauliCentral {a : Lab k → Op n} (sol : Sol a) (p : Pauli a) : Central a := by
  obtain ⟨s,h⟩ := p
  intro x y z
  obtain ⟨e,u⟩ := sign_of_has (h x) (h y)
  rw [scalar_comm (sol.inv x) (sol.inv y) u]
  cases e <;> simp [signed]

open Shape in
def seven : Shape 128 :=
  phase (prod (prod (prod (prod (prod qubit qubit) qubit) qubit) qubit) (prod qubit qubit))

theorem localPauli (x : Digit) : Has seven (pauli128 x) := by
  let t := transform x
  let u := aux (index x)
  have q (v : Plane) : Has .qubit (digitQ v) := ⟨v,rfl⟩
  have p {d r : ℕ} {s : Shape d} {b : Shape r} {A : Op d} {B : Op r}
      (ha : Has s A) (hb : Has b B) : Has (.prod s b) (tensor A B) :=
    ⟨A,B,ha,hb,rfl⟩
  exact ⟨minusPair x,_,p (p (p (p (p (q (t.b0,t.b1)) (q (t.b2,t.b3))) (q (t.b4,t.b5)))
    (q (t.b6,t.b7))) (q (t.b8,t.b9))) (p (q u.1) (q u.2)),rfl⟩

def many : (k : ℕ) → Shape (128^k)
  | 0 => .scalar
  | k+1 => .prod (many k) seven

theorem stacked (u : Fin k → Digit) :
    Has (many k) (stack 128 k (fun i => pauli128 (u i))) := by
  induction k with
  | zero => rfl
  | succ k ih => exact ⟨_,_,ih (fun i => u i.succ),localPauli (u 0),rfl⟩

theorem upper (k : ℕ) : Pauli (liftAt k pauli128) :=
  ⟨many k,fun x => stacked (pureAt x.1 x.2)⟩
#print axioms table
#print axioms frame
#print axioms rev
#print axioms shift
#print axioms spinPair
#print axioms both
#print axioms liftSign
#print axioms build
#print axioms unitary
#print axioms largeSol
#print axioms sign_of_has
#print axioms pauliCentral
#print axioms localPauli
#print axioms stacked
#print axioms upper
end
end Poly
