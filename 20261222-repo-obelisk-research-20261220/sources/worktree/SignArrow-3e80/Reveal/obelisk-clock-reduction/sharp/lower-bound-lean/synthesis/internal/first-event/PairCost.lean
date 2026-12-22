import Event
open Module Age Origin Centers
open scoped InnerProductSpace
noncomputable section
namespace PairCost
variable {X Z : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
-- Two possible internal signs, a common time-independent evolution, and fixed probes.
-- A and B ask whether the register is used and whether its first coordinate is 1.
structure Shows (N k : ℕ) (U : X ≃ₗᵢ[ℂ] X) (x : Bool → X)
    (A B : Bool → X →ₗ[ℂ] Z) : Prop where
  seen : k < N
  flag : ∀ b, Event.Exact Line.system (Line.birth (k+1) b) N U (x b) A
  read : ∀ p q, ⟪B false p,B false q⟫_ℂ + ⟪B true p,B true q⟫_ℂ = ⟪p,q⟫_ℂ
  first : ∀ b i, i ≤ N →
    B (!(Line.system.view (Line.system.run^[i] (Line.birth (k+1) b))).1) (vec U (x b) i) = 0
variable {U : X ≃ₗᵢ[ℂ] X} {x : Bool → X} {A B : Bool → X →ₗ[ℂ] Z} {N k : ℕ}
lemma translated (U : X ≃ₗᵢ[ℂ] X) (x y : X) (i j n : ℕ) :
    ⟪vec U x (i+n),vec U y (j+n)⟫_ℂ = ⟪vec U x i,vec U y j⟫_ℂ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← Nat.add_assoc,← Nat.add_assoc,Age.succ,Age.succ,U.inner_map_map,ih]
lemma elapsed (h : Shows N k U x A B) (b : Bool) : Mark N (k+1) U (x b) A :=
  (Event.equivalence _ _ (Event.scheduled k b) h.seen).mp (h.flag b)
lemma cross (h : Shows N k U x A B) (b c : Bool) (i j : ℕ) (a : i < j) (e : j ≤ N) :
    ⟪vec U (x b) i,vec U (x c) j⟫_ℂ = 0 := by
  have seen := h.seen
  let r := k+1-(j-i)
  have z : ⟪vec U (x b) (0+r),vec U (x c) (j-i+r)⟫_ℂ = 0 := by
    rw [← (h.flag b).read]
    rw [(elapsed h b).before _ (by unfold r;omega),(elapsed h c).after _ (by unfold r;omega)
      (by unfold r;omega)];simp
  rw [translated] at z
  have w := translated U (x b) (x c) 0 (j-i) i
  rw [zero_add,Nat.sub_add_cancel a.le] at w
  exact w.trans z
lemma distinguish (h : Shows N k U x A B) (b c : Bool) (ne : b ≠ c) (i : ℕ) :
    ⟪vec U (x b) i,vec U (x c) i⟫_ℂ = 0 := by
  have z (a : Bool) : B (!a) (vec U (x a) (k+1)) = 0 := by
    have g := h.first a (k+1) h.seen
    rw [Line.program,ite_eq_right (lt_irrefl _),show (update full a).1 = a by cases a <;> rfl] at g
    exact g
  have zz : ⟪vec U (x b) (k+1),vec U (x c) (k+1)⟫_ℂ = 0 := by
    rw [← h.read]
    cases b <;> cases c <;> first | exact (ne rfl).elim | simp [show B true (vec U (x false) (k+1)) = 0 from z false,show B false (vec U (x true) (k+1)) = 0 from z true]
  have eq (n) : ⟪vec U (x b) n,vec U (x c) n⟫_ℂ = ⟪x b,x c⟫_ℂ := by
    simpa only [zero_add,vec,Function.iterate_zero_apply] using translated U (x b) (x c) 0 0 n
  exact (eq i).trans ((eq (k+1)).symm.trans zz)
abbrev Slot (N : ℕ) := Bool × Fin (N+1)
theorem lower [FiniteDimensional ℂ X] (h : Shows N k U x A B) :
    2*(N+1) ≤ finrank ℂ X := by
  let u : Slot N → X := fun s => vec U (x s.1) s.2.val
  have nz (s) : u s ≠ 0 := by
    intro e
    have a := (Age.norm U (x s.1) s.2.val).trans (h.flag s.1).unit
    change ‖u s‖ = 1 at a
    simp [e] at a
  have o : Pairwise fun i j => ⟪u i,u j⟫_ℂ = 0 := by
    rintro ⟨b,i⟩ ⟨c,j⟩ ne
    rcases lt_trichotomy i j with a|a|a
    · exact cross h b c i j a (by omega)
    · subst j;exact distinguish h b c (fun e => ne (by rw [e])) i
    · exact inner_eq_zero_symm.mp (cross h c b j i a (by omega))
  simpa [Slot] using (linearIndependent_of_ne_zero_of_inner_eq_zero nz o).fintype_card_le_finrank
abbrev Space (N : ℕ) := EuclideanSpace ℂ (Slot N)
def turn (N : ℕ) : Space N ≃ₗᵢ[ℂ] Space N :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.prodCongr (Equiv.refl Bool) (Equiv.addRight 1))
def input (N : ℕ) (b : Bool) : Space N := EuclideanSpace.single (b,0) 1
lemma turnStep (b : Bool) (i : ℕ) (hi : i ≤ N) :
    vec (turn N) (input N b) i = EuclideanSpace.single ((b,⟨i,by omega⟩) : Slot N) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Age.succ,ih (by omega)]
    unfold turn
    rw [EuclideanSpace.piLpCongrLeft_single]
    congr 1
    apply Prod.ext
    · rfl
    apply Fin.ext
    change ((⟨i,by omega⟩ : Fin (N+1)) + 1).val = _
    rw [Fin.val_add_one]
    simp [Fin.ext_iff,show i ≠ N by omega]
def query (g : Slot N → Bool) := Seven.mask (fun s (_ : Unit) => g s) ()
lemma maskZero (g : Slot N → Bool) (b : Bool) (i : ℕ) (hi : i ≤ N)
    (a : Bool) (e : g (b,⟨i,by omega⟩) ≠ a) :
    query g a (vec (turn N) (input N b) i) = 0 := by
  rw [turnStep b i hi]
  ext j
  by_cases q : j = ((b,⟨i,by omega⟩) : Slot N)
  · subst j;simp [query,Seven.mask,e]
  · simp [query,Seven.mask,q]
def used (k : ℕ) (s : Slot N) := decide (k < s.2.val)
def sign (k : ℕ) (s : Slot N) := if k < s.2.val then s.1 else true
theorem upper (seen : k < N) :
    Shows N k (turn N) (input N) (query (used k)) (query (sign k)) ∧
      finrank ℂ (Space N) = 2*(N+1) := by
  refine ⟨⟨seen,?_,?_,?_⟩,by simp [Space,Slot]⟩
  · intro b
    rw [Event.equivalence _ _ (Event.scheduled k b) seen]
    refine ⟨by omega,seen,by simp [input],?_,?_,?_⟩
    · exact (Seven.attains (fun s : Slot N => fun _ : Unit => used k s)).iso ()
    · intro i h
      apply maskZero _ _ _ (by omega)
      simp [used];omega
    · intro i h h'
      apply maskZero _ _ _ h'
      simp [used];omega
  · exact (Seven.attains (fun s : Slot N => fun _ : Unit => sign k s)).iso ()
  · intro b i h
    apply maskZero _ _ _ h
    rw [Line.program]
    by_cases e : k < i
    · cases b <;> simp [sign,e,show ¬ i < k+1 by omega,update,full]
    · simp [sign,e,show i < k+1 by omega,full]
-- audit lines
#print axioms translated
#print axioms elapsed
#print axioms cross
#print axioms distinguish
#print axioms lower
#print axioms turnStep
#print axioms maskZero
#print axioms upper
