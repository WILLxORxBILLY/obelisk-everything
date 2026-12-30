import Init
set_option autoImplicit false
namespace Replace.Hop
variable {X Y Z : Type}

/-- On a bit the signed margin changes by at most four. Contributions
    are ±1 for each score, with the sign fixed by the candidate row. -/
def val (x a : Bool) : Int := if x = a then 1 else -1
def point (x a b : Bool) : Int := val x a - val x b

theorem delta : ∀ x y a b : Bool, point x a b - point y a b ≤
    4 * (if x = y then (0 : Int) else 1) := by
  decide

def margin (x a b : X → Bool) : List X → Int
  | [] => 0
  | i::is => point (x i) (a i) (b i) + margin x a b is

def cost (x y : X → Bool) : List X → Int
  | [] => 0
  | i::is => (if x i = y i then 0 else 1) + cost x y is

theorem change (x y a b : X → Bool) (is : List X) :
    margin x a b is - margin y a b is ≤ 4 * cost x y is := by
  induction is with
  | nil => simp [margin,cost]
  | cons i js ih =>
    have h := delta (x i) (y i) (a i) (b i)
    simp only [margin,cost]
    omega

theorem cross (x y a b : X → Bool) (is : List X) (u : Int)
    (left : 4*u ≤ margin x a b is)
    (right : margin y a b is ≤ -4*u) :
    2*u ≤ cost x y is := by
  have := change x y a b is
  omega

theorem align : ∀ x a b : Bool, point x a b ≤ point a a b := by
  decide

inductive Route (step : X → X → Prop) : X → X → Prop
  | stop (x : X) : Route step x x
  | cons {x y z : X} : step x y → Route step y z → Route step x z

theorem preserve (step : X → X → Prop) (key : X → Y)
    (same : ∀ x y, step x y → key x = key y)
    {x y : X} (path : Route step x y) : key x = key y := by
  induction path with
  | stop => rfl
  | cons e _ ih => exact (same _ _ e).trans ih

def hits (p : X → Bool) (xs : List X) := (xs.filter p).length

theorem cover (p g h : X → Bool) (xs : List X)
    (sub : ∀ x ∈ xs, p x = true → g x = true ∨ h x = true) :
    hits p xs ≤ hits g xs + hits h xs := by
  induction xs with
  | nil => simp [hits]
  | cons a xs ih =>
    have ha := sub a (by simp)
    have tail := ih (fun x hx => sub x (by simp [hx]))
    unfold hits at *
    simp only [List.filter_cons]
    split <;> split <;> split <;> grind

/-- Count distinct starts or full uniform runs. Any one possible
    certificate can only serve starts from the classes it names. -/
theorem unionBound (covers : Z → X → Bool) (xs : List X) (N : Nat)
    (cap : ∀ z, hits (covers z) xs ≤ N) (zs : List Z)
    (keep : X → Bool)
    (hit : ∀ x ∈ xs, keep x = true → ∃ z ∈ zs, covers z x = true) :
    hits keep xs ≤ zs.length * N := by
  induction zs generalizing keep with
  | nil =>
    have no : ∀ x ∈ xs, ¬keep x = true := by
      intro x hx h
      obtain ⟨z,m,_⟩ := hit x hx h
      simp at m
    unfold hits
    rw [List.filter_eq_nil_iff.mpr no]
    simp
  | cons z zs ih =>
    let r (x : X) := keep x && !(covers z x)
    have rel : ∀ x ∈ xs, r x = true → ∃ w ∈ zs, covers w x = true := by
      intro x hx h
      have both := Bool.and_eq_true_iff.mp h
      obtain ⟨w,m,yes⟩ := hit x hx both.1
      rcases List.mem_cons.mp m with e|e
      · subst w; simp [yes] at both
      exact ⟨w,e,yes⟩
    have h := cover keep (covers z) r xs (by
      intro x _ hx
      cases e : covers z x <;> simp [r,hx,e])
    have := ih r rel
    have bound := cap z
    rw [List.length_cons,Nat.succ_mul]
    omega

#print axioms delta
#print axioms change
#print axioms cross
#print axioms align
#print axioms preserve
#print axioms cover
#print axioms unionBound
end Replace.Hop
