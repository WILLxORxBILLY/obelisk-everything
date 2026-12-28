import Std

/-!
Finite core after choosing an affine basis in the binary four-cube.
The points are encoded by the integers 0 through 15. The point set is
represented by a list without repetitions, in the stated normal order.
No assertion about the choice of affine basis is made here.
-/

namespace Normal
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def frame : List Nat := [0,1,2,4,8]
def extras : List Nat := (List.range 16).filter fun a => !(frame.contains a)
def pairs : List (Nat × Nat) :=
  extras.flatMap fun a => (extras.filter fun b => a < b).map fun b => (a,b)
def six (a : Nat) := frame ++ [a]
def seven (a b : Nat) := frame ++ [a,b]

def total (s : List Nat) := s.foldl (· ^^^ ·) 0
def translate (c : Nat) (s : List Nat) := s.map fun x => x ^^^ c

def Covers (s : List Nat) : Prop :=
  ∀ t : Nat, 0 < t → t < 16 → ∃ x ∈ s, ∃ y ∈ s, x ^^^ y = t
def cover (s : List Nat) : Bool :=
  (List.range 15).all fun n => s.any fun x => s.contains (x ^^^ (n+1))

theorem cover_iff (s : List Nat) : cover s = true ↔ Covers s := by
  unfold cover
  rw [List.all_eq_true]
  constructor
  · intro h t ht hu
    obtain ⟨x,hx,hy⟩ := List.any_eq_true.mp (h (t-1) (List.mem_range.mpr (by omega)))
    rw [Nat.sub_add_cancel ht] at hy
    exact ⟨x,hx,x ^^^ t,List.contains_iff_mem.mp hy,
      by rw [← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]⟩
  · intro h n hn
    obtain ⟨x,hx,y,hy,eq⟩ := h (n+1) (by omega) (by have := List.mem_range.mp hn; omega)
    apply List.any_eq_true.mpr
    refine ⟨x,hx,List.contains_iff_mem.mpr ?_⟩
    rw [← eq,← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
    exact hy

theorem mem_extras (a : Nat) : a ∈ extras ↔ a < 16 ∧ a ∉ frame := by
  simp [extras]
theorem mem_pairs (a b : Nat) :
    (a,b) ∈ pairs ↔ (a < 16 ∧ a ∉ frame) ∧ (b < 16 ∧ b ∉ frame) ∧ a < b := by
  simp [pairs,List.mem_flatMap,mem_extras]

-- Extract a proposed first triple by seeking a partner for the first nonzero
-- point. The kernel verifies the two triples themselves, not just the search.
def rays (t : List Nat) : List Nat := t.erase 0
def first (t : List Nat) := (rays t).getD 0 0
def partner (t : List Nat) :=
  ((rays t).find? fun b => b != first t && (rays t).contains (first t ^^^ b)).getD 0
def rest (t : List Nat) :=
  (((rays t).erase (first t)).erase (partner t)).erase (first t ^^^ partner t)
def candidate (t : List Nat) : List Nat :=
  let a := first t
  let b := partner t
  let d := (rest t).getD 0 0
  let e := (rest t).getD 1 0
  [0,a,b,a ^^^ b,d,e,d ^^^ e]

def TwoTriples (t : List Nat) : Prop :=
  ∃ a b c d e f : Nat, t.Perm [0,a,b,c,d,e,f] ∧ [0,a,b,c,d,e,f].Nodup ∧
    (a ^^^ b ^^^ c) = 0 ∧ (d ^^^ e ^^^ f) = 0

def splitCheck (t : List Nat) : Bool :=
  decide (t.Perm (candidate t) ∧ (candidate t).Nodup)

theorem split_sound (t : List Nat) (h : splitCheck t = true) : TwoTriples t := by
  obtain ⟨perm,distinct⟩ := of_decide_eq_true h
  let a := first t
  let b := partner t
  let d := (rest t).getD 0 0
  let e := (rest t).getD 1 0
  exact ⟨a,b,a ^^^ b,d,e,d ^^^ e,perm,distinct,Nat.xor_self _,Nat.xor_self _⟩

def sevenCheck (s : List Nat) : Bool :=
  if cover s then
    decide (total s ∈ s ∧ splitCheck (translate (total s) s) = true ∧
      cover (s.erase (total s)) = true)
  else true

def sixCheck (s : List Nat) : Bool :=
  if cover s then decide (total s = 0) else true

theorem check_seven : pairs.all (fun p => sevenCheck (seven p.1 p.2)) = true := by
  decide +kernel
theorem check_six : extras.all (fun a => sixCheck (six a)) = true := by
  decide +kernel
theorem census : extras.length = 11 ∧ pairs.length = 55 ∧
    (extras.filter fun a => cover (six a)) = [15] ∧
    (pairs.filter fun p => cover (seven p.1 p.2)).length = 25 := by
  decide +kernel

theorem seven_structure (a b : Nat) (ha : a < 16 ∧ a ∉ frame)
    (hb : b < 16 ∧ b ∉ frame) (lt : a < b) (h : Covers (seven a b)) :
    let s := seven a b
    let c := total s
    c ∈ s ∧ TwoTriples (translate c s) ∧ Covers (s.erase c) := by
  have e := List.all_eq_true.mp check_seven (a,b) ((mem_pairs a b).mpr ⟨ha,hb,lt⟩)
  change sevenCheck (seven a b) = true at e
  unfold sevenCheck at e
  rw [(cover_iff _).mpr h] at e
  obtain ⟨inside,split,del⟩ := of_decide_eq_true e
  exact ⟨inside,split_sound _ split,(cover_iff _).mp del⟩

theorem six_structure (a : Nat) (ha : a < 16 ∧ a ∉ frame) (h : Covers (six a)) :
    total (six a) = 0 := by
  have e := List.all_eq_true.mp check_six a ((mem_extras a).mpr ha)
  change sixCheck (six a) = true at e
  unfold sixCheck at e
  rw [(cover_iff _).mpr h] at e
  exact of_decide_eq_true e

-- A stronger check distinguishes the centre by deletion, and records
-- the exact positive multiplicities on either side of deletion.
def ordered (s : List Nat) (t : Nat) : Nat :=
  (s.flatMap fun x => s.map fun y => x ^^^ y).count t

def exactCheck (s : List Nat) : Bool :=
  let c := total s
  if cover s then
    (s.all fun x => decide (cover (s.erase x) = true ↔ x = c)) &&
    (List.range 15).all fun n =>
      decide (ordered (s.erase c) (n+1) = 2 ∧
          ordered s (n+1) = if n+1 ∈ translate c s then 4 else 2)
  else true

theorem check_exact : pairs.all (fun p => exactCheck (seven p.1 p.2)) = true := by
  decide +kernel

theorem exact_deletion (a b : Nat) (ha : a < 16 ∧ a ∉ frame)
    (hb : b < 16 ∧ b ∉ frame) (lt : a < b) (h : Covers (seven a b)) :
    let s := seven a b
    let c := total s
    (∀ x ∈ s, Covers (s.erase x) ↔ x = c) ∧
    ∀ t, 0 < t → t < 16 → ordered (s.erase c) t = 2 ∧
      ordered s t = if t ∈ translate c s then 4 else 2 := by
  have e := List.all_eq_true.mp check_exact (a,b) ((mem_pairs a b).mpr ⟨ha,hb,lt⟩)
  change exactCheck (seven a b) = true at e
  unfold exactCheck at e
  rw [(cover_iff _).mpr h] at e
  simp only [Bool.and_eq_true,↓reduceIte] at e
  obtain ⟨del,counts⟩ := e
  constructor
  · intro x hx
    rw [← cover_iff]
    exact of_decide_eq_true (List.all_eq_true.mp del x hx)
  · intro t ht hu
    have p := List.all_eq_true.mp counts (t-1) (List.mem_range.mpr (by omega))
    rw [Nat.sub_add_cancel ht] at p
    exact of_decide_eq_true p

end Normal
#print axioms Normal.cover_iff
#print axioms Normal.mem_extras
#print axioms Normal.mem_pairs
#print axioms Normal.split_sound
#print axioms Normal.check_seven
#print axioms Normal.check_six
#print axioms Normal.census
#print axioms Normal.seven_structure
#print axioms Normal.six_structure
#print axioms Normal.check_exact
#print axioms Normal.exact_deletion
