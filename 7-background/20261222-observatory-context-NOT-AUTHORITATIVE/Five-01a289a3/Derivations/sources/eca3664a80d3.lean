import Probe

namespace Origins
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 4096

def steps : List (V × V) := [
  (1,2),
  (1,4),
  (1,8),
  (1,16),
  (2,16),
  (2,32),
  (4,32),
  (8,32),
  (2,64),
  (4,64),
  (2,128),
  (2,5),
  (2,9),
  (4,9),
  (4,17),
  (8,17),
  (1,34),
  (1,36),
  (2,36),
  (1,40),
  (2,40),
  (4,40),
  (16,34),
  (17,36),
  (18,36),
  (17,40),
  (18,40),
  (1,66),
  (1,68),
  (2,68),
  (9,66),
  (9,68),
  (16,66),
  (17,68),
  (18,68),
  (32,66),
  (32,68),
  (40,66),
  (40,68),
  (1,130),
  (5,130),
  (9,130),
  (16,130),
  (32,130),
  (36,130),
  (40,130),
  (64,130),
  (68,130),
  (3,13),
  (2,13),
  (5,25),
  (4,25),
  (7,25),
  (2,44),
  (3,44),
  (1,54),
  (1,58),
  (4,58),
  (1,86),
  (13,85),
  (9,85),
  (8,85),
  (9,86),
  (3,98),
  (1,98),
  (1,100),
  (3,100),
  (18,98),
  (21,100),
  (16,98),
  (17,100),
  (18,106),
  (16,106),
  (17,106),
  (21,106),
  (7,139),
  (5,139),
  (4,139),
  (50,166),
  (50,170),
  (21,139),
  (3,162),
  (1,162),
  (7,170),
  (4,170),
  (5,170),
  (18,162),
  (35,146),
  (16,162),
  (18,166),
  (16,166),
  (17,166),
  (18,170),
  (16,170),
  (17,170),
  (54,139),
  (44,146),
  (3,194),
  (1,194),
  (67,139),
  (11,194),
  (9,194),
  (75,135),
  (18,194),
  (67,146),
  (16,194),
  (18,198),
  (16,198),
  (17,198),
  (75,146),
  (25,198),
  (34,194),
  (32,194),
  (37,198),
  (37,194),
  (42,194),
  (67,170),
  (40,194),
  (75,166),
  (50,198),
  (57,194),
  (58,198),
  (57,198),
  (1,189),
  (9,251),
  (2,251),
  (1,251),
  (1,252)]

def verify (l : List V) : List (V × V) → Bool
  | [] => (List.finRange 256).all fun i =>
      !(q (BitVec.ofFin i)) || l.contains (BitVec.ofFin i)
  | (a,b)::tail =>
      l.contains a && l.contains b && pos a b && verify ((a ^^^ b)::l) tail

theorem certified : verify (seed 0) steps = true := by decide +kernel

theorem sound (l : List V) (s : List (V × V)) (h : verify l s = true)
    (r : V → Prop) (c : Closed third r) (m : ∀ x ∈ l, r x) :
    ∀ x, C x → r x := by
  induction s generalizing l with
  | nil =>
    intro x hx
    rw [verify,List.all_eq_true] at h
    have e := h x.toFin (List.mem_finRange _)
    change (!q x || l.contains x) = true at e
    unfold C at hx
    rw [hx] at e
    exact m x (List.contains_iff_mem.mp (by simpa using e))
  | cons y tail ih =>
    obtain ⟨a,b⟩ := y
    simp only [verify,Bool.and_eq_true,List.contains_iff_mem] at h
    obtain ⟨⟨⟨u,v⟩,e⟩,z⟩ := h
    apply ih _ z
    intro x k
    rcases List.mem_cons.mp k with rfl|j
    · exact c a b _ (m _ u) (m _ v) ⟨e,rfl⟩
    · exact m x j

theorem full (w : Fin 3) : cl (seed w) = C := by
  rw [same]
  funext x
  apply propext
  constructor
  · intro h
    apply h _ closed_q
    have base : (seed 0).all q = true := by decide +kernel
    exact List.all_eq_true.mp base
  · exact fun hx r c m => sound _ _ certified _ c m _ hx

theorem count : ((List.finRange 256).filter fun i => q (BitVec.ofFin i)).length = 136 :=
  by decide +kernel

theorem minimum_136 : (∀ w, (seed w).length = 8 ∧ cl (seed w) = C) ∧
    (∀ l, cl l = C → 8 ≤ l.length) := by
  have h : ∀ w, (seed w).length = 8 := by decide +kernel
  exact ⟨fun w => ⟨h w,full w⟩, fun l e => minimum l (e.trans (full 0).symm)⟩

def ordered (w : Fin 3) : List V :=
  if w = 2 then [32,2,4,8,3,64,128,16] else seed w

def rowOn (l : List V) (x : V) : Nat :=
  l.foldr (fun y k => (if pos x y then 1 else 0) + 2*k) 0

def matrix (w : Fin 3) := (ordered w).map (rowOn (ordered w))
theorem placements : (∀ w, ∀ x : Fin 256,
      (ordered w).contains (BitVec.ofFin x) = (seed w).contains (BitVec.ofFin x)) ∧
    matrix 0 = [30,241,97,33,3,14,6,2] ∧
    matrix 1 = [30,237,99,35,1,14,6,2] ∧
    matrix 2 = [30,241,49,17,111,22,18,2] := by decide +kernel

def pairs : List V → Nat
  | [] => 0
  | a::l => (l.filter (pos a)).length + pairs l

theorem pairCounts : ∀ w, pairs (seed w) = 11 + w.val := by decide +kernel

def record (w : Fin 3) := cl (seed w)
def shape (w : Fin 3) := pairs (seed w)
theorem loss : ¬ Recover record shape ∧ ¬ Recover record seed := by
  simp only [fibre]
  have e : record 0 = record 2 := (full 0).trans (full 2).symm
  exact ⟨fun h => (by decide +kernel : shape 0 ≠ shape 2) (h _ _ e),
    fun h => (by decide +kernel : seed 0 ≠ seed 2) (h _ _ e)⟩

theorem cost {Y : Type} (f : Fin 3 → Y) :
    Recover (fun w => (record w,f w)) shape ↔ Function.Injective f := by
  rw [constant_record record shape (fun i j => (full i).trans (full j).symm)]
  constructor
  · intro h i j e
    have k : pairs (seed i) = pairs (seed j) := h i j e
    rw [pairCounts,pairCounts] at k
    exact Fin.ext (Nat.add_left_cancel k)
  · intro h i j e
    exact congrArg _ (h e)

theorem label_minimum :
    (∀ f : Fin 3 → Bool, ¬ Recover (fun w => (record w,f w)) shape) ∧
    Recover (fun w => (record w,w)) shape ∧
    Recover (fun w => (record w,(seed w).contains 1,(seed w).contains 2)) seed := by
  refine ⟨?_, (cost id).mpr (fun _ _ h => h),?_⟩
  · intro f h
    have inj := (cost f).mp h
    have clash : ∀ a b c : Bool, a = b ∨ a = c ∨ b = c := by decide +kernel
    rcases clash (f 0) (f 1) (f 2) with e|e|e <;> have q' := inj e <;> contradiction
  · rw [fibre]
    have h : ∀ i j, ((seed i).contains 1,(seed i).contains 2) =
      ((seed j).contains 1,(seed j).contains 2) → i = j := by decide +kernel
    intro i j e
    exact congrArg seed (h i j (congrArg Prod.snd e))

theorem no_continuation {Y : Type} (f : (V → Prop) → Y) :
    ¬ Recover (fun w => f (record w)) shape :=
  fun h => loss.1 (postprocess record f shape h)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms certified
#print axioms sound
#print axioms full
#print axioms count
#print axioms minimum_136
#print axioms placements
#print axioms pairCounts
#print axioms loss
#print axioms cost
#print axioms label_minimum
#print axioms no_continuation
end Origins
