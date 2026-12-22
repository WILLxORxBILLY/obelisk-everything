import Roles
namespace Double
open Persistent Arbitrary Roles Reuse
attribute [local instance] Arbitrary.allPair
set_option maxHeartbeats 20000000
abbrev D := Pair × Pair
def reflect (a : V) := route 1 a
def ready (p : D) := look p.2 = reflect (look p.1)
def turn (p : D) : D := (p.2,p.1)
def update (p : D) (a : V) : D := (act p.1 a,act p.2 (reflect a))
def base : D := (origin,origin)
def model : Memory D where
  see := fun p => look p.1
  write := update
  idle := by
    intro p
    exact Prod.ext (rival.idle _) (rival.idle _)
  covers := fun p a => rival.covers p.1 a
  cancel := by
    intro a p q h
    exact Prod.ext (rival.cancel a p.1 q.1 (congrArg Prod.fst h))
      (rival.cancel (reflect a) p.2 q.2 (congrArg Prod.snd h))
  order := by
    intro p a b ha hb ne h
    exact rival.order p.1 a b ha hb ne (congrArg Prod.fst h)

theorem closedD (p : D) (h : ready p) (a : V) :
    ready (update p a) ∧ ready (turn p) ∧ look (turn p).1 = reflect (look p.1) := by
  have cov : ∀ i j : V, xor (reflect i) (reflect j) = reflect (xor i j) := by decide +kernel
  have inv : ∀ i : V, reflect (reflect i) = i := by decide +kernel
  change rival.see p.2 = reflect (rival.see p.1) at h
  refine ⟨?_,?_,h⟩
  · change rival.see (rival.write p.2 (reflect a)) = reflect (rival.see (rival.write p.1 a))
    rw [rival.covers,rival.covers,h,cov]
  · change rival.see p.1 = reflect (rival.see p.2)
    rw [h,inv]

theorem coherent (p : D) (a b : V) :
    turn (update p (F a b)) = update (turn p) (F (reflect b) (reflect a)) := by
  have f : ∀ i j : V, reflect (F i j) = F (reflect j) (reflect i) := by decide +kernel
  have g : ∀ i j : V, reflect (F (reflect j) (reflect i)) = F i j := by decide +kernel
  simp only [turn,update,g a b,f a b]

def product (x y : D) : D := (prod x.1 y.1,prod x.2 y.2)
theorem factors (p : D) (w : W) :
    record model p w = (record rival p.1 w,record rival p.2 (w.map reflect)) := by
  induction w generalizing p with
  | nil => rfl
  | cons a w ih => exact ih (update p a)

theorem reusable : productOn model base := by
  refine ⟨product,fun u v => ?_⟩
  have mult (a b : W) : record rival origin (a ++ b) =
      prod (record rival origin a) (record rival origin b) := by
    unfold record
    rw [List.foldl_append]
    exact Roles.compose _ _
  simp only [factors,List.map_append,product,base,mult]

-- A stored history cannot answer either request to rotate its letters,
-- even allowing the decoder to use a different fixed starting history.
def target (p : D) (f : V → V) (w : W) := record model p (w.map f)
theorem noDecode (p : D) (f : V → V) (cycle : f = rot ∨ f = rot ∘ rot) :
    ¬ recovers (record model base) (target p f) := by
  intro d
  have same : record model base [2,2] = record model base [3,3] := by decide +kernel
  have e := (Obelisk.recovery_iff_constant_on_fibres (record model base) (target p f)).mp
    d _ _ same
  have neq : ∀ x : Pair, act (act x 1) 1 ≠ act (act x 3) 3 := by decide +kernel
  rcases cycle with rfl | rfl
  · exact neq p.1 (congrArg Prod.fst e.symm)
  · exact neq p.2 (congrArg Prod.snd e)

theorem obstruction (T : D → D) (f : V → V)
    (law : ∀ p a, ready p → T (update p a) = update (T p) (f a)) :
    f ≠ rot ∧ f ≠ rot ∘ rot := by
  have natural (w : W) (p : D) (r : ready p) :
      T (record model p w) = target (T p) f w := by
    induction w generalizing p with
    | nil => rfl
    | cons a w ih =>
      change T (record model (update p a) w) = target (update (T p) (f a)) f w
      rw [ih _ (closedD p r a).1,law p a r]
  have d : recovers (record model base) (target (T base) f) :=
    ⟨fun z => T z.1,fun w => natural w base rfl⟩
  exact ⟨fun e => noDecode _ _ (.inl e) d,fun e => noDecode _ _ (.inr e) d⟩
#print axioms noDecode
#print axioms coherent
#print axioms closedD
#print axioms reusable
#print axioms obstruction
end Double
