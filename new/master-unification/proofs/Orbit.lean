import Std
set_option autoImplicit false
namespace Orbit

def view {H : Type} (q : H → Bool) (z : Bool) (u : H → Bool) (k : H) :=
  (z ^^ q k) ^^ u k

theorem same_iff {H : Type} (e : H) (q u v : H → Bool)
    (hu : u e = false) (hv : v e = false) (z t : Bool) :
    view q z u = view q t v ↔ z = t ∧ u = v := by
  constructor
  · intro eq
    have h := congrFun eq e
    simp only [view, hu, hv, Bool.xor_false] at h
    have hz : z = t := by
      cases s : q e <;> rw [s] at h <;> simpa using h
    subst t
    refine ⟨rfl, funext ?_⟩
    intro k
    have hk := congrFun eq k
    unfold view at hk
    cases s : z ^^ q k <;> rw [s] at hk <;> simpa using hk
  · rintro ⟨rfl,rfl⟩
    rfl

theorem translated {H : Type} (add : H → H → H) (q u : H → Bool)
    (B : H → H → Bool) (k : H) (z : Bool)
    (hq : ∀ l, q (add k l) = ((q k ^^ q l) ^^ B k l))
    (hu : ∀ l, u (add k l) = (u k ^^ u l)) :
    (fun l => view q z u (add k l)) =
      view q (view q z u k) (fun l => u l ^^ B k l) := by
  funext l
  simp only [view, hq, hu]
  generalize q k = a; generalize q l = b; generalize B k l = c
  generalize u k = d; generalize u l = f
  cases z <;> cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> rfl

theorem fixed_iff {H : Type} (e : H) (q u : H → Bool) (B : H → H → Bool)
    (hu : u e = false) (k : H) (hb : B k e = false) (z : Bool) :
    view q z u = view q (view q z u k) (fun l => u l ^^ B k l) ↔
      q k = u k ∧ ∀ l, B k l = false := by
  rw [same_iff e q u _ hu (by simp [hu,hb])]
  have first : z = view q z u k ↔ q k = u k := by
    unfold view
    cases z <;> cases q k <;> cases u k <;> decide
  rw [first, funext_iff]
  apply and_congr_right
  intro _
  apply forall_congr'
  intro x
  cases u x <;> cases B k x <;> decide

/-- 0,1,2,3 stand for 00,01,10,11. -/
def rot (k : Nat) := if k = 0 then 0 else k % 3 + 1
def shift (accept : Bool) (y k : Nat) : Nat :=
  if accept then
    if y = 0 then k else if k = 0 ∨ k = y then 0 else y
  else
    match y with
    | 0 => 0
    | 1 => k
    | 2 => rot k
    | _ => rot (rot k)
def bank := [0,1,2,3]
def deltas (c : Bool) (k : Nat) := bank.map fun y => shift c y k
def fixed (c : Bool) (k : Nat) := bank.filter fun y => shift c y k == 0
def joint (c : Bool) := bank.filter fun y => bank.all fun k => shift c y k == 0

theorem uniform : ∀ c : Bool, ∀ k : Fin 3,
    ∀ u : Fin 4, (deltas c (k.val+1)).count u.val = 1 := by decide
theorem single : ∀ c : Bool, ∀ k : Fin 3, (fixed c (k.val+1)).length = 1 := by decide
theorem pair : joint false = [0] ∧ joint true = [] := by decide
set_option maxRecDepth 4096 in
theorem binary_linear : ∀ c : Bool, ∀ y : Fin 4, ∀ u v : Fin 4,
    shift c y.val (u.val ^^^ v.val) =
    (shift c y.val u.val ^^^ shift c y.val v.val) := by decide

/-- Order-four group. Each kernel of size k gives k orbits.
    The nontrivial twist halves the contribution exactly at k=4. -/
def price (tw c : Bool) (y : Nat) :=
  let k := (bank.filter fun h => shift c y h == 0).length
  if tw && k == 4 then 2*k else 4*k
def cost (tw c : Bool) := (bank.map (price tw c)).sum
theorem four : (cost false false, cost false true, cost true false, cost true true) =
    (28,28,20,28) := by decide

/-- Zero map, three rank-one kernel types, invertible. -/
theorem minimal (a b c d e A B C D E : Nat)
    (tot : a+b+c+d+e = A+B+C+D+E)
    (p : a+b = A+B) (q : a+c = A+C) (r : a+d = A+D)
    (small : a+b+c+d+e < 3) :
    a = A ∧ b = B ∧ c = C ∧ d = D ∧ e = E := by omega

theorem aggregate (xs : List Bool) :
    (xs.map (cost true)).sum = 20*xs.length + 8*(xs.filter id).length ∧
    (xs.map (cost false)).sum = 28*xs.length := by
  induction xs with
  | nil => decide
  | cons c xs ih =>
    have a : cost true true = 28 := by decide
    have b : cost true false = 20 := by decide
    have d : cost false true = 28 := by decide
    have e : cost false false = 28 := by decide
    cases c <;> simp only [List.map_cons,List.sum_cons,List.length_cons,
      List.filter_cons,id_eq,a,b,d,e] <;> simp <;> omega

#print axioms same_iff
#print axioms translated
#print axioms fixed_iff
#print axioms uniform
#print axioms single
#print axioms pair
#print axioms binary_linear
#print axioms four
#print axioms minimal
#print axioms aggregate
end Orbit
