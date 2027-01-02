import Factor
import Realize

/-! A calibration word with n² questions. Compare two possible models
by taking their bitwise difference. A zero change record forces all
entries of the difference table to vanish and the potential to be
constant on the supplied names. -/
namespace ChangeQuestion.Blocks
open Return Triangle Factor
set_option autoImplicit false

variable {Q S T : Type}
def push (E : Q → Q → Bool) (b : Q → Bool) (i j : Q) := xor (b j) (E j i)
def Quiet (E : Q → Q → Bool) (b : Q → Bool) : List Q → Prop
  | [] => True
  | [_] => True
  | i::j::w => xor (E i j) (xor (b i) (b j)) = false ∧ Quiet E (push E b i) (j::w)

def tail (z : Q) : List Q → List Q
  | [] => []
  | [a] => [a,z]
  | [a,b] => [a,z,b,a]
  | a::b::c::w => a::z::b::c::a::z::tail z w

theorem tail_size (z : Q) (w : List Q) : (tail z w).length = 2*w.length := by
  induction w using tail.induct with
  | case1 | case2 | case3 => rfl
  | case4 a b c w ih => simp [tail,ih]; omega

theorem tail_members (z : Q) (w : List Q) (q : Q) (h : q ∈ tail z w) : q = z ∨ q ∈ w := by
  induction w using tail.induct with
  | case1 | case2 | case3 => simp [tail] at * <;> grind
  | case4 a b c w ih => simp [tail] at * <;> grind

variable {E : Q → Q → Bool} {b : Q → Bool} {z : Q}

private theorem decodeA {a : Q} {w : List Q}
    (zero : E z z = false) (off : b a = xor (b z) (E a z))
    (h : Quiet E b (z::a::z::w)) : E a z = false ∧ E z a = false := by
  rw [Quiet,Quiet] at h
  have x := h.1
  have y := h.2.1
  simp only [push,off,zero] at x y
  revert x y
  cases b z <;> cases E a z <;> cases E z a <;> decide

private theorem decodeB {a d : Q} {w : List Q}
    (zero : E z z = false) (off : b d = xor (b z) (E d z)) (a0 : E z a = false)
    (da : E d a = false) (h : Quiet E b (z::a::z::d::w)) : E z d = false := by
  rw [Quiet,Quiet,Quiet] at h
  have y := h.2.2.1
  simp only [push,zero,off,a0,da] at y
  revert y
  cases b z <;> cases E d z <;> cases E z d <;> decide

private theorem decodeBC {a d c : Q} {w : List Q}
    (od : b d = xor (b z) (E d z)) (oc : b c = xor (b z) (E c z))
    (da : E d a = false) (ca : E c a = false) (dc : E d c = false)
    (h : Quiet E b (z::a::z::d::c::w)) : E d z = E c z := by
  rw [Quiet,Quiet,Quiet,Quiet] at h
  have y := h.2.2.2.1
  simp only [push,od,oc,da,ca,dc] at y
  revert y
  cases b z <;> cases E d z <;> cases E c z <;> decide

private theorem decodeC {a d c : Q} {w : List Q}
    (aa : E a a = false) (ca : E c a = false) (ad : E a d = false)
    (cd : E c d = false) (oa : b a = xor (b z) (E a z))
    (oc : b c = xor (b z) (E c z)) (az : E a z = false)
    (h : Quiet E b (z::a::z::d::c::a::w)) : E c z = false := by
  rw [Quiet,Quiet,Quiet,Quiet,Quiet] at h
  have y := h.2.2.2.2.1
  simp only [push,oa,oc,aa,ca,ad,cd,az] at y
  revert y
  cases b z <;> cases E c z <;> decide

private theorem decodeZ {a d c : Q} {w : List Q}
    (zero : E z z = false) (aa : E a a = false) (ac : E a c = false)
    (ad : E a d = false) (oa : b a = xor (b z) (E a z))
    (az : E a z = false) (za : E z a = false) (zd : E z d = false)
    (h : Quiet E b (z::a::z::d::c::a::z::w)) : E z c = false := by
  rw [Quiet,Quiet,Quiet,Quiet,Quiet,Quiet] at h
  have y := h.2.2.2.2.2.1
  simp only [push,zero,oa,aa,ad,ac,az,za,zd] at y
  revert y
  cases b z <;> cases E z c <;> decide

def subzero (E : Q → Q → Bool) (w : List Q) :=
  ∀ i ∈ w, ∀ j ∈ w, E i j = false

theorem unpack (w : List Q) (zero : E z z = false)
    (old : subzero E w) (off : ∀ i ∈ w, b i = xor (b z) (E i z))
    (h : Quiet E b (z::tail z w)) :
    ∀ i ∈ w, E i z = false ∧ E z i = false := by
  induction w using tail.induct generalizing b with
  | case1 => simp
  | case2 a =>
    rw [tail] at h
    simpa using decodeA zero (off a (by simp)) h
  | case3 a d =>
    rw [tail] at h
    have oa := off a (by simp)
    have od := off d (by simp)
    have pair := decodeA zero oa h
    have da := old d (by simp) a (by simp)
    have zd := decodeB zero od pair.2 da h
    have eq := decodeBC od oa da (old a (by simp) a (by simp)) da h
    simp [pair.1,pair.2,zd,eq]
  | case4 a d c w ih =>
    rw [tail] at h
    have oa := off a (by simp)
    have od := off d (by simp)
    have oc := off c (by simp)
    have pair := decodeA zero oa h
    have da := old d (by simp) a (by simp)
    have aa := old a (by simp) a (by simp)
    have ac := old a (by simp) c (by simp)
    have ad := old a (by simp) d (by simp)
    have ca := old c (by simp) a (by simp)
    have dc := old d (by simp) c (by simp)
    have cd := old c (by simp) d (by simp)
    have zd := decodeB zero od pair.2 da h
    have eq := decodeBC od oc da ca dc h
    have cz := decodeC aa ca ad cd oa oc pair.1 h
    have zc := decodeZ zero aa ac ad oa pair.1 pair.2 zd h
    rw [Quiet,Quiet,Quiet,Quiet,Quiet,Quiet] at h
    have rest := h.2.2.2.2.2.2
    have tailok : ∀ i ∈ w, E i z = false ∧ E z i = false := by
      refine ih (fun i hi j hj => old i (by simp [hi]) j (by simp [hj])) ?_ rest
      intro i hi
      have ia := old i (by simp [hi]) a (by simp)
      have id := old i (by simp [hi]) d (by simp)
      have ic := old i (by simp [hi]) c (by simp)
      simp [push,ia,id,ic,zero,pair.2,zd,zc,off i (by simp [hi])]
    intro i hi
    simp only [List.mem_cons] at hi
    rcases hi with rfl|rfl|rfl|hi
    · exact pair
    · exact ⟨eq.trans cz,zd⟩
    · exact ⟨cz,zc⟩
    · exact tailok i hi


private theorem front {v : Q} {w : List Q} (vv : E v v = false) (zz : E z z = false)
    (h : Quiet E b (v::z::v::z::w)) :
    E v z = false ∧ E z v = false ∧ b z = b v := by
  rw [Quiet,Quiet,Quiet] at h
  have r := h.1
  have t := h.2.1
  have u := h.2.2.1
  simp only [push,vv,zz] at t u
  revert r t u
  cases b v <;> cases b z <;> cases E v z <;> cases E z v <;> decide

theorem stage (v : Q) (w : List Q) (zz : E z z = false)
    (old : subzero E (v::w)) (flat : ∀ i ∈ w, b i = b v)
    (h : Quiet E b (v::z::v::z::tail z w)) :
    b z = b v ∧ ∀ i ∈ v::w, E i z = false ∧ E z i = false := by
  have vv := old v (by simp) v (by simp)
  obtain ⟨vz,zv,e⟩ := front vv zz h
  refine ⟨e,?_⟩
  intro i hi
  rcases List.mem_cons.mp hi with rfl|hi
  · exact ⟨vz,zv⟩
  rw [Quiet,Quiet,Quiet] at h
  refine unpack w zz (fun i hi j hj => old i (by simp [hi]) j (by simp [hj])) ?_ h.2.2.2 i hi
  intro j hj
  simp [push,flat j hj,old j (by simp [hj]) v (by simp),zv,zz,e]

def run (E : Q → Q → Bool) (b : Q → Bool) : List Q → Q → Bool
  | [] => b
  | i::w => run E (push E b i) w

theorem separate (u : List Q) (v : Q) (w : List Q) :
    Quiet E b (u ++ v::w) ↔ Quiet E b (u ++ [v]) ∧ Quiet E (run E b u) (v::w) := by
  induction u generalizing b with
  | nil => simp [Quiet,run]
  | cons i u ih =>
    cases u with
    | nil => simp [Quiet,run]
    | cons j u =>
      simp only [List.cons_append,Quiet,run] at *
      rw [ih]
      exact and_assoc.symm

theorem unaffected {i : Q} (u : List Q) (hz : ∀ j ∈ u, E i j = false) :
    run E b u i = b i := by
  induction u generalizing b with
  | nil => rfl
  | cons q u ih =>
    rw [run,ih (b := push E b q) (fun j hj => hz j (by simp [hj]))]
    simp [push,hz q (by simp)]

def Calibrates (L w : List Q) : Prop :=
  w.length = L.length * L.length ∧
  (∀ i ∈ w, i ∈ L) ∧
  ∀ (E : Q → Q → Bool) (b : Q → Bool), (∀ i, E i i = false) → Quiet E b w →
    subzero E L ∧ ∀ i ∈ L, ∀ j ∈ L, b i = b j

variable [DecidableEq Q]

theorem extend {L u : List Q} {v : Q} (z : Q) (prior : Calibrates L (u ++ [v])) :
    Calibrates (z::L) (u ++ v::z::v::z::tail z (L.erase v)) := by
  obtain ⟨len,mem,recov⟩ := prior
  have last : v ∈ L := mem v (by simp)
  have pos : L.length > 0 := List.length_pos_of_mem last
  have sub (i : Q) (hi : i ∈ v::L.erase v) : i ∈ L := by
    rcases List.mem_cons.mp hi with rfl|hi
    · exact last
    exact List.mem_of_mem_erase hi
  have all (i : Q) (hi : i ∈ L) : i ∈ v::L.erase v := by
    by_cases e : i = v
    · exact List.mem_cons.mpr (.inl e)
    exact List.mem_cons.mpr (.inr ((List.mem_erase_of_ne e).mpr hi))
  refine ⟨?_,?_,?_⟩
  · rw [List.length_append] at len
    simp only [List.length_append,List.length_cons,tail_size,List.length_erase_of_mem last,
      Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul,List.length_nil] at *
    omega
  · intro i hi
    simp only [List.mem_append,List.mem_cons] at hi
    rcases hi with hi|rfl|rfl|rfl|rfl|hi
    · exact List.mem_cons.mpr (.inr (mem i (by simp [hi])))
    · simp [last]
    · simp
    · simp [last]
    · simp
    rcases tail_members _ _ _ hi with rfl|hi
    · simp
    exact List.mem_cons.mpr (.inr (List.mem_of_mem_erase hi))
  intro E b d h
  obtain ⟨quiet,part⟩ := (separate u v _).mp h
  obtain ⟨old,flat⟩ := recov E b d quiet
  have clean (i : Q) (hi : i ∈ L) : run E b u i = b i :=
    unaffected u fun j hj => old i hi j (mem _ (by simp [hj]))
  have const (i : Q) (hi : i ∈ L.erase v) : run E b u i = run E b u v := by
    have im := List.mem_of_mem_erase hi
    rw [clean _ im,clean _ last,flat _ im _ last]
  obtain ⟨e,inc⟩ := stage v (L.erase v) (d z)
    (fun i hi j hj => old i (sub _ hi) j (sub _ hj)) const part
  have pair (i : Q) (hi : i ∈ L) := inc i (all _ hi)
  have bz : b z = b v := by
    rw [← clean v last,← e]
    exact (unaffected (E := E) (b := b) (i := z) u
      (fun j hj => (pair j (mem _ (by simp [hj]))).2)).symm
  have constant (i : Q) (hi : i ∈ z::L) : b i = b v := by
    rcases List.mem_cons.mp hi with rfl|hi
    · exact bz
    exact flat i hi v last
  refine ⟨?_,fun i hi j hj => (constant i hi).trans (constant j hj).symm⟩
  intro i hi j hj
  rcases List.mem_cons.mp hi with rfl|hin <;> rcases List.mem_cons.mp hj with rfl|hjn
  · exact d _
  · exact (pair j hjn).2
  · exact (pair i hin).1
  · exact old i hin j hjn

def program : List Q → List Q
  | [] => []
  | z::L =>
    let w := program L
    match w.getLast? with
    | none => [z]
    | some v => w ++ z::v::z::tail z (L.erase v)

theorem square (L : List Q) : Calibrates L (program L) := by
  induction L with
  | nil =>
    refine ⟨rfl,?_,?_⟩
    · simp [program]
    · simp [subzero]
  | cons z L ih =>
    by_cases empty : L = []
    · subst L
      refine ⟨rfl,?_,?_⟩
      · simp [program]
      · intro E b d _
        simp [subzero,d]
    have ok : program L ≠ [] := by
      intro bad
      have h := ih.1
      rw [bad,List.length_nil] at h
      exact empty (List.length_eq_zero_iff.mp ((Nat.mul_eq_zero.mp h.symm).elim id id))
    have stage := extend (Q := Q) (L := L) (u := (program L).dropLast)
       (v := (program L).getLast ok) z (by rw [List.dropLast_concat_getLast ok];exact ih)
    rw [program,List.getLast?_eq_some_getLast ok]
    change Calibrates _ (program L ++ _)
    rw [← List.singleton_append (x := (program L).getLast ok),← List.append_assoc,
      List.dropLast_concat_getLast ok] at stage
    exact stage

omit [DecidableEq Q] in
private theorem cancel_bits (e f x y : Bool) (h : xor e x = xor f y) :
    xor (xor e f) (xor x y) = false := by
  revert h
  cases e <;> cases f <;> cases x <;> cases y <;> decide

omit [DecidableEq Q] in
private theorem transfer_bits (r s a b c d : Bool) :
    xor (xor r (xor a b)) (xor s (xor c d)) = xor (xor r s) (xor (xor a c) (xor b d)) := by
  cases r <;> cases s <;> cases a <;> cases b <;> cases c <;> cases d <;> rfl

omit [DecidableEq Q] in
private theorem regroup (r s a b : Bool) :
    xor (xor r s) (xor a b) = xor (xor r a) (xor s b) := by
  cases r <;> cases s <;> cases a <;> cases b <;> rfl

variable {M : Machine Q S} {N : Machine Q T} {s : S} {t : T}

omit [DecidableEq Q] in
theorem strip (st : Stable M s) (co : Coherent M s) (nt : Stable N t) (no : Coherent N t)
    (w u : List Q)
    (pot : ∀ i j, xor (last M (go M s u) i j) (last N (go N t u) i j) = xor (b i) (b j))
    (same : Agrees M N (go M s u) (go N t u) w) :
    Quiet (fun i j => xor (outer M s i j) (outer N t i j)) b w := by
  induction w generalizing u b with
  | nil => trivial
  | cons i w ih =>
    cases w with
    | nil => trivial
    | cons j w =>
      rw [Quiet]
      constructor
      · have a : diff M (go M s u) i j = diff N (go N t u) i j :=
          same [] i j w rfl
        rw [first,first N,st,nt] at a
        rw [← pot i j]
        exact cancel_bits _ _ _ _ a
      · apply ih (u := u ++ [i])
        · intro r q
          rw [advance st co,advance nt no,transfer_bits,pot,regroup]
          rfl
        · rw [Return.append,Return.append]
          exact (cut [i] (j::w) same).2


theorem recover (st : Stable M s) (co : Coherent M s) (nt : Stable N t) (no : Coherent N t)
    (L : List Q) (same : Agrees M N s t (program L)) :
    ∀ i ∈ L, ∀ j ∈ L, outer M s i j = outer N t i j ∧ last M s i j = last N t i j := by
  obtain ⟨f,ef⟩ := (binary_iff _).mp (co [])
  obtain ⟨g,eg⟩ := (binary_iff _).mp (no [])
  let D := fun i j => xor (outer M s i j) (outer N t i j)
  let b := fun i => xor (f i) (g i)
  have diag (i : Q) : D i i = false := by
    unfold D
    rw [Realize.diagonal st co,Realize.diagonal nt no]
    rfl
  have pot (i j : Q) : xor (last M (go M s []) i j) (last N (go N t []) i j) =
      xor (b i) (b j) := by
    rw [ef,eg]
    exact regroup _ _ _ _
  have quiet : Quiet D b (program L) := strip st co nt no (program L) [] pot same
  obtain ⟨d,x⟩ := (square L).2.2 D b diag quiet
  intro i hi j hj
  have zero : xor (outer M s i j) (outer N t i j) = false := d i hi j hj
  have c : xor (last M s i j) (last N t i j) = false := by
    rw [show xor (last M s i j) (last N t i j) = _ from pot i j,x _ hi _ hj,Bool.xor_self]
  have eq (x y : Bool) (e : xor x y = false) : x = y := by
    revert e
    cases x <;> cases y <;> decide
  exact ⟨eq _ _ zero,eq _ _ c⟩

theorem complete (st : Stable M s) (co : Coherent M s) (nt : Stable N t) (no : Coherent N t)
    (L : List Q) (full : ∀ i, i ∈ L) :
    Agrees M N s t (program L) ↔ ∀ w, Agrees M N s t w := by
  refine ⟨fun same => ?_,fun h => h _⟩
  have e (i j : Q) := recover st co nt no L same i (full i) j (full j)
  have Eeq : outer M s = outer N t := funext fun i => funext fun j => (e i j).1
  intro w u i j v _
  rw [Factor.observed st co,Factor.observed nt no,first M,first N,Eeq,(e i j).2]

end ChangeQuestion.Blocks
#print axioms ChangeQuestion.Blocks.tail_size
#print axioms ChangeQuestion.Blocks.tail_members
#print axioms ChangeQuestion.Blocks.unpack
#print axioms ChangeQuestion.Blocks.stage
#print axioms ChangeQuestion.Blocks.separate
#print axioms ChangeQuestion.Blocks.unaffected
#print axioms ChangeQuestion.Blocks.extend
#print axioms ChangeQuestion.Blocks.square
#print axioms ChangeQuestion.Blocks.strip
#print axioms ChangeQuestion.Blocks.recover
#print axioms ChangeQuestion.Blocks.complete
