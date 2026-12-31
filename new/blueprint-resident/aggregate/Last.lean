import Init
/- Only last displacements are summed. A fixed ordered lane leads to a
   terminal actor w after the aggregate multiplicity check. -/
namespace Last
set_option autoImplicit false

variable {A V J : Type}

/-- F18 on row m(z)=B(z,y). -/
def step (B : A → A → Bool) (a : A) (m : A → Bool) : A → Bool :=
  fun z => m z ^^ (m a && B z a)

def installed (B : A → A → Bool) (v : V → A) (t : A)
    (m : A → Bool) (f : Option V) (e : Bool) :=
  let first := match f with
    | none => m
    | some i => step B (v i) m
  if e then step B t first else first

/-- Coefficient on w, obtained by projecting the last displacement on
    a mathematical dual with B(d,w)=1. -/
theorem displacement (B : A → A → Bool) (m : A → Bool) (d w : A)
    (hd : B d w = true) : (step B w m d ^^ m d) = m w := by
  unfold step
  rw [hd]
  exact (by decide : ∀ a b : Bool, (a ^^ (b && true) ^^ a) = b) _ _

def residual (a b c k e : Bool) :=
  a ^^ ((e ^^ k) && b) ^^ ((!e) && c)

theorem formula (B : A → A → Bool) (v : V → A) (t : A)
    (hi : ∀ j, B t (v j) = true) (ho : ∀ j, B (v j) t = true)
    (m : A → Bool) (w f : V) (e : Bool) :
    (installed B v t m (some f) e (v w) ^^ m t) =
      residual (m (v w)) (m (v f)) (m t) (B (v w) (v f)) e := by
  unfold installed step
  dsimp only
  cases e <;> simp only [Bool.false_eq_true,ite_false,ite_true,hi,ho]
  · exact (by decide : ∀ a b c k : Bool, ((a ^^ (b && k)) ^^ c) =
      residual a b c k false) _ _ _ _
  · exact (by decide : ∀ a b c k : Bool,
      (((a ^^ (b && k)) ^^ ((c ^^ (b && true)) && true)) ^^ c) =
        residual a b c k true) _ _ _ _

theorem absent (B : A → A → Bool) (v : V → A) (t : A)
    (ho : ∀ j, B (v j) t = true) (m : A → Bool) (w : V) (e : Bool) :
    (installed B v t m none e (v w) ^^ m t) =
      residual (m (v w)) false (m t) false e := by
  unfold installed step
  dsimp only
  cases e <;> simp only [Bool.false_eq_true,ite_false,ite_true,ho] <;>
    generalize m (v w) = a <;> generalize m t = c <;>
    cases a <;> cases c <;> rfl

abbrev Word (J : Type) := J → Bool
def zero : Word J := fun _ => false
def plus (a c : Word J) : Word J := fun j => a j ^^ c j

/-- Every position of the last-displacement word has the desired coefficient. -/
def passes (a b c : Word J) (k e : Bool) :=
  ∀ j, residual (a j) (b j) (c j) k e = false

theorem casesFour (a b c : Word J) (k e : Bool) :
    passes a b c k e ↔
      (if e then (if k then a = zero else a = b)
       else (if k then a = plus b c else a = c)) := by
  cases e <;> cases k <;>
    simp only [passes, Bool.false_eq_true, ite_false, ite_true, funext_iff, zero, plus] <;>
    apply forall_congr' <;> intro j <;>
    generalize a j = x <;> generalize b j = y <;> generalize c j = z <;>
    cases x <;> cases y <;> cases z <;> decide

def lane (s : V → Word J) (c : Word J) (B : V → V → Bool)
    (w : V) (f : Option V) (e : Bool) : Prop :=
  match f with
  | none => passes (s w) zero c false e
  | some i => passes (s w) (s i) c (B w i) e

structure Panel (s : V → Word J) (c : Word J) (B : V → V → Bool) : Prop where
  notZero : ∀ w, s w ≠ zero
  notC : ∀ w, s w ≠ c
  equal : ∀ w i, s w = s i → B w i = false → w = i
  opposite : ∀ w i, s w = plus (s i) c → B w i = false

/-- Exact criterion after the terminal multiplicity test. -/
theorem characterize (s : V → Word J) (c : Word J) (B : V → V → Bool)
    (alt : ∀ w, B w w = false) :
    Panel s c B ↔
    ∀ w f e, lane s c B w f e ↔ f = some w ∧ e = true := by
  constructor
  · intro p w f e
    cases f with
    | none =>
      cases e <;> simp [lane,casesFour,p.notZero,p.notC]
    | some i =>
      constructor
      · intro h
        unfold lane at h
        have a := (casesFour _ _ _ _ _).mp h
        cases e <;> cases eq : B w i <;> simp [eq] at a
        · exact False.elim (p.notC w a)
        · exact False.elim (Bool.noConfusion (eq.symm.trans (p.opposite w i a)))
        · rw [p.equal w i a eq]
          exact ⟨rfl,rfl⟩
        · exact False.elim (p.notZero w a)
      · rintro ⟨e₁,rfl⟩
        have e₂ := Option.some.inj e₁
        subst i
        simp [lane,casesFour,alt]
  · intro h
    constructor
    · intro w e
      have g := h w none true
      simp [lane,casesFour,e] at g
    · intro w e
      have g := h w none false
      simp [lane,casesFour,e] at g
    · intro w i eq no
      have g := (h w (some i) true).mp (by simp [lane,casesFour,no,eq])
      exact (Option.some.inj g.1).symm
    · intro w i eq
      cases b : B w i with
      | false => rfl
      | true =>
        have g := (h w (some i) false).mp (by simp [lane,casesFour,b,eq])
        exact g.2.symm
private theorem recover (base seen : List V) [DecidableEq V] (nd : base.Nodup)
    (sub : base ⊆ seen) (len : seen.length ≤ base.length) : base.Perm seen := by
  induction base generalizing seen with
  | nil =>
    have h : seen = [] := by simpa using len
    subst seen
    exact .nil
  | cons v vs ih =>
    have hv : v ∈ seen := (List.cons_subset.mp sub).1
    have ns := List.nodup_cons.mp nd
    have sub' : vs ⊆ seen.erase v := by
      intro w hw
      have ne : w ≠ v := by
        intro e
        subst w
        exact ns.1 hw
      exact (List.mem_erase_of_ne ne).mpr ((List.cons_subset.mp sub).2 hw)
    have len' : (seen.erase v).length ≤ vs.length := by
      rw [List.length_erase_of_mem hv]
      simp only [List.length_cons] at len
      omega
    exact (List.Perm.cons v (ih _ ns.2 sub' len')).trans (List.perm_cons_erase hv).symm

variable {R : Type} [DecidableEq V]

/-- Coordinate of the sum in the actual frame. No such coordinate reading is
    supplied to the receiver. Equality of profiles implies equality here. -/
def coord (w : R → V) (h : R → Bool) (a : V) : List R → Bool
  | [] => false
  | i::is => ((if w i = a then h i else false) ^^ coord w h a is)

private theorem missing (w : R → V) (h : R → Bool) (a : V) (rs : List R)
    (absent : a ∉ rs.map w) : coord w h a rs = false := by
  induction rs with
  | nil => rfl
  | cons i rs ih =>
    simp only [List.map_cons,List.mem_cons,not_or] at absent
    rw [coord, ite_eq_right (Ne.symm absent.1),ih absent.2]
    rfl

private theorem unique (w : R → V) (h : R → Bool) (rs : List R)
    (nd : (rs.map w).Nodup) (i : R) (hi : i ∈ rs) :
    coord w h (w i) rs = h i := by
  induction rs with
  | nil => simp at hi
  | cons k rs ih =>
    simp only [List.map_cons,List.nodup_cons] at nd
    rcases List.mem_cons.mp hi with hk | hi
    · subst k
      rw [coord, ite_eq_left rfl, missing w h _ rs nd.1]
      simp
    · have ne : w k ≠ w i := by
        intro e
        exact nd.1 (e.symm ▸ List.mem_map_of_mem hi)
      rw [coord,ite_eq_right ne,ih nd.2 hi]
      simp

/-- In the presence of a nonzero challenge word, aggregate agreement forces
    a permutation. rs lists the paths with a terminal, excluding blank paths.
    The cap charges even paths with a present but silent terminal. -/
theorem isolate (base : List V) (nd : base.Nodup)
    (rs : List R) (cap : rs.length ≤ base.length)
    (w : R → V) (hit : J → R → Bool) (c : Word J) (nz : ∃ j, c j = true)
    (agree : ∀ j, ∀ a ∈ base, coord w (hit j) a rs = c j) :
    base.Perm (rs.map w) ∧ ∀ j, ∀ i ∈ rs, hit j i = c j := by
  have perm : base.Perm (rs.map w) := by
    apply recover _ _ nd _ (by simpa using cap)
    intro a ha
    by_cases yes : a ∈ rs.map w
    · exact yes
    obtain ⟨j,hj⟩ := nz
    have bad := missing w (hit j) _ rs yes
    rw [agree j a ha,hj] at bad
    contradiction
  refine ⟨perm,?_⟩
  intro j i hi
  have h : w i ∈ rs.map w := List.mem_map_of_mem hi
  rw [← unique w (hit j) rs (perm.nodup_iff.mp nd) i hi]
  exact agree j _ (perm.mem_iff.mpr h)

#print axioms displacement
#print axioms formula
#print axioms absent
#print axioms casesFour
#print axioms characterize
#print axioms isolate
end Last
