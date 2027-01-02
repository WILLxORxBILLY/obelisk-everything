import Storage

/- The alphabet, code, pass, decoding identity and contraction are the saved
   RecursiveReader / RecursiveStorage ones. No assumption on a source law. -/
namespace ClosureVerdict
open Futures Weights Refinement RecursiveReader
set_option autoImplicit false

abbrev C := scan none
local notation "E" => RecursiveReader.code
local notation "A" => false
local notation "B" => true

def atPass : ℕ → Word → Word
  | 0, w => w
  | n+1, w => atPass n (C w)

theorem silent (n : ℕ) : atPass n [] = [] := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

theorem terminates (w : Word) (n : ℕ) (h : w.length ≤ n) :
    atPass n w = [] := by
  induction n generalizing w with
  | zero => simp only [Nat.le_zero,List.length_eq_zero_iff] at h; exact h
  | succ n ih =>
    have hc : 2 * (C w).length ≤ w.length := RecursiveStorage.contract w
    exact ih (C w) (by omega)

theorem rightInverse (w : Word) : C (E w) = w := by
  simpa only [List.append_nil,scan] using (decode w []).1

def liftWord : ℕ → Word → Word
  | 0,w => w
  | n+1,w => E (liftWord n w)

theorem unwind (n j : ℕ) (w : Word) :
    atPass (n+j) (liftWord n w) = atPass j w := by
  induction n with
  | zero => rw [Nat.zero_add]; rfl
  | succ n ih => rw [Nat.succ_add,atPass,liftWord,rightInverse,ih]

variable {Y : Type}

theorem lastChange (q : Word → Y) (non : ∃ w, q w ≠ q []) :
    ∃ u, q u ≠ q [] ∧ ∀ j, q (atPass (j+1) u) = q [] := by
  obtain ⟨w,hw⟩ := non
  suffices aux : ∀ n : ℕ, ∀ x : Word, x.length ≤ n →
      (∃ i, q (atPass i x) ≠ q []) →
      ∃ u, q u ≠ q [] ∧ ∀ j, q (atPass (j+1) u) = q [] from
    aux w.length w le_rfl ⟨0,hw⟩
  intro n
  induction n with
  | zero =>
    rintro x hx ⟨i, hi⟩
    exact False.elim (hi (congrArg q (terminates x i (by omega))))
  | succ n ih =>
    rintro x hx ⟨i, hi⟩
    have h : 2 * (C x).length ≤ x.length := RecursiveStorage.contract x
    by_cases e : ∃ j, q (atPass j (C x)) ≠ q []
    · exact ih (C x) (by omega) e
    · push Not at e
      cases i with
      | zero => exact ⟨x, hi, fun j => e j⟩
      | succ i => exact False.elim (hi (e i))

theorem triangle (q : Word → Y) (non : ∃ w, q w ≠ q []) :
    ∃ u, ∀ i, q (atPass i (liftWord i u)) ≠ q (atPass i []) ∧
      ∀ j, i < j → q (atPass j (liftWord i u)) = q (atPass j []) := by
  obtain ⟨u, h, tail⟩ := lastChange q non
  refine ⟨u, fun i => ⟨?_, ?_⟩⟩
  · have h0 : atPass i (liftWord i u) = u := unwind i 0 u
    rw [silent,h0]
    exact h
  · intro j lt
    obtain ⟨k, hk⟩ : ∃ k, j = i+(k+1) := ⟨j-i-1, by omega⟩
    rw [hk,unwind,silent,tail]

theorem noLaterFormula (q : Word → Y) (non : ∃ w, q w ≠ q []) (i : ℕ)
    (f : (ℕ → Y) → Y) :
    ¬ ∀ x, q (atPass i x) = f (fun k => q (atPass (i+1+k) x)) := by
  obtain ⟨u,h⟩ := triangle q non
  intro HF
  apply (h i).1
  rw [HF (liftWord i u), HF []]
  apply congrArg f
  funext k
  exact (h i).2 _ (by omega)

theorem independent (q : Word → ℝ) (non : ∃ w, q w ≠ q []) :
    LinearIndependent ℝ (fun i : ℕ => fun x : Word => q (atPass i x)) := by
  classical
  obtain ⟨u, h⟩ := triangle q non
  apply linearIndependent_iff'.mpr
  intro s a eq i hi
  by_contra hn
  let support := s.filter (fun j => a j ≠ 0)
  have hs : support.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi,hn⟩⟩
  let m := support.min' hs
  have hm : m ∈ s ∧ a m ≠ 0 := Finset.mem_filter.mp (support.min'_mem hs)
  have ev (w : Word) : ∑ j ∈ s, a j * q (atPass j w) = 0 := by
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using congrFun eq w
  have diff := congrArg₂ (· - ·) (ev (liftWord m u)) (ev [])
  rw [← Finset.sum_sub_distrib, sub_zero, Finset.sum_eq_single m] at diff
  · rw [← mul_sub] at diff
    exact (mul_ne_zero hm.2 (sub_ne_zero.mpr (h m).1)) diff
  · intro j hj ne
    by_cases hz : a j = 0
    · simp [hz]
    · have le : m ≤ j := Finset.min'_le support j (Finset.mem_filter.mpr ⟨hj,hz⟩)
      rw [(h m).2 j (by omega),sub_self]
  · exact fun absent => False.elim (absent hm.1)

/- The first aligned comparison is one of the decisions made by scan itself. -/
def fires : Word → Bool
  | a::b::_ => !(a == b)
  | _ => false

def layer (b : Bool) (w : Word) : Word :=
  if b then E w ++ [A,A] else A::A::E w

theorem deshift (b : Bool) (w : Word) : C (layer b w) = w := by
  cases b
  · exact rightInverse w
  · simpa [C,layer,scan] using (decode w [A,A]).1

theorem starts (b : Bool) (w : Word) (hw : w ≠ []) :
    fires (layer b w) = b := by
  cases w with
  | nil => contradiction
  | cons a w => cases a <;> cases b <;> rfl

def build : List Bool → Word
  | [] => [A,A]
  | b::bs => layer b (build bs)

theorem liveWord (bs : List Bool) : build bs ≠ [] := by
  cases bs with
  | nil => decide
  | cons b bs => cases b <;> simp [build,layer]

def record : ℕ → Word → List Bool
  | 0,_ => []
  | n+1,w => fires w :: record n (C w)

theorem exactRecord (bs : List Bool) :
    record bs.length (build bs) = bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    rw [List.length_cons,build,record,starts b _ (liveWord bs),deshift,ih]

theorem sameEnd (bs : List Bool) :
    atPass bs.length (build bs) = [A,A] := by
  induction bs with
  | nil => rfl
  | cons b bs ih => rw [List.length_cons,build,atPass,deshift,ih]

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem extensionCriterion (n : ℕ) {Z : Type} (extra : Word → Z) :
    Recovers (fun x => (record n x, extra x)) (record (n+1)) ↔
    ∀ x y, record n x = record n y → extra x = extra y →
      fires (atPass n x) = fires (atPass n y) := by
  have snoc (k : ℕ) (w : Word) :
      record (k+1) w = record k w ++ [fires (atPass k w)] := by
    induction k generalizing w with
    | zero => rfl
    | succ k ih => rw [record,ih]; rfl
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y hp he
    have t := h x y (Prod.ext hp he)
    rw [snoc n x, snoc n y, hp] at t
    simpa using t
  · intro h x y he
    obtain ⟨hp,hz⟩ := Prod.mk.inj he
    rw [snoc n x,snoc n y,h x y hp hz,hp]

/-- The hypothesis is exactly the previous Address.unfoldClosed law.
    The proof quantifies over every test satisfying it. -/
theorem allSuffixes (D : Word → Prop)
    (law : ∀ w, D w ↔ rest none w = none ∧ D (C w)) (bs : List Bool) (v : Word) :
    D (build bs ++ v) ↔ D v := by
  induction bs generalizing v with
  | nil =>
    rw [law (build [] ++ v), law v]
    rfl
  | cons b bs ih =>
    have pair : C (build (b::bs) ++ v) = build bs ++ C v ∧
        rest none (build (b::bs) ++ v) = rest none v := by
      cases b
      · exact decode (build bs) v
      · simp only [build,layer,ite_true,List.append_assoc]
        exact decode (build bs) ([A,A] ++ v)
    rw [law (build (b::bs) ++ v), pair.1, pair.2, ih (C v), law v]

theorem traceRepair (D : Word → Prop)
    (law : ∀ w, D w ↔ rest none w = none ∧ D (C w))
    {Z : Type} (tag : List Bool → Z) :
    Recovers (fun bs => ((fun v : Word => D (build bs ++ v)), tag bs))
      (fun bs => record bs.length (build bs)) ↔ Function.Injective tag := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have common (bs : List Bool) : (fun v : Word => D (build bs ++ v)) = D :=
    funext fun v => propext (allSuffixes D law bs v)
  constructor
  · intro h x y e
    have t := h x y (Prod.ext ((common x).trans (common y).symm) e)
    rwa [exactRecord x, exactRecord y] at t
  · intro h x y e
    have eq : x = y := h (Prod.mk.inj e).2
    rw [eq]

#print axioms allSuffixes
#print axioms traceRepair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms silent
#print axioms terminates
#print axioms rightInverse
#print axioms unwind
#print axioms lastChange
#print axioms triangle
#print axioms noLaterFormula
#print axioms independent
#print axioms deshift
#print axioms starts
#print axioms liveWord
#print axioms exactRecord
#print axioms sameEnd
#print axioms extensionCriterion
end ClosureVerdict
