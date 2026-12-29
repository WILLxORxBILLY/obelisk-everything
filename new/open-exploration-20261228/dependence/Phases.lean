import Crossing
import Context
set_option autoImplicit false
namespace Phases
open Crossing Crossing.Act

def panel (w : List Act) (i : I) := run (i,fun _ => 0) w
def plus (m : M) (s : State) : State := (s.1,fun y => m y + s.2 y)

theorem offset (m : M) (s : State) (w : List Act) :
    run (plus m s) w = plus m (run s w) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    have h : step (plus m s) a = plus m (step s a) := by
      cases a <;> simp [step,bump,plus,Int.add_assoc]
    rw [run,h,ih,run]

theorem table (i : I) (m : M) (w : List Act) :
    run (i,m) w = plus m (panel w i) := by
  simpa [plus,panel] using offset m (i,fun _ => 0) w

theorem exact_panel (u v : List Act) :
    panel u = panel v ↔ ∀ s, Q (run s u) = Q (run s v) := by
  constructor
  · rintro h ⟨i,m⟩
    rw [table,h,← table]
  · intro h
    funext i
    exact (complete _ _).mp (h (i,fun _ => 0))

theorem right (w : List Act) (i : I) : ∃ s, (run s w).1 = i := by
  induction w with
  | nil => exact ⟨(i,fun _ => 0),rfl⟩
  | cons a w ih =>
    obtain ⟨⟨j,m⟩,h⟩ := ih
    have any : ∀ k : I, ∃ p : I, p+1=k := by decide
    obtain ⟨k,e⟩ := any j
    have change : ∀ n : M, (run (j,n) w).1 = i := by
      intro n
      rw [table] at h ⊢
      exact h
    cases a with
    | cross => exact ⟨(k,m),by simp only [run,step,e]; exact h⟩
    | current => exact ⟨(j,m),change _⟩
    | original => exact ⟨(j,m),change _⟩

theorem cancel (w u v : List Act) (e : panel (w++u) = panel (w++v)) :
    panel u = panel v := by
  funext i
  obtain ⟨s,h⟩ := right w i
  have z := (complete _ _).mp ((exact_panel _ _).mp e s)
  rw [app,app] at z
  generalize run s w = t at z h
  rcases t with ⟨j,m⟩
  change j=i at h
  subst j
  rw [table,table] at z
  have k := congrArg Prod.fst z
  refine Prod.ext k ?_
  funext y
  have a := congrFun (congrArg Prod.snd z) y
  simp [plus] at a
  exact a

theorem all_safe : Context.preserves panel := by
  intro p a u v e
  have q := cancel (p++[a]) u v (by simpa using e)
  rw [exact_panel]
  intro s
  rw [app,app]
  exact (exact_panel _ _).mp q _

theorem reuse : Context.follows panel := by
  intro u v e t
  funext i
  unfold panel
  rw [app,app, (complete _ _).mp ((exact_panel _ _).mp e _)]

#print axioms exact_panel
#print axioms all_safe
#print axioms reuse
end Phases

namespace Phases
open Crossing Crossing.Act Return Context
set_option autoImplicit false
def born : State := (0,fun _ => 0)
def actual (u : List Act) := run born u

theorem minimum {R : Type} (r : List Act → R)
    (enough : covers r actual) (reuseR : follows r) (safe : preserves r)
    (xs : List R) (bounded : ∀ n, r (power [cross] n) ∈ xs) :
    covers r panel := by
  obtain ⟨i,j,lt,_,e⟩ := collision xs (fun n => r (power [cross] n)) bounded
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt lt)
  subst j
  rw [Return.plus] at e
  have lock : r [] = r (power [cross] k) :=
    full_cancel safe (power [cross] i) [] _ (by simpa using e)
  obtain ⟨l,hl⟩ : ∃ l, k = l+1 := ⟨k-1,by omega⟩
  rw [hl,Return.plus] at lock
  have prepend : ∀ u v, r u = r v → r (cross::u) = r (cross::v) := by
    intro u v f
    have g := (reuseR _ _ lock u).symm.trans (f.trans (reuseR _ _ lock v))
    apply full_cancel safe (power [cross] l)
    simpa [show power [cross] 1 = [cross] from rfl] using g
  intro u v eq
  funext t
  have g : r (align 0 t ++ u) = r (align 0 t ++ v) := by
    unfold align
    split
    · exact eq
    · split
      · exact prepend _ _ eq
      · exact prepend _ _ (prepend _ _ eq)
  have z := enough _ _ g
  unfold actual born at z
  rw [app,app,aligned] at z
  exact z

#print axioms minimum
end Phases

namespace Phases
open Crossing Crossing.Act Return Context
set_option autoImplicit false
def copies (a : Act) (n : Nat) := List.replicate n a

def countWord (i : I) (H k : Nat) :=
  align (i+1) 0 ++ (copies original k ++ copies current (H-k))

theorem repeatA (j : I) (m : M) (n : Nat) :
    run (j,m) (copies original n) =
      (j,fun y => m y + (n:Int)*vote 0 y) := by
  induction n generalizing m with
  | zero => simp [copies,run]
  | succ n ih =>
    rw [show copies original (n+1) = original :: copies original n from
      List.replicate_succ,run,step,bump]
    simp only [ih,Int.natCast_succ,Int.add_mul,Int.one_mul]
    congr 1; funext y; omega

theorem repeatP (j : I) (m : M) (n : Nat) :
    run (j,m) (copies current n) =
      (j,fun y => m y + (n:Int)*vote j y) := by
  induction n generalizing m with
  | zero => simp [copies,run]
  | succ n ih =>
    rw [show copies current (n+1) = current :: copies current n from
      List.replicate_succ,run,step,bump]
    simp only [ih,Int.natCast_succ,Int.add_mul,Int.one_mul]
    congr 1; funext y; omega

theorem merged (i : I) (m : M) (H k : Nat) (le : k ≤ H) :
    run (i+1,m) (countWord i H k) = (0,fun y => m y + (H:Int)*vote 0 y) := by
  rw [countWord,app,aligned,app,repeatA,repeatP]
  congr 1
  funext y
  by_cases h : (0:I)=y <;> simp [vote,h] <;> omega

theorem separate (i : I) (m : M) (H k : Nat) (le : k ≤ H) :
    (run (i,m) (countWord i H k)).2 0 = m 0 + (H:Int) - 2*(k:Int) := by
  have p : run (i,m) (align (i+1) 0) = (2,m) := by
    have v : ∀ j : I, (run (j,fun _ => 0) (align (j+1) 0)).1 = 2 := by decide
    have e := v i
    unfold align at *
    by_cases h : i+1=0
    · simp [h,run] at *
      exact e
    by_cases g : i+1+1=0 <;> simp [h,g,run,step] at * <;> exact e
  rw [countWord,app,p,app,repeatA,repeatP]
  simp [vote]
  omega

/-- One protected crossing, at any history, needs more auxiliary values
    than any uniform bound over the raw observable states. -/
theorem no_bounded {R : Type} (r : List Act → R) (out : covers r actual)
    (h : List Act) (H : Nat)
    (finite : ∀ s, ∃ xs : List R, xs.length ≤ H ∧ ∀ w, actual w=s → r w ∈ xs) :
    ¬ ∀ u v, r (h++cross::u)=r (h++cross::v) → r (h++u)=r (h++v) := by
  intro keep
  generalize e : run born h = s
  rcases s with ⟨i,m⟩
  obtain ⟨xs,le,mem⟩ := finite (0,fun y => m y + (H:Int)*vote 0 y)
  let f := fun k => r (h++cross::countWord i H (min k H))
  have ok : ∀ k, f k ∈ xs := by
    intro k
    apply mem
    rw [actual,app,e,run,step,merged i m H _ (Nat.min_le_right k H)]
  obtain ⟨a,b,lt,bnd,same⟩ := collision xs f ok
  have q := out _ _ (keep _ _ same)
  unfold actual at q
  rw [app,app,e] at q
  have z := congrFun (congrArg Prod.snd q) 0
  rw [separate _ _ _ _ (by omega),separate _ _ _ _ (by omega)] at z
  omega

#print axioms no_bounded
end Phases
