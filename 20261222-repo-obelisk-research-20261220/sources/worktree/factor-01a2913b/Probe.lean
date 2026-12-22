import Obelisk

namespace Contact
open Obelisk Obelisk.One
open ObeliskV6.Fusion.Ising
open Obelisk.Readings.Pairing.PairingIsing
open Obelisk.BinarySign

-- The port-only axiom has a model on a singleton. No distinct triple is forced.
theorem singleton : Axiom (fun _ _ x : Unit => x) := by
  intro a b c r t u v p q x y z ab
  exact (ab (Subsingleton.elim _ _)).elim

theorem harmonic_unique {P : Type} {H : Op P} (law : Axiom H)
    (a b e : P) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) :
    let d := s H a b e
    d ≠ s H a e b ∧ d ≠ s H b e a := by
  have h := (law.fourth a b e ab ae be).2.2.2.2.2.2
  have k := (law.fourth b a e ab.symm be ae).2.2.2.2.2.2
  exact ⟨h, by rw [((axiom_iff H).mp law).sym a b e]; exact k⟩

theorem multiplicity :
    sumL (fun u => fus L.N L.N u * fus u L.N L.N) = 2 ∧
    sumL (fun u => fus L.N L.N u * fus L.N u L.N) = 2 := by
  obtain ⟨a,b,c,_⟩ := N_N_two
  simp only [sumL,a,b,c]
  decide +kernel

theorem incident_sign {n : Nat} (j : Fin n) (k : Fin (n+1)) (h : Incident j k)
    (f : State n) (x : Cube n) :
    X j (Z k f) x = -(Z k (X j f) x) := by
  simp only [X,Z,bondSign_flip,ite_eq_left h]
  grind

theorem concrete : Incident (0 : Fin 1) (0 : Fin 2) := Or.inl rfl

-- Projective commutation readings. The symmetry uses XOR and the diagonal is zero.
def chi {n} (p q : Word n) := dot p.z q.x ^^ dot q.z p.x

theorem cmp {n} (p q r : Word n) :
    chi (p.mul q) r = (chi p r ^^ chi q r) := by
  simp only [chi,Word.mul,dot_left,dot_right]
  exact xor_shuffle _ _ _ _

def prod {n} (a b : Word n) : Bool × Bool → Word n
  | (false,false) => ⟨fun _ => false, fun _ => false, 0⟩
  | (true,false) => a
  | (false,true) => b
  | (true,true) => a.mul b

def readPair {n} (a b x : Word n) := (chi x b,chi x a)

theorem diagonal {n} (a : Word n) : chi a a = false := by
  unfold chi; cases dot a.z a.x <;> rfl

theorem swap {n} (a b : Word n) : chi b a = chi a b := by
  unfold chi; cases dot a.z b.x <;> cases dot b.z a.x <;> rfl

theorem nullDot {n} (a : Mask n) : dot (fun _ => false) a = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [dot,crossing_eq_and,Bool.false_and,ih]; rfl

theorem pair_read {n} (a b : Word n) (h : chi a b = true) (t : Bool × Bool) :
    readPair a b (prod a b t) = t := by
  rcases t with ⟨x,y⟩
  cases x <;> cases y
  · simp only [readPair,prod,chi,dot_symm b.z (fun _ => false),
      dot_symm a.z (fun _ => false),nullDot]; rfl
  all_goals simp only [readPair,prod,cmp,diagonal,swap a b,h] <;> rfl

theorem exactPair {n} (a b : Word n) (h : chi a b = true) :
    ∃ dec : {z // ∃ x, readPair a b (prod a b x) = z} → Bool × Bool,
      ∀ x, dec ⟨readPair a b (prod a b x),x,rfl⟩ = x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => readPair a b (prod a b x)) (fun x => x)).mpr
  intro x y e
  simpa only [pair_read a b h,id] using e

theorem active : chi (n:=1) ⟨fun _ => true,fun _ => false,0⟩
    ⟨fun _ => false,fun _ => true,0⟩ = true := by decide +kernel

-- Every composite agrees with one of the four normal forms on every probe.
def px (u v : Bool × Bool) : Bool × Bool := (u.1 ^^ v.1, u.2 ^^ v.2)
theorem linear {n} (a b r : Word n) (u v : Bool × Bool) :
    chi (prod a b (px u v)) r = chi ((prod a b u).mul (prod a b v)) r := by
  have z : chi (prod a b (false,false)) r = false := by
    simp only [prod,chi,dot_symm r.z (fun _ => false),nullDot]; rfl
  have t : chi (prod a b (true,true)) r = (chi a r ^^ chi b r) := cmp _ _ _
  have l : chi (prod a b (true,false)) r = chi a r := rfl
  have k : chi (prod a b (false,true)) r = chi b r := rfl
  rcases u with ⟨i,j⟩
  rcases v with ⟨m,o⟩
  cases i <;> cases j <;> cases m <;> cases o <;>
    simp only [px,Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,cmp,z,t,l,k] <;>
    cases chi a r <;> cases chi b r <;> rfl

abbrev Point := Bool × Bool
def pair (u v : Point) := (u.1 && v.2) ^^ (u.2 && v.1)
def cut (u v w : Point) : Point := if pair v w then u else (false,false)
theorem complement : ∀ u v : Point, u ≠ (false,false) → v ≠ (false,false) → u ≠ v →
    ∀ w : Point, px (cut u v w) (cut v u w) = w ∧
      cut u v (cut u v w) = cut u v w ∧ cut u v (cut v u w) = (false,false) := by
  intro ⟨i,j⟩ ⟨k,l⟩ h g e ⟨m,n⟩
  revert h g e
  cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> decide +kernel

#print axioms complement
#print axioms linear
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.Dynamics.Closure.ising_stochastic
#print axioms ObeliskV6.Bridges.PairingTemperleyLieb.e_adjacent_left
#print axioms ObeliskV6.Bridges.PairingIsingBraid.reidemeisterIII
#print axioms singleton
#print axioms harmonic_unique
#print axioms multiplicity
#print axioms incident_sign
#print axioms concrete
#print axioms cmp
#print axioms diagonal
#print axioms swap
#print axioms nullDot
#print axioms pair_read
#print axioms exactPair
#print axioms active
end Contact
