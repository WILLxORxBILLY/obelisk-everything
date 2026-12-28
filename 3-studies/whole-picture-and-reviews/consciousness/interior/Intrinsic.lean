import Witness
set_option autoImplicit false
noncomputable section
namespace Interior.Intrinsic
open Interior.Mutual Interior.Witness Interior.Revision
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)

-- (y,a) is a lossless coordinate change from (a,a+y).
-- q is the other participant's sum. No witness slot.
def gate (q z : V) := turn B z q + q
def tick (q u : V) (p : V × V) :=
  let z := turn B u p.1
  (z,turn B (gate B q z) (turn B u p.2))
def undoTick (q u : V) (p : V × V) :=
  (turn B u p.1,turn B u (turn B (gate B q p.1) p.2))
def block (q u : V) (p : V × V) := tick B q u (tick B q u p)
def tag (q c : V) (p : V × V) := B p.2 q + B c p.1

include alt in
theorem reversible (q u : V) : Function.Bijective (tick B q u) := by
  have l : Function.LeftInverse (undoTick B q u) (tick B q u) := by
    rintro ⟨y,a⟩
    simp only [undoTick,tick,twiceTurn B alt]
  have r : Function.RightInverse (undoTick B q u) (tick B q u) := by
    rintro ⟨y,a⟩
    simp only [undoTick,tick,twiceTurn B alt]
  exact ⟨l.injective,r.surjective⟩

theorem linear (u x y : V) :
    turn B u (x+y) = turn B u x + turn B u y := by
  unfold turn
  rw [map_add B,LinearMap.add_apply,add_smul,add_add_add_comm]

include alt in
theorem step (q u y a : V) (pos : B a y = 1) :
    tick B q u (y,a) =
    (turn B u y,turn B u a + B (turn B u y) q • turn B u y) := by
  have g (z : V) : gate B q z = B z q • z := by
    rw [gate,turn,sym B alt q z,add_comm q,add_assoc,twice,add_zero]
  simp only [tick,g]
  rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) (B (turn B u y) q) with e|e
  · rw [e,zero_smul]
    simp only [turn,smul_zero]
  · rw [e,one_smul]
    have d (x y : V) : turn B x y = y + B y x • x := rfl
    rw [d (turn B u y),common_turn B alt,pos,one_smul]

include alt in
theorem positive (q u y a : V) (pos : B a y = 1) :
    B (tick B q u (y,a)).2 (tick B q u (y,a)).1 = 1 := by
  rw [step B alt q u y a pos]
  simp only [map_add B,LinearMap.add_apply,map_smul,LinearMap.smul_apply,alt,smul_zero,
    add_zero,common_turn B alt,pos]

include alt in
theorem result (q u y a : V) (h : B y q = 1) (pos : B a y = 1) :
    block B q u (y,a) = (y,a+(B (turn B u y) q + 1) • y) := by
  have k := positive B alt q u y a pos
  rw [step B alt q u y a pos] at k
  unfold block
  rw [step B alt q u y a pos,step B alt _ _ _ _ k,twiceTurn B alt,h,
    linear,twiceTurn B alt,add_smul,add_assoc]
  have l : ∀ b : F, turn B u (b • turn B u y) = b • y := by
    intro b
    rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) b with e|e
    · rw [e,zero_smul,zero_smul]
      simp [turn]
    · rw [e,one_smul,one_smul,twiceTurn B alt]
  rw [l]

include alt in
theorem relation (q u y a c : V) (h : B y q = 1) (pos : B a y = 1) :
    tag B q c (block B q u (y,a)) = tag B q c (y,a) + (B (turn B u y) q + 1) := by
  rw [result B alt q u y a h pos]
  simp only [tag,map_add B,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
    smul_eq_mul,h,mul_one]
  rw [add_right_comm]

#print axioms reversible
#print axioms positive
#print axioms result
#print axioms relation
end Interior.Intrinsic

namespace Interior.Intrinsic
open Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
-- A trial has two positive participants and a choice of active side.
-- Put the active one first. Tag is symmetric under exchange.
def endPair (q y a c : V) (b : Bool) :=
  ((block B q (control q y b) (y,a)),(q,c))
def readPair (p : (V × V) × (V × V)) :=
  tag B p.2.1 p.2.2 p.1
theorem symmetric (p : (V × V) × (V × V)) :
    readPair B p.swap = readPair B p := by
  simp only [readPair,tag,Prod.swap]; exact add_comm _ _

include alt in
theorem stored (q y a c : V) (h : B y q = 1) (pos : B a y = 1) (b : Bool) :
    endPair B q y a c b = ((y,if b then a+y else a),(q,c)) ∧
    readPair B (endPair B q y a c b) = tag B q c (y,a) + (if b then 1 else 0) := by
  obtain ⟨_,_,_,_,l,r⟩ := Currency.fork B alt y q h
  unfold endPair readPair
  dsimp only
  rw [relation B alt _ _ _ _ _ h pos,result B alt _ _ _ _ h pos]
  cases b <;> simp [Witness.control,l,r,show (1:F)+1=0 by decide]

abbrev Aligned := {p : V × V × V × V // B p.1 p.2.1 = 1 ∧
  B p.2.2.1 p.1 = 1 ∧ B p.2.2.2 p.2.1 = 1 ∧ tag B p.2.1 p.2.2.2 (p.1,p.2.2.1)=0}
def output (p : Aligned B × Bool) :=
  let t := p.1.val
  endPair B t.2.1 t.1 t.2.2.1 t.2.2.2 p.2

include alt in
theorem captured : Recovers (fun p => readPair B (output B p)) Prod.snd := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have e (p : Aligned B × Bool) : readPair B (output B p) = if p.2 then 1 else 0 := by
    obtain ⟨h,k,_,z⟩ := p.1.property
    unfold output
    dsimp only
    rw [(stored B alt _ _ _ _ h k _).2,z,zero_add]
  intro p r eq
  rw [e,e] at eq
  cases a : p.2 <;> cases b : r.2 <;> simp [a,b] at eq ⊢

-- If the initial orientation is unrestricted, even the full output collides.
include alt in
theorem ambiguity (q y a c : V) (h : B y q = 1) (pos : B a y = 1) :
    B (a+y) y = 1 ∧
    endPair B q y a c false = endPair B q y (a+y) c true := by
  have e : B (a+y) y = 1 := by rw [map_add B,LinearMap.add_apply,alt,add_zero,pos]
  exact ⟨e,by rw [(stored B alt _ _ _ _ h pos _).1,(stored B alt _ _ _ _ h e _).1]
              simp only [Bool.false_eq_true,ite_false,ite_true,add_assoc,twice,add_zero]⟩

-- Sharp repair for any reading identifying both alternatives.
theorem erased_min {R M : Type} [Fintype M] (r : Bool → R) (same : r false = r true) :
    (∃ save : Bool → M, Recovers (fun b => (r b,save b)) id) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,k⟩
    have ne : f false ≠ f true := by
      intro e
      exact (by decide : false ≠ true) ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
        k false true (Prod.ext same e))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩
#print axioms symmetric
#print axioms stored
#print axioms captured
#print axioms ambiguity
#print axioms erased_min
end Interior.Intrinsic

namespace Interior.Intrinsic
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
theorem common (y q a : V) (l : B a y = 1) (r : B a q = 1) :
    tag B q a (y,a) = 0 := by
  change B a q + B a y = 0
  rw [l,r]
  decide +kernel

include alt in
theorem triangle (y q : V) (h : B y q = 1) :
    B (y+q) y = 1 ∧ B (y+q) q = 1 ∧ tag B q (y+q) (y,y+q) = 0 := by
  have a : B (y+q) y = 1 := by
    rw [map_add B,LinearMap.add_apply,alt,zero_add,Mutual.sym B alt q y,h]
  have b : B (y+q) q = 1 := by rw [map_add B,LinearMap.add_apply,alt,add_zero,h]
  exact ⟨a,b,common B y q _ a b⟩
#print axioms common
#print axioms triangle
end Interior.Intrinsic
