import Translate
import Mathlib.Data.Fintype.Pi

namespace Passage
open ForkBeal Matrix
set_option autoImplicit false
variable {X I : Type} [Fintype X] [Fintype I] {A : Bank X}
         {add : X → X → X} {o : X} {s : Nat} {O : I → Wire X}

def decode (d : (I → Bool) → K) (q : I → Wire X) (x : X) := d (fun i => q i x)

theorem freeBound (d : (I → Bool) → K) (h : ∀ a, A a → affineAt add o a)
    (out : ∀ i, Free A (O i)) :
    (tr add (decode d O)).rank ≤ 2 ^ Fintype.card I := by
  classical
  let m := fun x i => O i x
  let T : Matrix (I → Bool) (I → Bool) K :=
    Matrix.of fun a b => d (fun i => (a i ^^ b i) ^^ O i o)
  have eq : tr add (decode d O) = T.submatrix m m := by
    ext x y
    exact congrArg d (funext fun i => affineFree h (out i) x y)
  rw [eq]
  exact (rank_submatrix_le T m m).trans (T.rank_le_card_width.trans (by
    rw [Fintype.card_fun,Fintype.card_bool]))

/-- The same bound holds for every decoder, in particular the indicator
    of each record and every joint test of a word determined by the panel. -/
theorem translationBound (d : (I → Bool) → K) (h : ∀ a, A a → affineAt add o a)
    (prog : Can A s O) :
    (tr add (decode d O)).rank ≤ 2 ^ (Fintype.card I + s) := by
  induction s generalizing X with
  | zero =>
    cases prog with
    | done out => exact freeBound d h out
  | succ s ih =>
    cases prog with
    | @pay _ _ _ u v hu hv t =>
      let op : X × Bool → X × Bool → X × Bool :=
        fun p q => (add p.1 q.1,p.2 ^^ q.2)
      let B : Bank (X × Bool) := affineAt op (o,false)
      let i := fun x => (x,change u v x)
      have l : Pull i (adjoin A (change u v)) B := by
        rintro z (m|rfl)
        · exact ⟨fun x => z x.1,.raw (fun x y => h z m x.1 y.1), fun _ => rfl⟩
        · exact ⟨Prod.snd,.raw (fun x y => (Bool.xor_false _).symm),fun _ => rfl⟩
      obtain ⟨R,q,eq⟩ := pullProgram l t
      have e : decode d O = fun x => decode d R (x,change u v x) :=
        funext fun x => congrArg d (funext fun j => (eq j x).symm)
      rw [e,Nat.add_succ,pow_succ,Nat.mul_comm]
      have m : (lifted add (decode d R)).rank ≤ 2 ^ (Fintype.card I + s) :=
        ih (add:=op) (o:=(o,false)) (fun _ a => a) q
      exact (double (affineFree h hu) (affineFree h hv) _).trans (Nat.mul_le_mul_left _ m)

#print axioms freeBound
#print axioms translationBound
end Passage
