import Mathlib.Data.Finset.Card
namespace Layer
variable {X Y : Type} [DecidableEq Y]
def prune (r : X → Y) : List X → List X
| [] => []
| x::xs =>
  let keep := prune r xs
  if r x ∈ keep.map r then keep else x::keep
theorem uniq (r : X → Y) (xs : List X) : ((prune r xs).map r).Nodup := by
  induction xs with
  | nil => simp [prune]
  | cons x xs ih =>
    simp only [prune]
    split
    · exact ih
    · simp_all
theorem size (r : X → Y) (xs : List X) :
    (prune r xs).length = ((prune r xs).map r).toFinset.card := by
  rw [List.toFinset_card_of_nodup (uniq r xs), List.length_map]
theorem subset (r : X → Y) (xs : List X) : ∀ x ∈ prune r xs, x ∈ xs := by
  induction xs with
  | nil => simp [prune]
  | cons a xs ih =>
    simp only [prune]
    split <;> simp only [List.mem_cons] <;> grind
theorem covers (r : X → Y) (xs : List X) :
    ∀ x ∈ xs, ∃ y ∈ prune r xs, r y = r x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [prune, List.mem_cons]
    split
    · rename_i h
      rw [List.mem_map] at h
      grind
    · simp only [List.mem_cons]
      grind
abbrev Prefix := List Bool
def step (xs : List Prefix) : List Prefix := xs.flatMap fun p => [false::p,true::p]
def run (r : Prefix → Y) : Nat → List Prefix
| 0 => [[]]
| k+1 => prune r (step (run r k))
theorem depth (r : Prefix → Y) (k : Nat) : ∀ p ∈ run r k, p.length = k := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    intro p hp
    obtain ⟨q,hq,h⟩ := List.mem_flatMap.mp (subset r _ p hp)
    simp at h
    rcases h with rfl|rfl <;> simp [ih _ hq]
theorem bounded (r : Prefix → Y) (k : Nat) (palette : Finset Y)
    (range_bound : ∀ x : Prefix, x.length = k+1 → r x ∈ palette) :
    (run r (k+1)).length ≤ palette.card := by
  rw [run, size]
  apply Finset.card_le_card
  intro y h
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp h)
  exact range_bound x (depth r (k+1) x hx)
theorem preserves (r : Prefix → Y) (win : Prefix → Prop) (n : Nat)
    (branch : ∀ x : Prefix, x.length < n →
      (win x ↔ win (false::x) ∨ win (true::x)))
    (safe : ∀ x y : Prefix, x.length = y.length → x.length ≤ n →
      r x = r y → (win x ↔ win y)) (k : Nat) (hk : k ≤ n) :
    (win [] ↔ ∃ p ∈ run r k, win p) := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    rw [ih (by omega)]
    constructor
    · rintro ⟨q,hq,hwin⟩
      have dq := depth r k q hq
      have aux : ∃ x ∈ step (run r k), win x := by
        rcases (branch q (by omega)).mp hwin with h|h
        · exact ⟨false::q,List.mem_flatMap.mpr ⟨q,hq,by simp⟩,h⟩
        · exact ⟨true::q,List.mem_flatMap.mpr ⟨q,hq,by simp⟩,h⟩
      obtain ⟨x,hx,hw⟩ := aux
      obtain ⟨y,hy,e⟩ := covers r _ x hx
      refine ⟨y,hy,?_⟩
      have dy := depth r (k+1) y hy
      have dx : x.length = k+1 := by
        obtain ⟨p,hp,h⟩ := List.mem_flatMap.mp hx
        simp at h
        rcases h with rfl|rfl <;> simp [depth r k _ hp]
      exact (safe y x (by omega) (by omega) e).mpr hw
    · rintro ⟨x,hx,hw⟩
      obtain ⟨q,hq,h⟩ := List.mem_flatMap.mp (subset r _ x hx)
      have dq := depth r k q hq
      refine ⟨q,hq,(branch q (by omega)).mpr ?_⟩
      simp at h
      rcases h with rfl|rfl <;> simp [hw]
#print axioms preserves
#print axioms bounded
end Layer
