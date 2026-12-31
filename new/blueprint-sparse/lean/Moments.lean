import Init
namespace Moments
set_option autoImplicit false
set_option maxHeartbeats 1000000
/- The only properties of field multiplication needed in the proof.
   The site action is multiplication by its field label. All actions
   commute, and two distinct labels have an injective difference.
   This is a parameterized theorem, not a new evaluation primitive. -/
structure Coeff (I F : Type) where
  z : F
  plus : F → F → F
  act : I → F → F
  rz : ∀ v, plus v z = v
  lz : ∀ v, plus z v = v
  dbl : ∀ v, plus v v = z
  swap : ∀ v w p r, plus (plus v w) (plus p r) = plus (plus v p) (plus w r)
  cancel : ∀ v w r, plus v r = plus w r → v = w
  az : ∀ i, act i z = z
  dist : ∀ i v w, act i (plus v w) = plus (act i v) (act i w)
  commute : ∀ i j v, act i (act j v) = act j (act i v)
  inj : ∀ i j v w, i ≠ j → plus (act i v) (act j v) = plus (act i w) (act j w) → v=w

namespace Coeff
variable {I F : Type} (K : Coeff I F)

/-- x_i raised to j times the coefficient f(i) in the field case. -/
def term (f : I → F) (i : I) : Nat → F
  | 0 => f i
  | j+1 => K.act i (term f i j)
def sample (f : I → F) (j : Nat) : List I → F
  | [] => K.z
  | i::L => K.plus (K.term f i j) (sample f j L)
def diff (i : I) (f : I → F) (x : I) := K.plus (K.act x (f x)) (K.act i (f x))
theorem elimTerm (i : I) (f : I → F) (x : I) (j : Nat) :
    K.term (K.diff i f) x j =
    K.plus (K.term f x (j+1)) (K.act i (K.term f x j)) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [term,ih,K.dist,K.commute x i]; rfl
theorem elimList (i : I) (f : I → F) (L : List I) (j : Nat) :
    K.sample (K.diff i f) j L =
    K.plus (K.sample f (j+1) L) (K.act i (K.sample f j L)) := by
  induction L with
  | nil => rw [sample,sample,sample,K.az,K.rz]
  | cons x L ih =>
    rw [sample,K.elimTerm,ih,K.swap,sample,sample,K.dist]
theorem vanishes (f : I → F) (i : I) (h : f i=K.z) (j : Nat) :
    K.term f i j = K.z := by
  induction j with
  | zero => exact h
  | succ j ih => rw [term,ih,K.az]
theorem withoutHead (i : I) (f : I → F) (L : List I) (j : Nat) :
    K.sample (K.diff i f) j L =
    K.plus (K.sample f (j+1) (i::L)) (K.act i (K.sample f j (i::L))) := by
  rw [←K.elimList,sample,K.vanishes _ i (K.dbl _),K.lz]
theorem sameZero (f g : I → F) (L : List I) (h : ∀ x, x ∈ L → f x = g x) :
    K.sample f 0 L = K.sample g 0 L := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    rw [sample,sample,term,term,h x (by simp),ih (fun x hx => h x (by simp [hx]))]

/-- Eliminate one site at a time, shrinking the required sample count by one. -/
theorem separate (L : List I) (nd : L.Nodup) (f g : I → F)
    (eq : ∀ j, j<L.length → K.sample f j L = K.sample g j L) :
    ∀ x, x ∈ L → f x=g x := by
  induction L generalizing f g with
  | nil => simp
  | cons x L ih =>
    obtain ⟨fresh,nd⟩ := List.nodup_cons.mp nd
    have tail := ih nd (K.diff x f) (K.diff x g) (by
      intro j hj
      rw [K.withoutHead,K.withoutHead,eq (j+1) (by simp [hj]),eq j (by simp; omega)])
    have rest (i : I) (hi : i ∈ L) : f i = g i :=
      K.inj i x _ _ (fun h => fresh (h ▸ hi)) (tail i hi)
    intro i hi
    rcases List.mem_cons.mp hi with p|p
    · subst i
      have h := eq 0 (by simp)
      rw [sample,sample,term,term,K.sameZero _ _ _ rest] at h
      exact K.cancel _ _ _ h
    · exact rest i p

def weight [DecidableEq F] (f : I → F) (x : I) := decide (f x ≠ K.z)
def keep [DecidableEq F] (f g : I → F) (x : I) := K.weight f x || K.weight g x
theorem filter [DecidableEq F] (f : I → F) (p : I → Bool)
    (zero : ∀ x, p x=false → f x=K.z) (L : List I) (j : Nat) :
    K.sample f j (L.filter p) = K.sample f j L := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    cases h : p x with
    | true => simp [h,sample,ih]
    | false => simp [h,sample,ih,K.vanishes f x (zero x h),K.lz]
theorem unionSize (a b : I → Bool) (L : List I) :
    (L.filter (fun x => a x || b x)).length ≤
    (L.filter a).length + (L.filter b).length := by
  induction L with
  | nil => simp
  | cons x L ih =>
    cases h : a x <;> cases e : b x <;> simp only [List.filter_cons,h,e] <;>
      simp <;> omega

/-- Two distinct t-sparse functions on a finite list have different
    sample vectors among indices 0,...,2t-1. -/
theorem sparse [DecidableEq F] (t : Nat) (L : List I) (nd : L.Nodup) (f g : I → F)
    (hf : (L.filter (K.weight f)).length ≤ t) (hg : (L.filter (K.weight g)).length ≤ t)
    (eq : ∀ j, j<2*t → K.sample f j L = K.sample g j L) :
    ∀ x, x ∈ L → f x=g x := by
  have small : (L.filter (K.keep f g)).length ≤ 2*t :=
    Nat.le_trans (unionSize (K.weight f) (K.weight g) L) (by omega)
  have none (x : I) (h : K.keep f g x=false) : f x=K.z ∧ g x=K.z := by
    simpa [keep,weight] using h
  have p := K.separate (List.filter_sublist.nodup nd) f g (L:=L.filter (K.keep f g))
    (by intro j hj
        rw [K.filter f _ (fun x h => (none x h).1),K.filter g _ (fun x h => (none x h).2)]
        exact eq j (Nat.lt_of_lt_of_le hj small))
  intro x hx
  cases h : K.keep f g x with
  | true => exact p x (List.mem_filter.mpr ⟨hx,h⟩)
  | false => exact (none x h).1.trans (none x h).2.symm

#print axioms separate
#print axioms sparse
end Coeff
end Moments
