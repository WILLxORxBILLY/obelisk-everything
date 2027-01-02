import Persistence

/-! A neutral state, active names, a zero answer on the diagonal, and
exchange symmetry. No limit on the number of names and no assumption
about how a question alters the state. -/
namespace ChangeQuestion.Charge
open Return
set_option autoImplicit false
variable {Q : Type}

structure Formula (M : Machine Q (Option Q)) : Prop where
  neutral : ∀ i, M.answer i none = false
  active : ∀ i j, M.answer i (some j) = true ↔ i ≠ j
  enter : ∀ i, M.step i none = some i
  exit : ∀ i, M.step i (some i) = none
  cross : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → M.step i (some j) = some k

open scoped Classical
noncomputable def swap (a b x : Q) := if x = a then b else if x = b then a else x

structure Symmetric (M : Machine Q (Option Q)) : Prop where
  answer : ∀ a b i p, M.answer (swap a b i) (p.map (swap a b)) = M.answer i p
  step : ∀ a b i p, M.step (swap a b i) (p.map (swap a b)) = (M.step i p).map (swap a b)

def Trace (M : Machine Q (Option Q)) (x y z : Q) :=
  diff M none x y = true ∧
  diff M (M.step x none) y z = true ∧
  diff M (M.step y (M.step x none)) z x = false

theorem self (a b : Q) : swap a b a = b := by simp [swap]

theorem away {a b x : Q} (xa : x ≠ a) (xb : x ≠ b) : swap a b x = x := by
  simp [swap,xa,xb]

theorem twice (a b x : Q) : swap a b (swap a b x) = x := by
  unfold swap
  grind

theorem inj (a b : Q) : Function.Injective (swap a b) :=
  fun x y e => (twice a b x).symm.trans ((congrArg (swap a b) e).trans (twice a b y))

variable {M : Machine Q (Option Q)}
variable (diag : ∀ i, M.answer i (some i) = false) (sym : Symmetric M)

include sym

theorem align {a b i j : Q} (ab : a ≠ b) (ij : i ≠ j) :
    ∃ f : Q → Q, Function.Injective f ∧ f a = i ∧ f b = j ∧
      M.answer i (some j) = M.answer a (some b) ∧
      M.step i (some j) = (M.step a (some b)).map f := by
  let g := swap a i
  have ga : g a = i := self _ _
  have off : i ≠ g b := fun e => ab (inj a i (ga.trans e))
  let h := swap (g b) j
  have ha : h (g a) = i := by rw [ga]; exact away off ij
  have hb : h (g b) = j := self _ _
  refine ⟨fun r => h (g r),fun u v e => inj a i (inj (g b) j e),ha,hb,?_,?_⟩
  · have move : M.answer (h (g a)) (some (h (g b))) = M.answer (g a) (some (g b)) :=
      sym.answer _ _ _ (some _)
    rw [ha,hb] at move
    exact move.trans (sym.answer a i a (some b))
  · have move : M.step (h (g a)) (some (h (g b))) = (M.step (g a) (some (g b))).map h :=
      sym.step _ _ _ (some _)
    have move' : M.step (g a) (some (g b)) = (M.step a (some b)).map g :=
      sym.step a i a (some b)
    rw [ha,hb,move',Option.map_map] at move
    exact move

theorem uniform (i j : Q) : M.answer i none = M.answer j none := by
  have eq := sym.answer j i j none
  rw [self,Option.map_none] at eq
  exact eq

omit sym in
/-- When the inputs mention a single name, no different name is fixed
by all permissible exchanges. -/
theorem fixed_options {i j k : Q} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k)
    (p : Option Q) (fix : ∀ a b, i ≠ a → i ≠ b → p.map (swap a b) = p) :
    p = none ∨ p = some i := by
  cases p with
  | none => exact .inl rfl
  | some r =>
    by_cases ri : r = i
    · exact .inr (by rw [ri])
    have all (t : Q) (ne : i ≠ t) : t = r := by
      have e := fix r t (Ne.symm ri) ne
      rw [Option.map_some,self] at e
      exact Option.some.inj e
    exact (jk ((all j ij).trans (all k ik).symm)).elim

theorem gate {i j k : Q} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k)
    (p : Option Q) (inside : p = none ∨ p = some i) :
    M.step i p = none ∨ M.step i p = some i := by
  apply fixed_options ij ik jk
  intro a b ia ib
  have e := sym.step a b i p
  have same : p.map (swap a b) = p := by
    rcases inside with rfl|rfl
    · rfl
    rw [Option.map_some,away ia ib]
  rw [away ia ib,same] at e
  exact e.symm

theorem cover {x y z : Q} (xz : x ≠ z) (yz : y ≠ z)
    (jump : M.step y (some x) = some z) (t : Q) : t = x ∨ t = y ∨ t = z := by
  by_cases a : t = x
  · exact .inl a
  by_cases b : t = y
  · exact .inr (.inl b)
  have symm := sym.step z t y (some x)
  rw [away yz (Ne.symm b),Option.map_some,away xz (Ne.symm a),jump,
    Option.map_some,self] at symm
  exact .inr (.inr (Option.some.inj symm.symm))

theorem remaining {x y z : Q} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (jump : M.step y (some x) = some z)
    {i j k : Q} (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) :
    M.step i (some j) = some k := by
  obtain ⟨g,injg,gy,gx,_,move⟩ := align sym (Ne.symm xy) ij
  have nz : g z ≠ i := by rw [← gy]; exact fun e => yz (injg e.symm)
  have mz : g z ≠ j := by rw [← gx]; exact fun e => xz (injg e.symm)
  have full := cover sym xz yz jump
  have hit : g z = k := by
    have ai := full i
    have aj := full j
    have ak := full k
    have az := full (g z)
    grind
  rw [move,jump,Option.map_some,hit]

theorem enter_all {x y z : Q} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (record : Trace M x y z) (i : Q) : M.step i none = some i := by
  have first := record.1
  rw [diff] at first
  have seed : M.step x none = some x := by
    rcases gate sym xy xz yz none (.inl rfl) with n|e
    · rw [n,uniform sym x y,Bool.xor_self] at first
      exact Bool.noConfusion first
    exact e
  have e := sym.step x i x none
  rw [self,Option.map_none,seed,Option.map_some,self] at e
  exact e

theorem exit_all {z : Q} (e : M.step z (some z) = none) (i : Q) :
    M.step i (some i) = none := by
  have a := sym.step z i z (some z)
  rw [self,Option.map_some,self,e,Option.map_none] at a
  exact a

include diag

theorem force {x y z : Q} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (record : Trace M x y z) :
    (∀ i, i = x ∨ i = y ∨ i = z) ∧ Formula M := by
  have entry := enter_all sym xy yz xz record
  have off {i j : Q} (ne : i ≠ j) : M.answer i (some j) = M.answer y (some x) := by
    obtain ⟨_,_,_,_,eq,_⟩ := align sym (Ne.symm xy) ne
    exact eq
  obtain ⟨first,second,third⟩ := record
  rw [diff,entry] at first
  rw [entry,diff] at second
  rw [entry,diff] at third
  have active : ∃ r, M.step y (some x) = some r := by
    cases e : M.step y (some x) with
    | some r => exact ⟨r,rfl⟩
    | none =>
      rw [e,entry,off xz,uniform sym z x,first] at third
      exact Bool.noConfusion third
  obtain ⟨r,jump⟩ := active
  rw [jump] at second third
  have rz : r = z := by
    apply Classical.byContradiction
    intro d
    rw [off (Ne.symm d),Bool.xor_self] at second
    exact Bool.noConfusion second
  subst r
  rw [diag,Bool.xor_false] at second
  rw [second] at first
  have neutral (i : Q) : M.answer i none = false := by
    rw [uniform sym i x]
    revert first
    cases M.answer x none <;> decide
  have exit : M.step z (some z) = none := by
    rcases gate sym (Ne.symm xz) (Ne.symm yz) xy (some z) (.inr rfl) with e|e
    · exact e
    rw [diag,e,off xz,second] at third
    exact Bool.noConfusion third
  refine ⟨cover sym xz yz jump,neutral,?_,entry,exit_all sym exit,?_⟩
  · intro i j
    by_cases eq : i = j
    · subst j; simp [diag]
    exact ⟨fun _ => eq,fun _ => (off eq).trans second⟩
  exact fun _ _ _ a b c => remaining sym xy yz xz jump a b c

omit diag sym

/-- A single common change of answer labels. -/
def normalize (M : Machine Q (Option Q)) (bit : Bool) : Machine Q (Option Q) where
  step := M.step
  answer i p := xor bit (M.answer i p)

theorem unchanged (bit : Bool) (p : Option Q) (i j : Q) :
    diff (normalize M bit) p i j = diff M p i j := by
  simp only [diff,normalize]
  cases bit <;> cases M.answer i p <;> cases M.answer j (M.step i p) <;> rfl

theorem same_records (bit : Bool) (p : Option Q) (w : List Q) :
    Agrees (normalize M bit) M p p w := by
  have path (t : Option Q) (u : List Q) :
      go (normalize M bit) t u = go M t u := by
    induction u generalizing t with
    | nil => rfl
    | cons i u ih => exact ih (M.step i t)
  intro u i j _ _
  rw [path,unchanged]

include sym
theorem common_diagonal (x i : Q) : M.answer i (some i) = M.answer x (some x) := by
  have e := sym.answer x i x (some x)
  rw [self,Option.map_some,self] at e
  exact e

/-- A diagonal polarity is unnecessary. The same common bit works for
all names, and removing it preserves every disagreement record. -/
theorem unoriented {x y z : Q} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (record : Trace M x y z) :
    (∀ i, i = x ∨ i = y ∨ i = z) ∧ Formula (normalize M (M.answer x (some x))) := by
  let c := M.answer x (some x)
  have zero (i : Q) : (normalize M c).answer i (some i) = false := by
    change xor c (M.answer i (some i)) = false
    rw [common_diagonal sym x i]
    exact Bool.xor_self c
  have cov : Symmetric (normalize M c) :=
    ⟨fun a b i p => congrArg (xor c) (sym.answer a b i p),sym.step⟩
  apply force zero cov xy yz xz
  unfold Trace
  rw [unchanged,unchanged,unchanged]
  exact record

end ChangeQuestion.Charge
#print axioms ChangeQuestion.Charge.unchanged
#print axioms ChangeQuestion.Charge.same_records
#print axioms ChangeQuestion.Charge.common_diagonal
#print axioms ChangeQuestion.Charge.unoriented
#print axioms ChangeQuestion.Charge.align
#print axioms ChangeQuestion.Charge.uniform
#print axioms ChangeQuestion.Charge.fixed_options
#print axioms ChangeQuestion.Charge.gate
#print axioms ChangeQuestion.Charge.cover
#print axioms ChangeQuestion.Charge.remaining
#print axioms ChangeQuestion.Charge.enter_all
#print axioms ChangeQuestion.Charge.exit_all
#print axioms ChangeQuestion.Charge.force
