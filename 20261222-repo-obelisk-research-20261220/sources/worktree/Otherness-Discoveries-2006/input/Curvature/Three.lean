import Std

/-!
A transfer task inside the binary comparison algebra.

The two planes are orthogonal with the nondegenerate alternating pairing on
each. A move is a transvection in *any* direction, including directions on
just one plane. The zero direction is identity. No restriction is imposed on
the action within the target plane. In particular a transfer with an unknown
invertible change of labels must also pass the necessary test below.

All finite checks use ordinary kernel reduction, never native evaluation.
-/
namespace Three

local instance prodAll {α β : Type} (P : α × β → Prop)
    [h : Decidable (∀ x y, P (x,y))] : Decidable (∀ z, P z) :=
  match h with
  | isTrue f => isTrue fun z => f z.1 z.2
  | isFalse f => isFalse fun g => f fun x y => g (x,y)

abbrev Plane := Bool × Bool
abbrev W := Plane × Plane

def zero : Plane := (false, false)
def nilDir : W := (zero, zero)
def plus (x y : Plane) : Plane := (x.1 ^^ y.1, x.2 ^^ y.2)
def add (z w : W) : W := (plus z.1 w.1, plus z.2 w.2)
def pair (x y : Plane) : Bool := (x.1 && y.2) ^^ (x.2 && y.1)
def B (z w : W) : Bool := pair z.1 w.1 ^^ pair z.2 w.2
def T (v z : W) : W := if B z v then add z v else z

def p : Plane := (true, false)
def q : Plane := (false, true)
def a : W := (p, p)
def b : W := (q, q)

def left (x : Plane) : W := (x, zero)
def right (x : Plane) : W := (zero, x)
def onto (F : W → W) : Prop :=
    ∀ y : Plane, ∃ x : Plane, F (left x) = right y
def into (F : W → W) : Prop := ∀ x : Plane, (F (left x)).1 = zero

theorem zeroMove : ∀ z, T nilDir z = z := by decide
theorem involution : ∀ v z, T v (T v z) = z := by decide

theorem obstruction : ∀ v w : W,
    ¬ ((T v (T w (left p))).1 = zero ∧ (T v (T w (left q))).1 = zero) := by
  decide

theorem swap : ∀ z, T a (T b (T (add a b) z)) = (z.2, z.1) := by
  decide


set_option maxHeartbeats 4000000
theorem preserves : ∀ v x y : W, B (T v x) (T v y) = B x y := by decide

/-! The minimum support criterion does not prespecify a move list.
A change from x to F x forces every probe distinguishing these rows to
move as well. Two different displacements force strictly more moves. -/
def words : List Plane := [zero,p,q,plus p q]
def allW : List W := words.flatMap fun x => words.map fun y => (x,y)
def support (F : W → W) := allW.filter fun x => decide (F x ≠ x)
def size (F : W → W) := (support F).length
def probes (d e : W) := allW.filter fun y => B d y || B e y
def respects (F : W → W) := ∀ x y : W, B (F x) (F y) = B x y

theorem full : ∀ z : W, z ∈ allW := by decide
theorem distinct : allW.Nodup := by decide
theorem count : ∀ d e, d ≠ nilDir → e ≠ nilDir →
    (probes d e).length = if d = e then 8 else 12 := by decide
theorem self_iff : ∀ x y, add x y = nilDir ↔ x = y := by decide
theorem cancel : ∀ x y, add x (add x y) = y := by decide
theorem symmetry : ∀ x y, B x y = B y x := by decide
theorem respects_add : ∀ x y z, B (add x y) z = (B x z ^^ B y z) := by decide
theorem size_T : ∀ v, v ≠ nilDir → size (T v) = 8 := by decide

theorem forced {F : W → W} (h : respects F) (x z : W) :
    (probes (add x (F x)) (add z (F z))).length ≤ size F := by
  have nd : (probes (add x (F x)) (add z (F z))).Nodup :=
    List.filter_sublist.nodup distinct
  apply nd.length_le_of_subset
  intro t ht
  obtain ⟨mem, test⟩ := List.mem_filter.mp ht
  apply List.mem_filter.mpr
  refine ⟨mem, decide_eq_true ?_⟩
  intro fix
  have silent (w : W) : B (add w (F w)) t = false := by
    have hw := h w t
    rw [fix] at hw
    rw [respects_add,hw]
    cases B w t <;> rfl
  rw [silent,silent] at test
  contradiction

theorem minimum {F : W → W} (h : respects F) (moved : ∃ x, F x ≠ x) :
    8 ≤ size F := by
  obtain ⟨x,hx⟩ := moved
  have d : add x (F x) ≠ nilDir := fun e => hx ((self_iff _ _).mp e).symm
  have ht := forced h x x
  rw [count _ _ d d,ite_eq_left rfl] at ht
  exact ht

theorem must_move {F : W → W} (h : respects F) (x z : W)
    (hit : B z (add x (F x)) = true) : F z ≠ z := by
  intro eq
  have hx := h x z
  rw [eq] at hx
  rw [symmetry, respects_add,hx] at hit
  rw [Bool.xor_self] at hit; contradiction

theorem small {F : W → W} (h : respects F) (moved : ∃ x, F x ≠ x) (bound : size F < 12) :
    ∃ v, v ≠ nilDir ∧ F = T v := by
  obtain ⟨x,hx⟩ := moved
  let d := add x (F x)
  have nd : d ≠ nilDir := fun e => hx ((self_iff _ _).mp e).symm
  have delta (z : W) (hz : F z ≠ z) : d = add z (F z) := by
    have nz : add z (F z) ≠ nilDir := fun e => hz ((self_iff _ _).mp e).symm
    have ht := forced h x z
    rw [count _ _ nd nz] at ht
    change (if d = add z (F z) then 8 else 12) ≤ size F at ht
    split at ht
    · assumption
    · exact False.elim ((Nat.not_le.mpr bound) ht)
  have hit_exists : ∀ u : W, u ≠ nilDir → ∃ y, B y u = true := by
    intro u nz
    have tests : ∀ w, w ≠ nilDir →
        B (left p) w = true ∨ B (left q) w = true ∨
        B (right p) w = true ∨ B (right q) w = true := by decide
    rcases tests u nz with h1 | h1 | h1 | h1
    · exact ⟨_,h1⟩
    · exact ⟨_,h1⟩
    · exact ⟨_,h1⟩
    · exact ⟨_,h1⟩
  obtain ⟨t,ht⟩ := hit_exists d nd
  have transform (z : W) (hz : F z ≠ z) : F z = add z d := by
    rw [delta z hz,cancel]
  have ft := transform t (must_move h x t ht)
  have detects : ∀ z t v, B t v = true → B (add z v) (add t v) = B z t →
      B z v = true := by decide
  refine ⟨d,nd,?_⟩
  funext z
  by_cases fix : F z = z
  · have silent : ¬ B z d = true := fun e => (must_move h x z e) fix
    unfold T; rw [ite_eq_right silent,fix]
  · have fz := transform z fix
    have hzt := h z t
    rw [fz,ft] at hzt
    have hit := detects z t d ht hzt
    simp only [T, hit, ↓reduceIte,fz]

theorem classify {F : W → W} (h : respects F) (eight : size F = 8) :
    ∃ v, v ≠ nilDir ∧ F = T v := by
  apply small h
  · by_cases e : ∃ x, F x ≠ x
    · exact e
    · have nn (x : W) : F x = x := by
        by_cases fixed : F x = x
        · exact fixed
        · exact False.elim (e ⟨x,fixed⟩)
      have fid : F = id := funext nn
      rw [fid] at eight
      exact False.elim ((by decide : size id ≠ 8) eight)
  · rw [eight]; decide

/-! A word of length zero or one can be padded with identity. Even a
surjection onto the right plane with arbitrary relabeling is impossible for
two moves. Its inverse would send the two right-hand basis vectors to the
left plane. The reverse obstruction follows by the same kernel check. -/

theorem reverse_obstruction : ∀ v w : W,
    ¬ ((T v (T w (right p))).2 = zero ∧ (T v (T w (right q))).2 = zero) := by
  decide

theorem two_fail (v w : W) : ¬ onto (fun z => T v (T w z)) := by
  intro hits
  have hv (y : Plane) : (T w (T v (right y))).2 = zero := by
    obtain ⟨x,hx⟩ := hits y
    change T v (T w (left x)) = right y at hx
    rw [← hx,involution,involution]; rfl
  exact reverse_obstruction w v ⟨hv p,hv q⟩

def run : List W → W → W
  | [], z => z
  | v :: vs, z => T v (run vs z)

theorem pad (s : List W) (hs : s.length ≤ 2) :
    ∃ v w, run s = fun z => T v (T w z) := by
  match s with
  | [] => exact ⟨nilDir,nilDir,by funext z; rw [zeroMove,zeroMove]; rfl⟩
  | [v] => exact ⟨v,nilDir,by funext z; rw [zeroMove]; rfl⟩
  | [v,w] => exact ⟨v,w,rfl⟩
  | _ :: _ :: _ :: _ => simp at hs

theorem lower (s : List W) (hits : onto (run s)) : 3 ≤ s.length := by
  by_cases h : s.length ≤ 2
  · obtain ⟨v,w,he⟩ := pad s h
    rw [he] at hits
    exact False.elim (two_fail v w hits)
  · omega

theorem lower_into (s : List W) (hits : into (run s)) : 3 ≤ s.length := by
  by_cases h : s.length ≤ 2
  · obtain ⟨v,w,he⟩ := pad s h
    rw [he] at hits
    exact False.elim (obstruction v w ⟨hits p,hits q⟩)
  · omega

def witness : List W := [a,b,add a b]

theorem achieves :
    witness.length = 3 ∧ (∀ v ∈ witness, size (T v) = 8) ∧
    onto (run witness) ∧ (∀ z, run witness z = (z.2,z.1)) := by
  refine ⟨rfl,?_,?_,swap⟩
  · intro v hv
    apply size_T
    intro eq
    rw [eq] at hv
    exact (by decide : nilDir ∉ witness) hv
  · intro y
    exact ⟨y, swap (left y)⟩

theorem sharp :
    (∀ s : List W, onto (run s) → 3 ≤ s.length) ∧
    ∃ s : List W, s.length = 3 ∧ onto (run s) :=
  ⟨lower, witness, achieves.1, achieves.2.2.1⟩

/-! Corollaries without a presupposed transvection gate list. -/

def elementary (F : W → W) := respects F ∧ size F = 8

def chain : List (W → W) → W → W
  | [], z => z
  | F :: rest, z => F (chain rest z)

theorem convert (r : List (W → W)) (ok : ∀ F ∈ r, elementary F) :
    ∃ s : List W, s.length = r.length ∧ chain r = run s := by
  induction r with
  | nil => exact ⟨[],rfl,rfl⟩
  | cons F rest ih =>
    obtain ⟨respect,eight⟩ := ok F (.head _)
    obtain ⟨v,_,hv⟩ := classify respect eight
    obtain ⟨s,len,hs⟩ := ih (fun g m => ok g (.tail _ m))
    refine ⟨v :: s,congrArg Nat.succ len,?_⟩
    funext z
    change F (chain rest z) = T v (run s z)
    rw [hv,hs]

theorem elementary_lower (r : List (W → W)) (ok : ∀ F ∈ r, elementary F)
    (transport : onto (chain r)) : 3 ≤ r.length := by
  obtain ⟨s,len,eq⟩ := convert r ok
  rw [eq] at transport
  rw [← len]
  exact lower s transport

theorem elementary_sharp :
    (∀ r : List (W → W), (∀ F ∈ r, elementary F) → onto (chain r) → 3 ≤ r.length) ∧
    ∃ r : List (W → W), (∀ F ∈ r, elementary F) ∧ r.length = 3 ∧
      onto (chain r) ∧ (∀ z, chain r z = (z.2,z.1)) := by
  refine ⟨elementary_lower, witness.map T,?_,rfl,achieves.2.2.1,swap⟩
  intro F m
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp m
  exact ⟨preserves v,achieves.2.1 v hv⟩

theorem final_support {F : W → W} (h : respects F) (moves : onto F) : 12 ≤ size F := by
  by_cases bound : size F < 12
  · have moved : ∃ z, F z ≠ z := by
      obtain ⟨x,hx⟩ := moves p
      refine ⟨left x,?_⟩
      rw [hx]
      intro bad
      exact (by decide : p ≠ zero) (congrArg Prod.snd bad)
    obtain ⟨v,_,hv⟩ := small h moved bound
    rw [hv] at moves
    exact False.elim ((by decide : ¬ 3 ≤ 1) (lower [v] moves))
  · exact Nat.le_of_not_gt bound

theorem final_achieved : size (run witness) = 12 := by decide

#print axioms zeroMove
#print axioms involution
#print axioms preserves
#print axioms size_T
#print axioms minimum
#print axioms classify
#print axioms obstruction
#print axioms reverse_obstruction
#print axioms swap
#print axioms lower_into
#print axioms lower
#print axioms achieves
#print axioms sharp
#print axioms elementary_sharp
#print axioms final_support
#print axioms final_achieved
end Three
