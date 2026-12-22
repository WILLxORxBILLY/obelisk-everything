import Address

/- Combines the exact right-context quotient from H31 with H39's
   first-pair event. The index of a pass is a proof parameter. -/
namespace WholeTheory
open Futures Weights Refinement RecursiveReader Elapsed
open Address (response)
set_option autoImplicit false
abbrev C := scan none
abbrev Digit := Cell × Bool
local notation "E" => RecursiveReader.code
local notation "A" => false

def fires : Word → Bool
  | a::b::_ => !(a == b)
  | _ => false

def emitLayer (a : Digit) (w : Word) : Word :=
  if a.2 then E w ++ [A,A] ++ sample a.1 else A::A::(E w ++ sample a.1)

theorem layerLaw (a : Digit) (w : Word) :
    C (emitLayer a w) = w ∧ rest none (emitLayer a w) = a.1 := by
  rcases a with ⟨r,b⟩
  have h : C (E w ++ sample r) = w ∧ rest none (E w ++ sample r) = r := by
    have hh := decode w (sample r)
    cases r <;> simpa only [sample,scan,rest,storeNext,List.append_nil,C] using hh
  cases b
  · exact h
  · simp only [emitLayer,ite_true,List.append_assoc]
    have hh := decode w ([A,A] ++ sample r)
    cases r <;> simpa [C,scan,rest,storeNext,sample] using hh

theorem firstDecision (a : Digit) (w : Word) (hw : w ≠ []) :
    fires (emitLayer a w) = a.2 := by
  cases w with
  | nil => contradiction
  | cons x xs => rcases a with ⟨r,b⟩; cases b <;> cases x <;> rfl

def encode : List Digit → Word → Word
  | [], y => y
  | a::s, y => emitLayer a (encode s y)

theorem inhabitedWord (s : List Digit) (y : Word) (hy : y ≠ []) :
    encode s y ≠ [] := by
  cases s with
  | nil => exact hy
  | cons a s => rcases a with ⟨r,b⟩; cases b <;> simp [encode,emitLayer]

def trace : ℕ → Word → List Digit
  | 0, _ => []
  | n+1, w => (rest none w,fires w)::trace n (C w)

def descend : ℕ → Word → Word
  | 0, w => w
  | n+1, w => descend n (C w)

theorem productLaw (s : List Digit) (y : Word) (hy : y ≠ []) :
    trace s.length (encode s y) = s ∧ descend s.length (encode s y) = y := by
  induction s with
  | nil => exact ⟨rfl,rfl⟩
  | cons a s ih =>
    rw [List.length_cons,encode,trace,descend,(layerLaw a _).1,(layerLaw a _).2,
        firstDecision a _ (inhabitedWord s y hy),ih.1,ih.2]
    exact ⟨rfl,rfl⟩

theorem responseHead (x y : Word) :
    response x = response y ↔
    rest none x = rest none y ∧ response (C x) = response (C y) := by
  constructor
  · intro e
    let d := x.length + y.length + 1
    have hp : d < 2^d := Nat.lt_two_pow_self
    have lx : (C x).length ≤ x.length := by
      have t : 2 * (C x).length ≤ x.length := RecursiveStorage.contract x
      omega
    have ly : (C y).length ≤ y.length := by
      have t : 2 * (C y).length ≤ y.length := RecursiveStorage.contract y
      omega
    have le : 2^d ≤ 2^(d+1) := Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ)) (Nat.le_succ d)
    have lt : x.length < d ∧ y.length < d := by unfold d; omega
    rw [Address.normal (d+1) x (by omega),Address.normal (d+1) y (by omega)] at e
    have eq := Address.separate ((liveSize (d+1) x).trans (liveSize (d+1) y).symm) e
    change rest none x :: live d (C x) = rest none y :: live d (C y) at eq
    rw [List.cons.injEq] at eq
    refine ⟨eq.1,?_⟩
    rw [Address.normal d (C x) (by omega),Address.normal d (C y) (by omega)]
    exact congrArg (fun s => response (seed s)) eq.2
  · rintro ⟨e,t⟩
    funext v
    have h := congrFun t (scan (rest none y) v)
    unfold response C at h
    apply propext
    unfold response
    rw [Address.unfoldClosed (x ++ v),Address.unfoldClosed (y ++ v),
        Address.restJoin,Address.restJoin,joinScan,joinScan,e,h]

theorem profileSplit (n : ℕ) (x y : Word) :
    response x = response y ↔
    (trace n x).map Prod.fst = (trace n y).map Prod.fst ∧
    response (descend n x) = response (descend n y) := by
  induction n generalizing x y with
  | zero => simp only [trace,descend,true_and]
  | succ n ih =>
    rw [responseHead,ih (C x) (C y),trace,trace,descend,descend,
        List.map_cons,List.map_cons,List.cons.injEq,and_assoc]

theorem nonemptyRepresentative (y : Word) :
    ∃ z : Word, z ≠ [] ∧ response z = response y := by
  cases y with
  | nil => exact ⟨[A,A],by decide,(responseHead _ _).mpr ⟨rfl,rfl⟩⟩
  | cons a y => exact ⟨a::y,by simp,rfl⟩

theorem everyProfile (x : Word) (n : ℕ) (s : List Digit) (l : s.length = n)
    (h : s.map Prod.fst = (trace n x).map Prod.fst) :
    ∃ w, response w = response x ∧ trace n w = s := by
  obtain ⟨z,hz,ez⟩ := nonemptyRepresentative (descend n x)
  have e := productLaw s z hz
  rw [l] at e
  refine ⟨encode s z, (profileSplit n _ _).mpr ?_, e.1⟩
  rw [e.1,e.2]
  exact ⟨h,ez⟩

abbrev Tape (n : ℕ) := Fin n → Digit
def prepared (n : ℕ) (y : Word) (a : Tape n) := encode (List.ofFn a) y

theorem observe (n : ℕ) (y : Word) (hy : y ≠ []) (a : Tape n) :
    trace n (prepared n y a) = List.ofFn a ∧ descend n (prepared n y a) = y := by
  simpa only [List.length_ofFn, prepared] using productLaw (List.ofFn a) y hy

theorem exactRepair (n : ℕ) (y : Word) (hy : y ≠ []) {Z : Type} (tag : Tape n → Z) :
    Native.Rec (fun a => (response (descend n (prepared n y a)),tag a))
      (fun a => trace n (prepared n y a)) ↔ Function.Injective tag := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b eq
    have same := h a b (Prod.ext
      (congrArg response ((observe n y hy a).2.trans (observe n y hy b).2.symm)) eq)
    rw [(observe n y hy a).1,(observe n y hy b).1] at same
    exact List.ofFn_injective same
  · intro inj a b e
    have eq : a = b := inj (Prod.mk.inj e).2
    rw [eq]

theorem six (n : ℕ) : Fintype.card (Tape n) = 6^n := by
  simp [Tape,Digit,Cell]

theorem sharp (n : ℕ) (y : Word) (hy : y ≠ []) :
    (∀ (Z : Type) [Fintype Z] (tag : Tape n → Z),
       Native.Rec (fun a => (response (descend n (prepared n y a)),tag a))
         (fun a => trace n (prepared n y a)) → 6^n ≤ Fintype.card Z) ∧
    Native.Rec (fun a => (response (descend n (prepared n y a)),a))
      (fun a => trace n (prepared n y a)) := by
  constructor
  · intro Z _ tag h
    rw [← six n]
    exact Fintype.card_le_of_injective tag ((exactRepair n y hy tag).mp h)
  · exact (exactRepair n y hy id).mpr Function.injective_id

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms observe
#print axioms exactRepair
#print axioms six
#print axioms sharp
#print axioms layerLaw
#print axioms firstDecision
#print axioms inhabitedWord
#print axioms productLaw
#print axioms responseHead
#print axioms profileSplit
#print axioms nonemptyRepresentative
#print axioms everyProfile
/-- No finite prescribed event pattern is excluded by a full suffix profile. -/
theorem unrestricted (x : Word) (n : ℕ) (b : ℕ → Bool) :
    ∃ w : Word, w ≠ [] ∧ response w = response x ∧
      ∀ i, i < n → fires (descend i w) = b i := by
  induction n generalizing x b with
  | zero =>
    obtain ⟨w,hw,eq⟩ := nonemptyRepresentative x
    exact ⟨w,hw,eq,fun i hi => False.elim (by omega)⟩
  | succ n ih =>
    obtain ⟨u,hu,eq,h⟩ := ih (C x) (fun i => b (i+1))
    let d : Digit := (rest none x, b 0)
    have e := layerLaw d u
    refine ⟨emitLayer d u, inhabitedWord [d] u hu, (responseHead _ _).mpr ⟨e.2,?_⟩,?_⟩
    · rw [e.1,eq]
    · intro i hi
      cases i with
      | zero => exact firstDecision d u hu
      | succ i =>
        rw [descend,e.1]
        exact h i (by omega)

/-- Linear independence holds on *each* response fibre separately. -/
theorem independentWithin (x : Word) :
    LinearIndependent ℝ (fun i : ℕ =>
      fun w : {w : Word // response w = response x} =>
        if fires (descend i w.val) then (1:ℝ) else 0) := by
  classical
  apply linearIndependent_iff'.mpr
  intro s a eq i hi
  let m := s.max' ⟨i,hi⟩
  obtain ⟨w,_,same,h⟩ := unrestricted x (m+1) (fun j => decide (j = i))
  have ev : ∑ j ∈ s, a j * (if fires (descend j w) then (1:ℝ) else 0) = 0 := by
    simpa only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] using
      congrFun eq (⟨w,same⟩ : {w : Word // response w = response x})
  have lim (j : ℕ) (hj : j ∈ s) : j < m+1 := Nat.lt_succ_of_le (Finset.le_max' s j hj)
  rw [Finset.sum_eq_single i] at ev
  · simpa [h i (lim i hi)] using ev
  · intro j hj ne
    simp [h j (lim j hj),ne]
  · exact fun absent => False.elim (absent hi)

#print axioms unrestricted
#print axioms independentWithin
end WholeTheory
