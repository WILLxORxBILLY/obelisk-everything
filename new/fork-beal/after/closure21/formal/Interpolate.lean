import Kernel

/- Unit-aware finite synthesis of a fixed supplement and recoding on an occupied bank. -/
set_option autoImplicit false
namespace Repair21

variable {X I A O R : Type}

/-- Inputs are aligned Boolean columns. With at least one input the zero
    constructor abbreviates the XOR of that input with itself. -/
inductive Build (a : X → I → Bool) (unit : Bool) : (X → Bool) → Prop
  | zero : Build a unit (fun _ => false)
  | one : unit = true → Build a unit (fun _ => true)
  | read (i : I) : Build a unit (fun x => a x i)
  | other {f g} : Build a unit f → Build a unit g → Build a unit (fun x => f x ^^ g x)
  | change {f g} : Build a unit f → Build a unit g → Build a unit (fun x => f x && g x)

variable {a : X → I → Bool} {unit : Bool} {f : X → Bool}

theorem equal_rows (h : Build a unit f) {x y : X} (e : a x = a y) : f x = f y := by
  induction h with
  | read i => exact congrFun e i
  | other _ _ h k => exact congrArg₂ Bool.xor h k
  | change _ _ h k => exact congrArg₂ Bool.and h k
  | _ => rfl

theorem zero_row (h : Build a unit f) (b : unit = false) {x : X}
    (e : ∀ i, a x i = false) : f x = false := by
  induction h with
  | zero => rfl
  | one h => simp [b] at h
  | read i => exact e i
  | other _ _ h k => simp [h,k]
  | change _ _ h _ => simp [h]

/-- Restrict a live partial indicator using just one new product, with named reuse. -/
theorem narrow (h : Build a unit f) (i : I) (b : Bool) :
    Build a unit (fun x => if a x i = b then f x else false) := by
  have hg := Build.change h (Build.read i)
  cases b
  · have e : (fun x => if a x i = false then f x else false) =
        (fun x => f x ^^ (f x && a x i)) := by
      funext x
      cases a x i <;> cases f x <;> rfl
    rw [e]
    exact Build.other h hg
  · have e : (fun x => if a x i = true then f x else false) =
        (fun x => f x && a x i) := by
      funext x
      cases a x i <;> cases f x <;> rfl
    rw [e]
    exact hg

theorem restrict_eq (h : Build a unit f) (x : X) (is : List I) :
    ∃ g, Build a unit g ∧ g x = f x ∧
      ∀ y, g y = true → ∀ i ∈ is, a y i = a x i := by
  induction is with
  | nil => exact ⟨f,h,rfl,by simp⟩
  | cons i is ih =>
    obtain ⟨g,hg,q,k⟩ := ih
    refine ⟨_,narrow hg i (a x i),by simp [q],?_⟩
    intro y hey j hj
    split at hey
    · rcases List.mem_cons.mp hj with hi|hi
      · subst j
        assumption
      · exact k y hey j hi
    · contradiction

variable (a) (unit)
def Compatible (f : X → Bool) :=
  (∀ ⦃x y⦄, a x = a y → f x = f y) ∧
  (unit = false → ∀ ⦃x⦄, (∀ i, a x i = false) → f x = false)

variable (is : List I) (hi : ∀ i, i ∈ is)
include hi in
theorem isolate (x : X) (live : unit = true ∨ ∃ i, a x i = true) :
    ∃ g, Build a unit g ∧ g x = true ∧ ∀ y, g y = true → a y = a x := by
  have h : ∃ v, Build a unit v ∧ v x = true := by
    rcases live with h|⟨i,h⟩
    · exact ⟨_,Build.one h,rfl⟩
    · exact ⟨_,Build.read i,h⟩
  obtain ⟨v,hv,hq⟩ := h
  obtain ⟨g,hg,gx,ge⟩ := restrict_eq hv x is
  exact ⟨g,hg,gx.trans hq,fun y p => funext (fun i => ge y p i (hi i))⟩

include hi in
theorem patch (f : X → Bool) (h : Compatible a unit f) (xs : List X) :
    ∃ g, Build a unit g ∧ ∀ x ∈ xs, g x = f x := by
  induction xs with
  | nil => exact ⟨_,Build.zero,by simp⟩
  | cons x xs ih =>
    obtain ⟨g,hg,hq⟩ := ih
    by_cases e : g x = f x
    · exact ⟨g,hg,by simpa using And.intro e hq⟩
    have live : unit = true ∨ ∃ i, a x i = true := by
      by_contra hn
      have b : unit = false := Bool.eq_false_iff.mpr (fun p => hn (.inl p))
      have k : ∀ i, a x i = false :=
        fun i => Bool.eq_false_iff.mpr (fun p => hn (.inr ⟨i,p⟩))
      exact e ((zero_row hg b k).trans (h.2 b k).symm)
    obtain ⟨u,hu,hx,hy⟩ := isolate a unit is hi x live
    refine ⟨_,Build.other hg hu,?_⟩
    intro y m
    rcases List.mem_cons.mp m with hxy|hm
    · subst y
      rw [hx]
      revert e
      cases g x <;> cases f x <;> decide
    · have hy' : u y = false := Bool.eq_false_iff.mpr (fun p =>
        e ((equal_rows hg (hy y p)).symm.trans ((hq y hm).trans (h.1 (hy y p)))))
      simp [hy', hq y hm]

variable (xs : List X) (hx : ∀ x, x ∈ xs)
include hi hx in
theorem synthesis (f : X → Bool) :
    Build a unit f ↔ Compatible a unit f := by
  constructor
  · exact fun h => ⟨fun _ _ e => equal_rows h e, fun b _ e => zero_row h b e⟩
  intro h
  obtain ⟨g,hg,hf⟩ := patch a unit is hi f h xs
  rw [← funext (fun x => hf x (hx x))]
  exact hg

/- Free naming removes the missing-unit restriction for records. -/
include hi hx in
theorem recode {J : Type} (label : X → J → Bool)
    (constant : ∀ ⦃x y⦄, a x = a y → label x = label y) :
    ∃ out : X → J → Bool, (∀ j, Build a unit (fun x => out x j)) ∧
      ∀ x y, out x = out y ↔ label x = label y := by
  classical
  have c : ∃ z : J → Bool, ∀ x, (∀ i, a x i = false) → label x = z := by
    by_cases h : ∃ x, ∀ i, a x i = false
    · obtain ⟨x,p⟩ := h
      exact ⟨label x, fun y q => constant (funext (fun i => (q i).trans (p i).symm))⟩
    · exact ⟨fun _ => false, fun x p => False.elim (h ⟨x,p⟩)⟩
  obtain ⟨z,hz⟩ := c
  refine ⟨fun x j => label x j ^^ z j,?_,?_⟩
  · intro j
    refine (synthesis a unit is hi xs hx _).mpr ⟨?_,?_⟩
    · intro x y e
      simp only [constant e]
    · intro _ x e
      simp [hz x e]
  · intro x y
    constructor
    · intro h
      funext j
      have eq := congrFun h j
      change (label x j ^^ z j) = (label y j ^^ z j) at eq
      cases p : z j <;> simp [p] at eq <;> exact eq
    · intro e
      simp only [e]

variable (d : A → X → Option X) (s : X → R) (t : X → O)

def appendBits {J : Type} (label : X → J → Bool) (x : X) := (s x, label x)

theorem reprint {J : Type} (f g : X → J → Bool)
    (same : ∀ x y, g x = g y ↔ f x = f y)
    (ok : Ready d t (appendBits s f)) : Ready d t (appendBits s g) := by
  have e (x y : X) : appendBits s g x = appendBits s g y ↔ appendBits s f x = appendBits s f y := by
    simp [appendBits,same]
  intro x y h
  obtain ⟨k,m⟩ := ok ((e x y).mp h)
  refine ⟨k,fun c => ?_⟩
  have h' := m c
  cases p : d c x <;> cases q : d c y <;> simp [p,q] at h' ⊢
  exact (e _ _).mpr h'

include hi hx in
theorem fixed_width (J : Type) :
    (∃ out : X → J → Bool, (∀ j, Build a unit (fun x => out x j)) ∧
      Ready d t (appendBits s out)) ↔
    (∃ label : X → J → Bool, (∀ ⦃x y⦄, a x = a y → label x = label y) ∧
      Ready d t (appendBits s label)) := by
  constructor
  · rintro ⟨out,ok,h⟩
    exact ⟨out, fun _ _ e => funext (fun j => equal_rows (ok j) e),h⟩
  · rintro ⟨label,k,h⟩
    obtain ⟨out,p,r⟩ := recode a unit is hi xs hx label k
    exact ⟨out,p,reprint d s t label out r h⟩

include hi hx in
theorem feasible (base_visible : ∀ ⦃x y⦄, a x = a y → s x = s y) :
    (∃ out : X → X → Bool, (∀ j, Build a unit (fun x => out x j)) ∧
      Ready d (fun x => (s x,t x)) (appendBits s out)) ↔
    ∀ ⦃x y⦄, a x = a y →
      future d (fun x => (s x,t x)) x = future d (fun x => (s x,t x)) y := by
  classical
  let obs := fun x => (s x,t x)
  let F := future d obs
  rw [fixed_width a unit is hi xs hx d s obs X]
  constructor
  · rintro ⟨label,k,h⟩ x y e
    exact all_words h (Prod.ext (base_visible e) (k e))
  · intro h
    let label := fun x y => decide (F x = F y)
    have q (x y : X) : label x = label y ↔ F x = F y := by
      constructor
      · intro he
        simpa [label] using congrFun he y
      · intro he
        simp only [label,he]
    refine ⟨label, fun _ _ e => (q _ _).mpr (h e), ?_⟩
    have hb (x y : X) (e : F x = F y) : s x = s y :=
      congrArg Prod.fst ((future_ready d obs) e).1
    have ee (x y : X) : appendBits s label x = appendBits s label y ↔ F x = F y :=
      ⟨fun p => (q _ _).mp (congrArg Prod.snd p),
       fun p => Prod.ext (hb x y p) ((q _ _).mpr p)⟩
    intro x y e
    obtain ⟨k,v⟩ := future_ready d obs ((ee x y).mp e)
    refine ⟨k,fun c => ?_⟩
    have h' := v c
    cases p : d c x <;> cases r : d c y <;> simp [p,r] at h' ⊢
    exact (ee _ _).mpr h'

#print axioms equal_rows
#print axioms zero_row
#print axioms narrow
#print axioms restrict_eq
#print axioms isolate
#print axioms patch
#print axioms synthesis
#print axioms recode
#print axioms reprint
#print axioms fixed_width
#print axioms feasible

end Repair21
