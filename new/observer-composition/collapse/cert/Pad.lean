import Std
/- A state in the optimizer remembers the product outputs. All finite XORs
   of these and the pins are available. Constants depend on the contract. -/
namespace Pad
set_option autoImplicit false
abbrev Word (P : Type) := P → Bool
abbrev Bit (P : Type) := Word P → Bool
abbrev Bank (P : Type) := Bit P → Prop
variable {P : Type}
def input (p : P) : Bit P := fun x => x p
def zero : Word P := fun _ => false
def norm (f : Bit P) : Bit P := fun x => f x ^^ f zero
def add (u v : Bit P) : Bit P := fun x => u x ^^ v x
def mul (u v : Bit P) : Bit P := fun x => u x && v x
def insert (S : Bank P) (f : Bit P) : Bank P := fun g => S g ∨ g = f

inductive Free (a : Bool) (S : Bank P) : Bit P → Prop where
  | pin (p : P) : Free a S (input p)
  | one : a = true → Free a S (fun _ => true)
  | read {f} : S f → Free a S f
  | plus {u v} : Free a S u → Free a S v → Free a S (add u v)

inductive Paid (a : Bool) : Nat → Bank P → Prop where
  | init : Paid a 0 (fun _ => False)
  | step {k S u v} : Paid a k S → Free a S u → Free a S v →
      Paid a (k+1) (insert S (mul u v))

variable {a b : Bool} {S T : Bank P} {u v f : Bit P} {k : Nat}

theorem free_mono (h : Free a S f) (c : a = true → b = true)
    (sub : ∀ g, S g → T g) : Free b T f := by
  induction h with
  | pin p => exact .pin p
  | one y => exact .one (c y)
  | read x => exact .read (sub _ x)
  | plus _ _ i j => exact .plus i j

theorem padded (h : Paid false k S) : Paid true k S := by
  induction h with
  | init => exact .init
  | step _ u0 v0 ih =>
    exact .step ih (free_mono u0 (fun _ => rfl) (fun _ x => x))
                   (free_mono v0 (fun _ => rfl) (fun _ x => x))

theorem free_zero (h : Free false S f) (z : ∀ v, S v → v zero = false) :
    f zero = false := by
  induction h with
  | pin p => rfl
  | one y => contradiction
  | read x => exact z _ x
  | plus _ _ i j => simp [add,i,j]

theorem paid_zero (h : Paid false k S) : ∀ v, S v → v zero = false := by
  induction h with
  | init => exact fun _ h => False.elim h
  | step _ u0 v0 ih =>
    rintro _ (g|rfl)
    · exact ih _ g
    · simp [mul,free_zero u0 ih]

theorem free_norm (p : P) (h : Free true S f) (r : ∀ g, S g → Free false T (norm g)) :
    Free false T (norm f) := by
  induction h with
  | pin q =>
    have eq : norm (input q) = (input q : Bit P) := by
      funext w
      simp [norm,input,zero]
    rw [eq]
    exact .pin q
  | one =>
    have z : Free false T (add (input p) (input p)) := .plus (.pin p) (.pin p)
    have eq : norm (fun _ => true) = add (input p) (input p) := by
      funext w
      simp [norm,add]
    rw [eq]
    exact z
  | read y => exact r _ y
  | @plus l m _ _ i j =>
    have eq : norm (add l m) = add (norm l) (norm m) := by
      funext w
      simp only [norm,add,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]
    rw [eq]
    exact .plus i j

def inc (z : Bool) (f g : Bit P) : Bit P := if z then add f g else f

theorem inc_free (z : Bool) (hf : Free false T f) (hg : Free false T u) :
    Free false T (inc z f u) := by
  cases z
  · exact hf
  · exact .plus hf hg

theorem product_norm (u v : Bit P) : norm (mul u v) =
    inc (u zero) (inc (v zero) (mul (norm u) (norm v)) (norm u)) (norm v) := by
  funext w
  unfold norm mul inc add
  cases u zero <;> cases v zero <;> simp <;> cases u w <;> cases v w <;> rfl

theorem lower (p : P) (h : Paid true k S) :
    ∃ T : Bank P, Paid false k T ∧ ∀ g, S g → Free false T (norm g) := by
  induction h with
  | init => exact ⟨_,.init,fun _ h => False.elim h⟩
  | @step n R u v prev u0 v0 ih =>
    obtain ⟨T,tk,r⟩ := ih
    have l := free_norm p u0 r
    have m := free_norm p v0 r
    let U := insert T (mul (norm u) (norm v))
    have sub : ∀ g, T g → U g := fun _ y => Or.inl y
    refine ⟨U,.step tk l m,?_⟩
    rintro f (g|rfl)
    · exact free_mono (r f g) id sub
    · rw [product_norm]
      exact inc_free _ (inc_free _ (.read (Or.inr rfl)) (free_mono l id sub))
        (free_mono m id sub)

/-- With padding enabled, demand an extra row whose complete input and
    output are zero. One product bank serves every answer together. -/
def Job {I J : Type} (constants paddedRow : Bool) (k : Nat)
    (x : I → Word P) (y : J → I → Bool) : Prop :=
  ∃ S, Paid constants k S ∧ ∀ j, ∃ g, Free constants S g ∧
    (∀ i, g (x i) = y j i) ∧ (paddedRow = true → g zero = false)

theorem pad_iff {I J : Type} (p : P) (x : I → Word P) (y : J → I → Bool) :
    Job false false k x y ↔ Job true true k x y := by
  constructor
  · rintro ⟨S,c,outputs⟩
    refine ⟨S,padded c,?_⟩
    intro j
    obtain ⟨f,h,ok,_⟩ := outputs j
    exact ⟨_,free_mono h (fun _ => rfl) (fun _ t => t),ok,fun _ => free_zero h (paid_zero c)⟩
  · rintro ⟨S,c,outputs⟩
    obtain ⟨T,d,r⟩ := lower p c
    refine ⟨T,d,?_⟩
    intro j
    obtain ⟨f,h,ok,z⟩ := outputs j
    refine ⟨_,free_norm p h r,?_,by simp⟩
    intro i
    simp [norm,ok,z rfl]
end Pad
#print axioms Pad.padded
#print axioms Pad.paid_zero
#print axioms Pad.free_norm
#print axioms Pad.product_norm
#print axioms Pad.lower
#print axioms Pad.pad_iff
namespace Pad
set_option autoImplicit false
variable {P : Type} {S : Bank P} {k : Nat}
def Linear (f : Bit P) := Free false (fun _ => False) f
def Vanish (l : List (Bit P)) (x : Word P) := ∀ f ∈ l, f x = false
def Hits (support : Word P → Prop) (l : List (Bit P)) :=
  (∀ f ∈ l, Linear f) ∧ ∀ x, support x → ¬ Vanish l x

theorem linearize (p : P) {f : Bit P} (h : Free false S f) :
    ∃ g, Linear g ∧ ∀ x, (∀ v, S v → v x = false) → f x = g x := by
  induction h with
  | pin q => exact ⟨_,.pin q,fun _ _ => rfl⟩
  | one no => contradiction
  | @read v y =>
    exact ⟨_,.plus (.pin p) (.pin p), fun x z => by simp [z v y,add]⟩
  | plus _ _ a b =>
    obtain ⟨u,h,i⟩ := a
    obtain ⟨v,t,j⟩ := b
    exact ⟨_,.plus h t, fun x z => by simp [add,i x z,j x z]⟩

theorem vanish_products (p : P) (h : Paid false k S) :
    ∃ l : List (Bit P), l.length = k ∧ (∀ g ∈ l, Linear g) ∧
      ∀ x, Vanish l x → ∀ f, S f → f x = false := by
  induction h with
  | init => exact ⟨[],rfl,by simp,fun _ _ _ z => False.elim z⟩
  | step _ a _ ih =>
    obtain ⟨l,n,lin,b⟩ := ih
    obtain ⟨u,m,i⟩ := linearize p a
    refine ⟨u::l,by simp [n],by simp [m]; exact lin,?_⟩
    intro x z
    have old := b x (fun v hv => z v (List.mem_cons_of_mem _ hv))
    rintro f (g|rfl)
    · exact old _ g
    · have e := z u (by simp)
      simp [mul,i x old,e]

theorem unit_lower (p : P) {support : Word P → Prop} {f : Bit P}
    (h : Paid false k S) (a : Free false S f)
    (ok : ∀ x, support x → f x = true) :
    ∃ l : List (Bit P), l.length = k+1 ∧ Hits support l := by
  obtain ⟨l,n,lin,b⟩ := vanish_products p h
  obtain ⟨u,m,i⟩ := linearize p a
  refine ⟨u::l, by simp [n], by simp [m]; exact lin, ?_⟩
  intro x sx z
  have old := b x (fun v hv => z v (List.mem_cons_of_mem _ hv))
  have e := z u (by simp)
  have claim := ok x sx
  rw [i x old,e] at claim
  contradiction

theorem union_upper (u : Bit P) (m : Linear u) (l : List (Bit P))
    (lin : ∀ f ∈ l, Linear f) :
    ∃ S, Paid false l.length S ∧ ∃ f, Free false S f ∧
      ∀ x, f x = false ↔ Vanish (u::l) x := by
  induction l with
  | nil =>
    refine ⟨_,.init,_,m,?_⟩
    simp [Vanish]
  | cons v tail ih =>
    obtain ⟨R,b,w,j,eq⟩ := ih (fun q h => lin q (List.mem_cons_of_mem _ h))
    have g : Free false R v :=
      free_mono (lin v (by simp)) id (fun _ r => False.elim r)
    let T := insert R (mul w v)
    have sub : ∀ z, R z → T z := fun _ r => Or.inl r
    refine ⟨T,.step b j g,_,
      .plus (.plus (free_mono j id sub) (free_mono g id sub)) (.read (Or.inr rfl)),?_⟩
    intro x
    have dis : add (add w v) (mul w v) x = false ↔ w x = false ∧ v x = false := by
      unfold add mul
      cases w x <;> cases v x <;> decide
    rw [dis,eq]
    simp only [Vanish,List.forall_mem_cons]
    exact ⟨fun z => ⟨z.1.1,z.2,z.1.2⟩, fun z => ⟨⟨z.1,z.2.2⟩,z.2.1⟩⟩

theorem unit_iff (p : P) (support : Word P → Prop) :
    (∃ S, Paid false k S ∧ ∃ f, Free false S f ∧ ∀ x, support x → f x = true) ↔
    ∃ l : List (Bit P), l.length = k+1 ∧ Hits support l := by
  constructor
  · rintro ⟨_,h,_,a,ok⟩
    exact unit_lower p h a ok
  · rintro ⟨l,n,lin,hit⟩
    cases l with
    | nil => simp at n
    | cons u tail =>
      simp at n
      obtain ⟨S,b,f,j,eq⟩ := union_upper u (lin u (by simp)) tail
        (fun q h => lin q (List.mem_cons_of_mem _ h))
      refine ⟨S,n ▸ b,f,j,?_⟩
      intro x sx
      cases z : f x with
      | true => rfl
      | false => exact False.elim (hit x sx ((eq x).mp z))
end Pad
#print axioms Pad.unit_lower
#print axioms Pad.union_upper
#print axioms Pad.unit_iff
