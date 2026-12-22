import Double
import Count
namespace Physical
open ChangeQuestion Return
set_option autoImplicit false

def edges : List Edge := [(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,0),(2,1),(2,2)]
def names : List Q := [0,1,2]
def invol {S : Type} (M : Machine Q S) := ∀ i p, M.step i (M.step i p) = p
def fold (a : Q → Bool) : Mask := fun (i,j) => if i = j then false else a j

theorem folded (f : Q → Bool) : invol (double (fold f)) := by
  have rev : ∀ i p, mark (fold f) (N.step i p) i = mark (fold f) p i := by
    have all : ∀ b c d : Bool, ∀ i p,
        mark (fold (fun j => if j = 0 then b else if j = 1 then c else d)) (N.step i p) i =
        mark (fold (fun j => if j = 0 then b else if j = 1 then c else d)) p i := by
      simp only [Option.forall]; decide +kernel
    have eq : f = fun j => if j = 0 then f 0 else if j = 1 then f 1 else f 2 := by
      funext j
      have h : ∀ j : Q, j = 0 ∨ j = 1 ∨ j = 2 := by decide
      rcases h j with rfl|rfl|rfl <;> simp
    rw [eq]; exact all _ _ _
  rintro i ⟨p,b⟩
  simp [double,back,rev]

theorem distinct {A : Type} {a b : A → Bool} (ne : a ≠ b) :
    ∃ x, xor (a x) (b x) = true := by
  apply Classical.byContradiction
  intro h
  apply ne
  funext i
  have e : ¬ xor (a i) (b i) = true := fun f => h ⟨i,f⟩
  revert e; cases a i <;> cases b i <;> decide

def rival (m : Mask) (ts : List Probe) :=
  Exact (double m) root ∧ live (double m) root ∧ ¬ small (double m) root ∧
  (∀ i, Function.Injective ((double m).step i)) ∧ ∀ t ∈ ts, Match (double m) root t

theorem build {a b : Mask} {ts : List Probe} (nz : nonzero (plus a b))
    (h : ∀ t ∈ ts, parity a t = parity b t) : rival (plus a b) ts :=
  ⟨identical _,reachable _ nz,larger _ nz,inverse _, fun t ht => collision a b t (h t ht)⟩

theorem nine (ts : List Probe) (lt : ts.length < 9) : ∃ m, rival m ts := by
  obtain ⟨a,b,ne,h⟩ := Physical.two edges (by decide) ts lt parity
  exact ⟨_,build (distinct ne) h⟩

theorem three (ts : List Probe) (lt : ts.length < 3) :
    ∃ m, rival m ts ∧ invol (double m) := by
  obtain ⟨a,b,ne,h⟩ := Physical.two names (by decide) ts lt (fun x => parity (fold x))
  have eq : plus (fold a) (fold b) = fold (fun j => xor (a j) (b j)) := by
    funext ⟨i,j⟩; by_cases e : i = j <;> simp [plus,fold,e]
  obtain ⟨j,f⟩ := distinct ne
  have alt : ∀ j : Q, ∃ i : Q, i ≠ j := by decide
  obtain ⟨i,g⟩ := alt j
  have nz : nonzero (plus (fold a) (fold b)) :=
    ⟨(i,j),by simp [plus,fold,g,f]⟩
  exact ⟨_,build nz h,by rw [eq]; exact folded _⟩

def first : Q → Q := fun j => if j = 0 then 1 else if j = 1 then 2 else 0

theorem sufficient {S : Type} (M : Machine Q S) (s : S) (d : Layer.Data M s)
    (iv : invol M) : small M s ↔ ∀ j, Match M s (check (first j) j) := by
  refine ⟨fun h j => (test M s d).mp h _ j,fun h => ?_⟩
  apply (first_layer M s).mpr
  intro i j
  let p := state [first j,j]
  have a : M.step j (M.step (first j) s) = Layer.start M s p := by
    rw [← init]
    exact (h j).2 (base p).symm
  have cases3 : ∀ i j : Q, i = j ∨ i = first j ∨ some i = state [first j,j] := by decide +kernel
  rcases cases3 i j with rfl|rfl|e
  · exact ⟨none,iv _ _⟩
  · exact ⟨_,a⟩
  · refine ⟨some (first j),?_⟩
    change M.step j (Layer.start M s (some i)) = _
    rw [e,← a,iv]; rfl

/- Any deterministic, terminating adaptive comparison experiment. The list
needed for the lower bound depends only on its run on the native rule. -/
inductive Plan where
  | stop (verdict : Bool)
  | ask (t : Probe) (yes no : Plan)

def route : Plan → List Probe
  | .stop _ => []
  | .ask t y n => t :: (if state t.1 = state t.2 then route y else route n)

noncomputable def run {S : Type} (M : Machine Q S) (s : S) : Plan → Bool := by
  classical
  exact fun plan => plan.rec (fun b => b) (fun t _ _ y n => if meet M s t.1 t.2 then y else n)

theorem replay (m : Mask) (p : Plan) (h : ∀ t ∈ route p, Match (double m) root t) :
    run (double m) root p = run N none p := by
  classical
  induction p with
  | stop => rfl
  | ask t y n a b =>
    have e := h t (by simp [route])
    change meet _ _ _ _ ↔ meet N none t.1 t.2 at e
    change (if meet (double m) root t.1 t.2 then run (double m) root y else run (double m) root n) =
      (if meet N none t.1 t.2 then run N none y else run N none n)
    by_cases eq : meet N none t.1 t.2
    · rw [ite_eq_left (e.mpr eq),ite_eq_left eq]; apply a; intro x hx; apply h
      change state t.1 = state t.2 at eq; simp [route,eq,hx]
    · rw [ite_eq_right (mt e.mp eq),ite_eq_right eq]; apply b; intro x hx; apply h
      change ¬ state t.1 = state t.2 at eq; simp [route,eq,hx]

theorem adaptive (p : Plan) (lt : (route p).length < 9) :
    ∃ m, rival m (route p) ∧ run (double m) root p = run N none p := by
  obtain ⟨m,h⟩ := nine _ lt
  exact ⟨m,h,replay m p h.2.2.2.2⟩

end Physical
#print axioms Physical.folded
#print axioms Physical.distinct
#print axioms Physical.build
#print axioms Physical.nine
#print axioms Physical.three
#print axioms Physical.sufficient
#print axioms Physical.replay
#print axioms Physical.adaptive
