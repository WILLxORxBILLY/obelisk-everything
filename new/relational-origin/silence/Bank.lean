import Std
namespace Bank
variable {V : Type} (add : V → V → V) (H : V → Prop)
def Polar (q : V → Bool) (u v : V) := (q (add u v) ^^ q u) ^^ q v

inductive Built (starts : V → Prop) (valid : V → V → Prop) : V → Prop where
  | root (x) : starts x → H x → Built starts valid x
  | join {u v} : Built starts valid u → Built starts valid v →
      H (add u v) → valid u v → Built starts valid (add u v)

-- Forgetting the order and the parent links does not require inventing a parse.
theorem unordered (S : V → Prop) (q : V → Bool)
    (unit : ∀ x, S x → q x = true) :
    (∀ x, H x → Built add H S (fun u v => Polar add q u v = true) x) ↔
    (∀ x, H x → Built add H S (fun _ _ => True) x) ∧ (∀ x, H x → q x = true) := by
  constructor
  · intro good
    constructor
    · intro x h
      have g := good x h
      clear h
      induction g with
      | root i r t => exact .root i r t
      | join _ _ m _ a b => exact .join a b m trivial
    · intro x h
      have g := good x h
      clear h
      induction g with
      | root i r _ => exact unit i r
      | join _ _ _ e a b =>
        unfold Polar at e
        rw [a,b] at e
        simpa using e
  · rintro ⟨gen,all⟩ x h
    have g := gen x h
    clear h
    induction g with
    | root i r t => exact .root i r t
    | @join u v left right m _ a b =>
      have inc : ∀ x, Built add H S (fun _ _ => True) x → H x := by
        intro y k
        cases k with
        | root _ _ t => exact t
        | join _ _ t _ => exact t
      exact .join a b m (by
        unfold Polar
        rw [all _ m,all u (inc _ left),all v (inc _ right)]
        rfl)

def Lin (f : V → Bool) := ∀ x y, f (add x y) = (f x ^^ f y)
def Sep := ∀ f g : V → Bool, Lin add f → Lin add g →
  (∀ u v, H u → H v → H (add u v) →
    ((f u && g v) ^^ (f v && g u)) = false) →
  ∀ u v, ((f u && g v) ^^ (f v && g u)) = false

theorem splitProduct (a b c d : Bool) (u : (a && b) = false) (v : (c && d) = false)
    (w : ((a ^^ c) && (b ^^ d)) = false) :
    ((a && d) ^^ (c && b)) = false := by
  revert w v u
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- Sep is the alternating-form separation property restricted to rank-two forms.
-- No two nonzero linear forms miss each other on a separating bank.
theorem activeSlice (sep : Sep add H)
    (span : ∀ f, Lin add f → ∀ a, f a = true → ∃ x, H x ∧ f x = true) (f g : V → Bool) (lf : Lin add f) (lg : Lin add g)
    (a b : V) (ha : f a = true) (hb : g b = true) :
    ∃ x, H x ∧ f x = true ∧ g x = true := by
  apply Classical.byContradiction
  intro bad
  have zero : ∀ x, H x → (f x && g x) = false := by
    intro x h
    cases p : f x <;> cases r : g x
    · rfl
    · rfl
    · rfl
    · exact False.elim (bad ⟨x,h,p,r⟩)
  have det := sep f g lf lg (by
    intro x y m n t
    have s := zero _ t
    rw [lf,lg] at s
    exact splitProduct _ _ _ _ (zero _ m) (zero _ n) s)
  -- Proportional nonzero forms can coincide. We need the bank to span V too.
  have eq : ∀ x, g x = f x := by
    have pa := det a b
    rw [ha,hb] at pa
    have ga : g a = true := by
      cases e : g a with
      | false => simp [e] at pa
      | true => rfl
    intro x
    have t := det a x
    rw [ha,ga] at t
    cases e : f x <;> cases j : g x <;> simp [e,j] at t ⊢
  obtain ⟨x,m,u⟩ := span f lf a ha
  exact bad ⟨x,m,u,(eq x).trans u⟩

#print axioms unordered
#print axioms activeSlice
end Bank
