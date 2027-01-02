import Blocks

namespace ChangeQuestion.Lower
open Return Triangle Blocks Realize
set_option autoImplicit false
variable {Q S T : Type} {M : Machine Q S} {N : Machine Q T} {s : S} {t : T}

/-! Independent parameters occupy the ordered off-diagonal positions
of an n by n table. Use the diagonal for the initial potential and
omit a single anchored entry. This yields n² − 1 arbitrary bits. -/

def grid (L K : List Q) := L.flatMap (fun i => K.map (fun j => (i,j)))

theorem grid_mem {i j : Q} {L K : List Q} :
    (i,j) ∈ grid L K ↔ i ∈ L ∧ j ∈ K := by
  simp [grid]

theorem grid_size (L K : List Q) : (grid L K).length = L.length * K.length := by
  induction L with
  | nil => simp [grid]
  | cons i L ih =>
    unfold grid at *
    simp only [List.flatMap_cons,List.length_append,List.length_map,ih,
      List.length_cons,Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem distinct {L K : List Q} (l : L.Nodup) (k : K.Nodup) : (grid L K).Nodup := by
  induction L with
  | nil => simp [grid]
  | cons i L ih =>
    obtain ⟨notin,rem⟩ := List.nodup_cons.mp l
    change (K.map (fun j => (i,j)) ++ grid L K).Nodup
    rw [List.nodup_append]
    refine ⟨List.Pairwise.map _ ?_ k,ih rem,?_⟩
    · intro a b h
      simp [h]
    · intro p hp q hq eq
      subst q
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hp
      exact notin (grid_mem.mp hq).1

theorem fill {L : List Q} (nodup : L.Nodup) (r : List Bool) (h : r.length = L.length) :
    ∃ f : Q → Bool, L.map f = r := by
  classical
  induction L generalizing r with
  | nil => exact ⟨fun _ => false,by simp_all⟩
  | cons i L ih =>
    obtain ⟨off,rem⟩ := List.nodup_cons.mp nodup
    cases r with
    | nil => simp at h
    | cons v r =>
      obtain ⟨f,e⟩ := ih rem r (by simpa using h)
      refine ⟨fun j => if j = i then v else f j,?_⟩
      rw [List.map_cons,← e,ite_eq_left rfl]
      apply congrArg (List.cons _)
      apply List.map_congr_left
      intro j hj
      exact ite_eq_right (by intro h; subst j; exact off hj)

section Model
variable [DecidableEq Q]
def slots (a : Q) (L : List Q) := (grid L L).erase (a,a)
def table (f : Q × Q → Bool) (i j : Q) := if i = j then false else f (i,j)
def initial (a : Q) (f : Q × Q → Bool) : Carrier Q :=
  (fun i => if i = a then false else f (i,i),fun _ => false)
def device (f : Q × Q → Bool) := machine (table f)
theorem diag (f : Q × Q → Bool) (i : Q) : table f i i = false := ite_eq_left rfl
theorem legal (a : Q) (f : Q × Q → Bool) :
    Stable (device f) (initial a f) ∧ Coherent (device f) (initial a f) :=
  laws _ (diag f) _

theorem independent (a : Q) (L : List Q) (h : a ∈ L) (nodup : L.Nodup)
    (f g : Q × Q → Bool) (agree : Agrees (device f) (device g)
      (initial a f) (initial a g) (program L)) :
    (slots a L).map f = (slots a L).map g := by
  have read := recover (legal a f).1 (legal a f).2 (legal a g).1 (legal a g).2 L agree
  apply List.map_congr_left
  rintro ⟨i,j⟩ member
  obtain ⟨ne,present⟩ := (distinct nodup nodup).mem_erase_iff.mp member
  obtain ⟨hi,hj⟩ := grid_mem.mp present
  by_cases equal : i = j
  · subst j
    have diff : i ≠ a := fun e => ne (by rw [e])
    have e := (read i hi a h).2
    unfold device at e
    rw [second_bit _ (diag f),second_bit _ (diag g)] at e
    simpa [initial,diff] using e
  · have e := (read i hi j hj).1
    unfold device at e
    rw [outer_bit _ (diag f),outer_bit _ (diag g)] at e
    simpa [table,equal] using e
end Model
def trial (M : Machine Q S) (s : S) : List Q → List Bool
  | [] => []
  | [_] => []
  | i::j::w => diff M s i j :: trial M (M.step i s) (j::w)

theorem size (M : Machine Q S) (s : S) (w : List Q) :
    (trial M s w).length = w.length - 1 := by
  induction w generalizing s with
  | nil => rfl
  | cons i w ih =>
    cases w with
    | nil => rfl
    | cons j w => simp only [trial,List.length_cons]; rw [ih,List.length_cons]; omega

theorem agree_of_trial (w : List Q) (e : trial M s w = trial N t w) :
    Agrees M N s t w := by
  intro u i j v eq
  subst w
  induction u generalizing s t with
  | nil =>
    simp only [List.nil_append,trial] at e
    exact (List.cons.inj e).1
  | cons k u ih =>
    rw [List.cons_append] at e
    apply ih
    match h : u ++ i::j::v with
    | [] => simp at h
    | l::p =>
      rw [h,trial,trial] at e
      exact (List.cons.inj e).2

private def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

private theorem length_words (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [words,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ]; omega

private theorem mem_words (w : List Bool) (n : Nat) : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words]
    | cons b w => cases b <;> simp [words,ih]

private theorem nodup_words (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words,List.nodup_append]
    refine ⟨List.Pairwise.map _ ?_ ih,List.Pairwise.map _ ?_ ih,?_⟩
    · intro a b h; simp [h]
    · intro a b h; simp [h]
    · simp


theorem collision [DecidableEq Q] (a : Q) (L : List Q) (h : a ∈ L) (nodup : L.Nodup)
    (w : List Q) (short : w.length - 1 < L.length * L.length - 1) :
    ∃ f g : Q × Q → Bool, Agrees (device f) (device g) (initial a f) (initial a g) w ∧
      ¬ Agrees (device f) (device g) (initial a f) (initial a g) (program L) := by
  classical
  apply Classical.byContradiction
  intro none
  let raw (f : Q × Q → Bool) := trial (device f) (initial a f) w
  let read (v : List Bool) :=
    if hv : ∃ f, raw f = v then (slots a L).map (Classical.choose hv) else []
  have left (f : Q × Q → Bool) : read (raw f) = (slots a L).map f := by
    have hit : ∃ g, raw g = raw f := ⟨f,rfl⟩
    unfold read
    rw [dite_eq_left hit]
    apply independent a L h nodup
    exact Classical.byContradiction fun bad =>
      none ⟨_,f,agree_of_trial w (Classical.choose_spec hit),bad⟩
  have subset : words (L.length * L.length - 1) ⊆ (words (w.length - 1)).map read := by
    intro r hr
    have size : r.length = (slots a L).length := by
      rw [slots,List.length_erase_of_mem (grid_mem.mpr ⟨h,h⟩),grid_size]
      exact (mem_words _ _).mp hr
    obtain ⟨f,hf⟩ := fill ((distinct nodup nodup).erase (a,a)) r size
    exact List.mem_map.mpr ⟨raw f,(mem_words _ _).mpr (ChangeQuestion.Lower.size _ _ w),
      (left f).trans hf⟩
  have le := (nodup_words _).length_le_of_subset subset
  rw [length_words,List.length_map,length_words] at le
  exact (Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1 < 2) short)) le

theorem sharp [DecidableEq Q] (L : List Q) (nodup : L.Nodup) (two : 2 ≤ L.length)
    (w : List Q) (short : w.length < L.length * L.length) :
    ∃ (A B : Machine Q (Carrier Q)) (s t : Carrier Q),
      Stable A s ∧ Coherent A s ∧ Stable B t ∧ Coherent B t ∧
      Agrees A B s t w ∧ ¬ Agrees A B s t (program L) := by
  cases L with
  | nil => simp at two
  | cons a L =>
    have big := Nat.mul_le_mul two two
    obtain ⟨f,g,ok,bad⟩ := collision a (a::L) (by simp) nodup w (by omega)
    exact ⟨_,_,_,_,(legal a f).1,(legal a f).2,(legal a g).1,(legal a g).2,ok,bad⟩

/-- Every record of the square word is realized by an admissible
system. Thus observation of a single run has no spare consistency bit. -/
theorem saturation [DecidableEq Q] (a : Q) (L : List Q) (h : a ∈ L) (nodup : L.Nodup)
    (r : List Bool) (size : r.length = L.length * L.length - 1) :
    ∃ f : Q × Q → Bool, trial (device f) (initial a f) (program L) = r := by
  classical
  apply Classical.byContradiction
  intro missing
  let raw (f : Q × Q → Bool) := trial (device f) (initial a f) (program L)
  let read (v : List Bool) :=
    if hv : ∃ f, raw f = v then (slots a L).map (Classical.choose hv) else []
  have left (f : Q × Q → Bool) : read (raw f) = (slots a L).map f := by
    have hit : ∃ g, raw g = raw f := ⟨f,rfl⟩
    unfold read
    rw [dite_eq_left hit]
    exact independent a L h nodup _ _ (agree_of_trial _ (Classical.choose_spec hit))
  let n := L.length * L.length - 1
  have subset : words n ⊆ ((words n).erase r).map read := by
    intro v hv
    have count : v.length = (slots a L).length := by
      rw [slots,List.length_erase_of_mem (grid_mem.mpr ⟨h,h⟩),grid_size]
      exact (mem_words _ _).mp hv
    obtain ⟨f,hf⟩ := fill ((distinct nodup nodup).erase (a,a)) v count
    refine List.mem_map.mpr ⟨raw f,?_,(left f).trans hf⟩
    rw [(nodup_words _).mem_erase_iff]
    refine ⟨fun e => missing ⟨f,e⟩,(mem_words _ _).mpr ?_⟩
    unfold raw
    rw [ChangeQuestion.Lower.size,(square L).1]
  have member : r ∈ words n := (mem_words _ _).mpr size
  have bound := (nodup_words _).length_le_of_subset subset
  rw [List.length_map,List.length_erase_of_mem member] at bound
  have pos := List.length_pos_of_mem member
  omega

end ChangeQuestion.Lower
#print axioms ChangeQuestion.Lower.saturation
#print axioms ChangeQuestion.Lower.grid_mem
#print axioms ChangeQuestion.Lower.grid_size
#print axioms ChangeQuestion.Lower.distinct
#print axioms ChangeQuestion.Lower.fill
#print axioms ChangeQuestion.Lower.legal
#print axioms ChangeQuestion.Lower.independent
#print axioms ChangeQuestion.Lower.size
#print axioms ChangeQuestion.Lower.agree_of_trial
#print axioms ChangeQuestion.Lower.collision
#print axioms ChangeQuestion.Lower.sharp
