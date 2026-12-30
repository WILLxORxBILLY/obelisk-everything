import Cube
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.FieldTheory.Finiteness

/- New proof of the conditional seven-row obstruction (G00342).
   Append one zero row, then apply the Fork projected-cube argument. -/
namespace Seven
open Finset Passage
set_option autoImplicit false

variable {R J : Type} [Fintype R] [Fintype J] [DecidableEq J]
variable (C : Matrix R J K)

def augmented : Option R → J → K
  | none => 0
  | some i => C.row i

/- More generally, any binary table with an odd zero-cell count has
    a squarefree monomial of odd weight on its rows. -/
omit [Fintype J] in
theorem oddProduct {A : Type} [Fintype A] (f : A → J → K) (s : Finset J)
    (onlyZero : cell (fun _ => 1) f s (fun _ => 0) = 1) :
    ∃ t ∈ s.powerset, moment (fun _ => 1) f t = 1 := by
  by_contra! h
  rw [expand] at onlyZero
  apply zero_ne_one (α := K)
  refine Eq.trans (Eq.symm ?_) onlyZero
  apply sum_eq_zero
  intro t ht
  rw [(bit _).resolve_right (h t ht), zero_mul]

omit [DecidableEq J] in
theorem zeroCell (nz : ∀ i, C.row i ≠ 0) :
    cell (fun _ => 1) (augmented C) univ (fun _ => 0) = 1 := by
  unfold cell
  rw [Fintype.sum_option]
  have z (r : R) : (∏ i, (augmented C (some r) i + (1 + 0))) = 0 := by
    obtain ⟨j,hj⟩ := Function.ne_iff.mp (nz r)
    exact prod_eq_zero (mem_univ j) (by
      change C.row r j + (1+0) = 0
      change C.row r j ≠ 0 at hj
      rw [testEq, ite_eq_right hj])
  simp only [z]
  simp [show augmented C none = 0 from rfl]

omit [Fintype J] in
theorem lowZero (gram : C.transpose * C = 0) (odd : Odd (Fintype.card R))
    (s : Finset J) (small : s.card ≤ 2) :
    moment (fun _ => 1) (augmented C) s = 0 := by
  have g (j k : J) : (∑ r, C r j * C r k) = 0 := by
    simpa [Matrix.mul_apply] using congrArg (fun M : Matrix J J K => M j k) gram
  unfold moment
  rw [Fintype.sum_option]
  rcases (show s.card = 0 ∨ s.card = 1 ∨ s.card = 2 by omega) with h | h | h
  · rw [card_eq_zero.mp h]
    obtain ⟨n, hn⟩ := odd
    simp [hn, show (2:K) = 0 by decide, show (1:K) + 1 = 0 by decide]
  · obtain ⟨j, rfl⟩ := card_eq_one.mp h
    have idem (x : K) : x * x = x := by decide +revert
    simpa [augmented,idem] using g j j
  · obtain ⟨j,k,ne,rfl⟩ := card_eq_two.mp h
    simpa [augmented,ne] using g j k

theorem projection (gram : C.transpose * C = 0) (nz : ∀ i, C.row i ≠ 0)
    (odd : Odd (Fintype.card R)) :
    ∃ s : Finset J, 3 ≤ s.card ∧
      Function.Surjective (fun r (j : s) => augmented C r j) := by
  let U := univ.powerset.filter (fun t => moment (fun _ => 1) (augmented C) t = 1)
  obtain ⟨t, ht, ot⟩ := oddProduct _ _ (zeroCell C nz)
  obtain ⟨s,hs,minim⟩ := exists_min_image U Finset.card ⟨t, mem_filter.mpr ⟨ht,ot⟩⟩
  have os := (mem_filter.mp hs).2
  refine ⟨s, ?_, ?_⟩
  · by_contra! lt
    exact zero_ne_one ((lowZero C gram odd s (by omega)).symm.trans os)
  · have low (u) (hu : u ⊂ s) : moment (fun _ => 1) (augmented C) u = 0 := by
      refine (bit _).resolve_right (fun ou => ?_)
      exact (card_lt_card hu).not_ge (minim u
        (mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),ou⟩))
    intro b
    let a : J → K := fun j => if h : j ∈ s then b ⟨j,h⟩ else 0
    obtain ⟨r,_,hr⟩ := recordCube _ _ _ os low a
    exact ⟨r, funext fun j => (hr j j.property).trans (by simp [a])⟩

theorem cardBound (gram : C.transpose * C = 0) (nz : ∀ i, C.row i ≠ 0)
    (odd : Odd (Fintype.card R)) : 7 ≤ Fintype.card R := by
  obtain ⟨s,lo,surj⟩ := projection C gram nz odd
  have h := Fintype.card_le_of_surjective _ surj
  rw [Fintype.card_option, Fintype.card_fun, Fintype.card_coe, ZMod.card] at h
  have := Nat.pow_le_pow_right (n:=2) (by decide) lo
  omega

/-- Equality forces the *original* rows to exhaust the nonzero points of
    their rank-three span, with no repetitions. -/
theorem fano (gram : C.transpose * C = 0) (nz : ∀ i, C.row i ≠ 0)
    (odd : Odd (Fintype.card R)) (small : Fintype.card R ≤ 7) :
    Fintype.card R = 7 ∧ C.rank = 3 ∧
    ∀ v ∈ Submodule.span K (Set.range C.row), v ≠ 0 → ∃! i, C.row i = v := by
  classical
  have seven := le_antisymm small (cardBound C gram nz odd)
  obtain ⟨s,lo,surj⟩ := projection C gram nz odd
  have size : Fintype.card (Option R) = 8 := by simp [seven]
  have eq : Fintype.card (Option R) = Fintype.card (s → K) := by
    refine le_antisymm ?_ (Fintype.card_le_of_surjective _ surj)
    rw [size, Fintype.card_fun, Fintype.card_coe, ZMod.card]
    exact Nat.pow_le_pow_right (n:=2) (by decide) lo
  have inj := ((Fintype.bijective_iff_surjective_and_card _).mpr ⟨surj,eq⟩).1
  let V := Submodule.span K (Set.range C.row)
  let A : Option R → V := fun r => ⟨augmented C r, by
    cases r with
    | none => exact V.zero_mem
    | some i => exact Submodule.subset_span (Set.mem_range_self i)⟩
  have sub : Function.Injective A := by
    intro i j e
    have q : augmented C i = augmented C j := congrArg Subtype.val e
    exact inj (by simp only [q])
  have bound := Matrix.rank_mul_ge C.transpose C
  rw [gram, Matrix.rank_zero, Matrix.rank_transpose, seven] at bound
  have cardV : Fintype.card V = 2 ^ C.rank := by
    rw [Module.card_eq_pow_finrank (K:=K), ZMod.card, C.rank_eq_finrank_span_row]
  have lower := Fintype.card_le_of_injective _ sub
  rw [cardV, size] at lower
  have three : C.rank = 3 := by
    have lt : C.rank ≤ 3 := by omega
    by_contra ne
    have := Nat.pow_lt_pow_right (a:=2) (by decide) (show C.rank < 3 by omega)
    omega
  have bij := (Fintype.bijective_iff_injective_and_card A).mpr
    ⟨sub, by rw [size,cardV,three]; decide⟩
  refine ⟨seven,three,?_⟩
  intro v hv nv
  obtain ⟨r,hr⟩ := bij.2 ⟨v,hv⟩
  have h : augmented C r = v := congrArg Subtype.val hr
  cases r with
  | none => exact (nv h.symm).elim
  | some i =>
    exact ⟨i,h,fun j hj => Option.some.inj (sub (a₁:=some j) (a₂:=some i)
      (Subtype.ext (hj.trans h.symm)))⟩

#print axioms oddProduct
#print axioms zeroCell
#print axioms lowZero
#print axioms projection
#print axioms cardBound
#print axioms fano
end Seven

/- Independent check of the 21-turn witness. See FANO.md for provenance.
   e = 0 throughout, so N remains zero. The three stored words are O,W,M.
   G00340 has an obscured c in turn 21. Its value 64 below is reconstructed
   from the endpoint condition, not read from the screen. -/
open Passage Finset
namespace Seven

abbrev Word := Fin 7 → K
abbrev Profile := Word × Word × Word
abbrev Actor := ℕ × ℕ × ℕ

def mask (n : ℕ) : Word := fun i => if n.testBit i then 1 else 0
def dot (n : ℕ) (x : Word) : K := ∑ i, mask n i * x i

def turn (v : Actor) (s : Profile) : Profile :=
  let b := dot v.1 s.2.1 + dot v.2.1 s.1
  s + b • ((mask v.1, mask v.2.1, mask v.2.2) : Profile)

def turns : List Actor := [
  (1,15,0),(0,15,1),(1,0,0),(16,48,0),(0,48,16),(16,0,0),
  (2,0,0),(32,0,0),(0,63,2),(2,63,0),(64,64,0),(0,64,102),
  (4,63,0),(0,79,4),(4,112,0),(0,112,42),(8,112,0),(0,127,8),
  (8,15,0),(32,48,0),(64,64,0)]

def exec (l : List Actor) (s : Profile) : Profile := l.foldl (fun p v => turn v p) s

theorem dot_add (n : ℕ) (x y : Word) : dot n (x + y) = dot n x + dot n y := by
  simp [dot, mul_add,sum_add_distrib]

theorem turn_add (v : Actor) (s t : Profile) : turn v (s+t) = turn v s + turn v t := by
  simp only [turn, Prod.fst_add, Prod.snd_add, dot_add]
  rw [add_add_add_comm, add_smul]
  ac_rfl

theorem exec_add (l : List Actor) (s t : Profile) :
    exec l (s+t) = exec l s + exec l t := by
  induction l generalizing s t with
  | nil => rfl
  | cons a l ih =>
    change exec l (turn a (s+t)) = _
    rw [turn_add, ih]
    rfl

def unitW (i : Fin 7) : Word := fun j => if i = j then 1 else 0

set_option maxHeartbeats 3000000 in
theorem visibleBasis : ∀ i, exec turns (unitW i, 0, 0) = (unitW i,0,0) := by
  decide +kernel

set_option maxHeartbeats 3000000 in
theorem hiddenBasis : ∀ i, exec turns (0,unitW i, 0) = (0,unitW i,unitW i) := by
  decide +kernel

theorem wordInd (P : Word → Prop) (z : P 0) (u : ∀ i, P (unitW i))
    (add : ∀ x y, P x → P y → P (x+y)) (w : Word) : P w := by
  let t := fun i => if w i = 1 then unitW i else 0
  have total : (∑ i, t i) = w := by
    ext i
    change Pi.evalAddMonoidHom (fun _ : Fin 7 => K) i (∑ j, t j) = w i
    rw [map_sum, sum_eq_single i]
    · rcases bit (w i) with b|b <;> simp [t,unitW,b]
    · intro j _ h
      simp [t,unitW,h,ite_apply]
    · simp
  rw [← total]
  apply sum_induction _ P add z
  intro i _
  unfold t
  split
  · exact u _
  · exact z

theorem endpoint (y u : Word) : exec turns (y,u,0) = (y,u,u) := by
  have z : exec turns 0 = 0 := by
    have h := exec_add turns 0 0
    simpa using h
  have vis (w : Word) : exec turns (w,0,0) = (w,0,0) := by
    refine wordInd (fun x => exec turns (x,0,0) = (x,0,0)) z visibleBasis ?_ w
    intro x y hx hy
    simpa [hx,hy,Prod.mk_add_mk] using exec_add turns (x,0,0) (y,0,0)
  have hid (w : Word) : exec turns (0,w,0) = (0,w,w) := by
    refine wordInd (fun x => exec turns (0,x,0) = (0,x,x)) z hiddenBasis ?_ w
    intro x y hx hy
    simpa [hx,hy,Prod.mk_add_mk] using exec_add turns (0,x,0) (0,y,0)
  simpa [vis,hid,Prod.mk_add_mk] using exec_add turns (y,0,0) (0,u,0)

theorem strict : turns.length = 21 ∧ ∀ v ∈ turns, v.1 = 0 ∨ v.2.2 = 0 := by decide

#print axioms visibleBasis
#print axioms hiddenBasis
#print axioms endpoint
#print axioms strict

/-- One input already forces the missing seven-bit vector. -/
theorem lastForced (c : ℕ)
    (h : turn (64,c,0) (exec (turns.take 20) (0,mask 64,0)) =
          (0,mask 64,mask 64)) :
    mask c = mask 64 := by
  have early : exec (turns.take 20) (0,mask 64,0) = (mask 64,0,mask 64) := by
    decide +kernel
  rw [early] at h
  change (mask 64,0,mask 64) +
    (dot 64 0 + dot c (mask 64)) • ((mask 64,mask c,mask 0) : Profile) = _ at h
  rcases bit (dot 64 0 + dot c (mask 64)) with z|o
  · rw [z,zero_smul,add_zero] at h
    have ne : mask 64 ≠ 0 := by decide +kernel
    exact (ne (congrArg Prod.fst h)).elim
  · rw [o,one_smul] at h
    simpa using congrArg (fun x : Profile => x.2.1) h

#print axioms lastForced
end Seven
