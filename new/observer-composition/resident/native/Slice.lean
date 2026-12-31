import Std
set_option autoImplicit false
namespace Slice
variable {I : Type} [DecidableEq I]
abbrev Vec (I : Type) := I → Bool
def e (i : I) : Vec I := fun j => decide (j=i)
def add (x y : Vec I) : Vec I := fun i => x i ^^ y i
def meet (x y : Vec I) : Vec I := fun i => x i && y i
def lin (F : Vec I → Vec I) := ∀ x y, F (add x y) = add (F x) (F y)

variable (xs : List I) (covers : ∀ i, i ∈ xs)
include covers in
theorem ext (F G : Vec I → Vec I) (hf : lin F) (hg : lin G)
    (unit : ∀ i, F (e i) = G (e i)) : F = G := by
  have aux : ∀ x : Vec I, (∀ i, x i = true → i ∈ xs) → F x = G x := by
    clear covers
    induction xs with
    | nil =>
      intro x h
      have nz : ∀ i, x i = false := by
        intro i
        cases c : x i
        · rfl
        · have := h i c
          simp at this
      have z : add x x = x := by funext i; simp [add,nz]
      rw [← z, hf, hg]
      funext i
      simp [add]
    | cons i l ih =>
      intro x h
      cases c : x i with
      | false =>
        apply ih x
        intro j hj
        rcases List.mem_cons.mp (h j hj) with rfl | h'
        · simp_all
        exact h'
      | true =>
        have he : ∀ j, add x (e i) j = true → j ∈ l := by
          intro j hj
          by_cases hji : j=i
          · simp [add,e,hji,c] at hj
          · simp [add,e,hji] at hj
            exact (List.mem_cons.mp (h j hj)).resolve_left hji
        have z : add (add x (e i)) (e i) = x := by
          funext k; simp [add]
        calc
          F x = F (add (add x (e i)) (e i)) := congrArg F z.symm
          _ = G (add (add x (e i)) (e i)) := by rw [hf,hg,ih _ he,unit]
          _ = G x := congrArg G z
  exact funext (fun x => aux x (fun j _ => covers j))

def sparse (F : Vec I → Vec I) :=
  ∀ i j k, F (e i) j = true → F (e i) k = true → j=k
def singlePre (F : Vec I → Vec I) :=
  ∀ i j, F (e i) j = true → F (e j) j = true → i=j
def diagonal (F : Vec I → Vec I) : Vec I := fun i => F (e i) i
def supported (F : Vec I → Vec I) :=
  ∀ i j, F (e i) j = true → i=j
include covers in
theorem diagonal_map (F : Vec I → Vec I) (h : lin F) (s : supported F) :
    F = meet (diagonal F) := by
  apply ext xs covers _ _ h
  · intro x y; funext i
    simp only [meet,add]
    cases diagonal F i <;> simp
  · intro i; funext j
    by_cases c : i=j
    · subst j; simp [diagonal,meet,e]
    · have hn : F (e i) j ≠ true := fun h' => c (s i j h')
      simp [meet,e,Ne.symm c,hn]

theorem support (F : Vec I → Vec I) (sp : sparse F) (pr : singlePre F)
    (idem : ∀ w, F (F w) = F w) : supported F := by
  intro i j hij
  have v : F (e i) = e j := by
    funext k
    by_cases c : k=j
    · subst k; simpa [e] using hij
    · have hn : F (e i) k ≠ true := fun h' => c (sp i k j h' hij)
      simp [e,c,hn]
  have k := idem (e i)
  rw [v] at k
  exact pr i j hij (by rw [k]; simp [e])

theorem symmetricPre (F : Vec I → Vec I) (sp : sparse F)
    (sym : ∀ i j, F (e i) j = F (e j) i) : singlePre F := by
  intro i j hij hjj
  exact sp j i j (by rw [sym]; exact hij) hjj

include covers in
theorem right_slice (F : Vec I → Vec I) (a : Vec I)
    (linear : lin F) (sp : sparse F) (pr : singlePre F)
    (fixed : ∀ i, F (e i) i = true → a i = true)
    (idem : ∀ w, F (F w) = F w) (cal : F a = a) : F = meet a := by
  have d := diagonal_map xs covers F linear (support F sp pr idem)
  have v : diagonal F = a := by
    funext i
    have t := congrFun cal i
    rw [d] at t
    have h : diagonal F i = true → a i = true := fixed i
    unfold meet at t
    cases h₁ : diagonal F i
    · rw [h₁] at t
      exact t
    · exact (h h₁).symm
  exact d.trans (congrArg meet v)

theorem forced_column (T : Vec I → Vec I → Vec I)
    (sp : ∀ a, sparse (T a)) (h : ∀ b, lin (fun a => T a b))
    (cal : ∀ i, T (e i) (e i) = e i) (a : Vec I) : supported (T a) := by
  intro i j t
  apply Classical.byContradiction
  intro c
  have hn : T a (e i) i ≠ true := fun v => c (sp a i i j v t)
  have v : T (add a (e i)) (e i) = add (T a (e i)) (e i) := by
    have k := h (e i) a (e i)
    simpa only [cal] using k
  exact c (sp (add a (e i)) i i j (by rw [v]; simp [add,e,hn])
      (by rw [v]; simp [add,e,Ne.symm c]; simpa [e] using t))

include covers in
theorem two_legs (T : Vec I → Vec I → Vec I) (sp : ∀ a, sparse (T a))
    (h : ∀ a, lin (T a)) (comm : ∀ a b, T a b = T b a)
    (cal : ∀ i, T (e i) (e i) = e i) : T = meet := by
  have first : ∀ b, lin (fun a => T a b) := by
    intro b x y
    change T (add x y) b = add (T x b) (T y b)
    rw [comm _ b,comm x b,comm y b,h b]
  have d := fun a => diagonal_map xs covers (T a) (h a) (forced_column T sp first cal a)
  funext a
  have v : diagonal (T a) = a := by
    funext i
    change T a (e i) i = a i
    rw [comm,d (e i)]
    simp [meet,diagonal,cal,e]
  exact (d a).trans (congrArg meet v)
#print axioms ext
#print axioms diagonal_map
#print axioms support
#print axioms symmetricPre
#print axioms right_slice
#print axioms forced_column
#print axioms two_legs
end Slice

namespace EchoBits
-- b,d,c are the launch pairings with first, last and middle, respectively.
-- a,t compare the middle with first and last, h compares first with last.
-- Last-turn coefficient after removing the d and t*c terms.
theorem third : ∀ a b c d t h : Bool,
    (((d ^^ (b && h) ^^ ((c ^^ (a && b)) && t)) ^^ d) ^^ (t && c))
      = (b && (h ^^ (a && t))) := by decide

-- For a held permutation the only invisible movements under exact meet
-- are between orthogonal unselected indices.
theorem moved : ∀ a t h : Bool,
    (a = false ∧ t = false ∧ (h ^^ (a && t)) = false) ↔
    (a = false ∧ t = false ∧ h = false) := by decide

-- a=e0. The first and second coordinates are orthogonal, both hit the
-- third. Control depends on the live input. Outside these three lanes,
-- use the identity. The induced slice is a nondiagonal projection.
def routed (i _j k : Bool) : Bool × Bool × Bool :=
  if k then
    if i then (false,false,false) else (k,false,i)
  else (i,false,false)

theorem drift : ∀ i j k : Bool, routed i j k = (i ^^ k,false,false) := by decide
#print axioms third
#print axioms moved
#print axioms drift
end EchoBits
