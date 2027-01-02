import Std
namespace Record

-- Linear form restricted to a fixed spectator context.
def aff (a b c x y : Bool) : Bool := a ^^ (b && x) ^^ (c && y)

theorem hitLaw (a b c : Bool)
    (miss : aff a b c false false = false)
    (both : aff a b c true true = false) :
    ∀ x y, aff a b c x y = (b && (x ^^ y)) := by
  unfold aff at *
  decide +revert

theorem admission (a b c active : Bool)
    (ten : aff a b c true false = active)
    (one : aff a b c false true = active)
    (both : aff a b c true true = false) :
    ∀ x y, aff a b c x y = (active && (x ^^ y)) := by
  unfold aff at *
  decide +revert

theorem spectator (base slope : Bool)
    (same : (base ^^ (slope && false)) = (base ^^ (slope && true))) :
    slope = false := by
  decide +revert

theorem appendMemory (base slope u v : Bool)
    (diff : (base ^^ (slope && u)) ≠ (base ^^ (slope && v))) :
    slope = true ∧ u ≠ v := by
  decide +revert

-- A common suffix cannot erase a required distinction.
theorem suffix (fs : List (Bool → Bool)) (a b : Bool)
    (h : fs.foldl (fun t f => f t) a ≠ fs.foldl (fun t f => f t) b) :
    a ≠ b := by
  intro e
  exact h (e ▸ rfl)

theorem singletonSwitch (x y p u v : Bool) :
    let t := p ^^ ((x ^^ y) && (u ^^ v))
    (t ^^ (u && y) ^^ (v && x)) = (p ^^ (u && x) ^^ (v && y)) := by
  decide +revert

theorem oneGate (x y z : Bool) :
    (((x ^^ z) && (y ^^ z)) ^^ z) = (((x ^^ y) && z) ^^ (x && y)) := by
  decide +revert

theorem noFreeSwap (a b c : Bool) :
    ¬ (∀ x y, aff a b c x y = (x && y)) := by
  unfold aff
  decide +revert

theorem noTriangle (x y z : Bool)
    (trans : (x ^^ y) = true → (y ^^ z) = true → (x ^^ z) = true) :
    ¬ (x ≠ y ∧ y ≠ z) := by
  decide +revert

theorem cutDifference (a k c : Bool) :
    ((a && (k ^^ a)) ^^ a ^^ (k && c)) = (k && (a ^^ c)) := by
  decide +revert

-- Local separation propagates for arbitrary walks, with no graph-size bound.
def Walk {V : Type} (step : V → V → Prop) (x : V) : List V → Prop
  | [] => True
  | y :: rest => step x y ∧ Walk step y rest

theorem recover {V C : Type} (step : V → V → Prop) (col : V → C)
    (sep : ∀ x y z, step x y → step x z → col y = col z → y = z)
    (xs : List V) : ∀ x ys, Walk step x xs → Walk step x ys →
    xs.map col = ys.map col → xs = ys := by
  induction xs with
  | nil =>
    intro x ys _ _ eq
    cases ys <;> simp_all
  | cons a rest ih =>
    intro x ys hx hy eq
    cases ys with
    | nil => simp at eq
    | cons b bs =>
      simp only [List.map_cons, List.cons.injEq] at eq
      simp only [Walk] at hx hy
      have h := sep x a b hx.1 hy.1 eq.1
      subst b
      exact congrArg (List.cons a) (ih a bs hx.2 hy.2 eq.2)

#print axioms hitLaw
#print axioms admission
#print axioms spectator
#print axioms appendMemory
#print axioms suffix
#print axioms singletonSwitch
#print axioms oneGate
#print axioms noFreeSwap
#print axioms noTriangle
#print axioms cutDifference
#print axioms recover
end Record
