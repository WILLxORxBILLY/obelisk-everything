import Std
/- Boolean pullback on a relation of actual binary trials.
   External columns, if any, are grouped by the same physical block. -/
namespace Affine
set_option autoImplicit false
variable {P I : Type}

abbrev Space (X : Type) := (X → Bool) → Prop
def add {X : Type} (x y : X → Bool) := fun i => (x i ^^ y i)
structure Linear (S : Space P) : Prop where
  zero : S (fun _ => false)
  sum : ∀ f g, S f → S g → S (add f g)

structure Ports (P I : Type) where
  source : Space P
  external : Space I
  left : I → P
  right : I → P
  out : I → P

variable (D : Ports P I)
def fits (S : Space P) (v : P → Bool) :=
  ∃ u f g, D.external u ∧ S f ∧ S g ∧
    ∀ i, v (D.out i) = (u i ^^ f (D.left i) ^^ g (D.right i))
def keep (S : Space P) (v : P → Bool) := S v ∧ fits D S v
def incl (A B : Space P) := ∀ v, A v → B v

theorem monotone {A B : Space P} (le : incl A B) : incl (keep D A) (keep D B) := by
  rintro v ⟨p,u,f,g,b,c,d,e⟩
  exact ⟨le v p,u,f,g,b,le f c,le g d,e⟩

theorem linear {S : Space P} (H : Linear S) (E : Linear D.external) :
    Linear (keep D S) := by
  constructor
  · exact ⟨H.zero,_,_,_,E.zero,H.zero,H.zero,fun i => rfl⟩
  · rintro x y ⟨a,u,f,g,p,q,r,s⟩ ⟨b,u',f',g',p',q',r',s'⟩
    refine ⟨H.sum x y a b,_,_,_,E.sum _ _ p p',H.sum _ _ q q',H.sum _ _ r r',?_⟩
    intro i
    unfold add
    rw [s,s']
    simp only [Bool.xor_assoc, Bool.xor_left_comm, Bool.xor_comm]

def rounds : Nat → Space P
  | 0 => D.source
  | n+1 => keep D (rounds n)
theorem decreasing (n : Nat) : incl (rounds D (n+1)) (rounds D n) :=
  fun _ h => h.1
theorem contained {S : Space P} (h : incl S D.source)
    (k : ∀ v, S v → fits D S v) (n : Nat) : incl S (rounds D n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact fun v p => monotone D ih v ⟨p,k v p⟩

theorem stationary {n : Nat} (eq : rounds D n = rounds D (n+1)) :
    ∀ v, rounds D n v → fits D (rounds D n) v := by
  intro v h
  have k : rounds D (n+1) v := eq ▸ h
  exact k.2

def mask {X : Type} (f : X → Bool) : List X → Bool
  | [] => false
  | i::l => f i ^^ mask f l
theorem tested {S : Space P} {v : P → Bool} (ok : fits D S v) (ids : List I)
    (e : ∀ u, D.external u → mask u ids = false)
    (l : ∀ f, S f → mask (f ∘ D.left) ids = false)
    (r : ∀ g, S g → mask (g ∘ D.right) ids = false) :
    mask (v ∘ D.out) ids = false := by
  obtain ⟨u,f,g,a,b,c,h⟩ := ok
  have k (t : List I) : mask (v ∘ D.out) t =
      (mask u t ^^ mask (f ∘ D.left) t ^^ mask (g ∘ D.right) t) := by
    induction t with
    | nil => rfl
    | cons i t ih =>
      rw [mask,ih,mask,mask,mask]
      simp only [Function.comp_apply,h,Bool.xor_assoc, Bool.xor_left_comm, Bool.xor_comm]
  rw [k,e _ a,l _ b,r _ c]
  rfl
end Affine
#print axioms Affine.monotone
#print axioms Affine.linear
#print axioms Affine.decreasing
#print axioms Affine.contained
#print axioms Affine.stationary
#print axioms Affine.tested
