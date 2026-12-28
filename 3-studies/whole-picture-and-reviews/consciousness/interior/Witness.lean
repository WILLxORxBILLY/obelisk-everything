import Currency
set_option autoImplicit false
noncomputable section
namespace Interior.Witness
open Interior.Revision Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

def write (q z w : V) := turn B q (turn B z w)
def tick (q u : V) (p : V × V) :=
  let z := turn B u p.1
  (z,write B q z p.2)
def reverseTick (q u : V) (p : V × V) :=
  (turn B u p.1,turn B p.1 (turn B q p.2))
def block (q u : V) (p : V × V) := tick B q u (tick B q u p)

include alt in
theorem twiceTurn (u x : V) : turn B u (turn B u x) = x :=
  congrArg Prod.fst (Interior.undo B alt (x,u))

include alt in
theorem reversible (q u : V) : Function.Bijective (tick B q u) := by
  have l : Function.LeftInverse (reverseTick B q u) (tick B q u) := by
    rintro ⟨y,w⟩
    simp only [reverseTick,tick,write,twiceTurn B alt]
  have r : Function.RightInverse (reverseTick B q u) (tick B q u) := by
    rintro ⟨y,w⟩
    simp only [reverseTick,tick,write,twiceTurn B alt]
  exact ⟨l.injective,r.surjective⟩

include alt in
theorem expand (q u y w : V) :
    block B q u (y,w) = (y,write B q y (write B q (turn B u y) w)) := by
  simp only [block,tick,twiceTurn B alt]

include alt in
theorem prime (q z : V) (h : B z q = 1) : write B q z q = z := by
  unfold write turn
  rw [sym B alt q z,h,one_smul,map_add B,LinearMap.add_apply,alt,h,
    zero_add,one_smul,add_comm q z,add_assoc,twice,add_zero]

include alt in
theorem quiet (q z : V) (h : B z q = 0) : write B q z q = q := by
  unfold write turn
  rw [sym B alt q z,h,zero_smul,add_zero,alt,zero_smul,add_zero]

-- Works for arbitrary intermediate charge z positively related to y.
include alt in
theorem distinguish (q y z : V) (h : B y q = 1) (a : B z y = 1) :
    B (write B q y (write B q z q)) q = 1 + B z q := by
  rcases (by decide +kernel : ∀ b : F, b=0 ∨ b=1) (B z q) with e|e
  · rw [quiet B alt q z e,prime B alt q y h,h,e,add_zero]
  · rw [prime B alt q z e,write,same_probe B alt,response,e,h,a,one_mul]

include alt in
theorem verdict (q y u : V) (h : B y q = 1) (hit : B y u = 1) :
    (block B q u (y,q)).1 = y ∧
    B (block B q u (y,q)).2 q = 1 + B (turn B u y) q := by
  have a : B (turn B u y) y = 1 := by
    rw [response,alt,zero_add,sym B alt u y,hit,one_mul]
  rw [expand B alt]
  exact ⟨rfl,distinguish B alt q y _ h a⟩

-- Two canonical controls. Three live witness positions.
def control (q y : V) (b : Bool) := if b then y+q else q
def point (q y : V) (i : ZMod 3) := if i = 0 then q else if i = 1 then y else y+q

include alt in
theorem table (q y : V) (h : B y q = 1) (b : Bool) (i : ZMod 3) :
    block B q (control q y b) (y,point q y i) =
      (y,point q y (i + if b then 1 else 0)) := by
  have l : turn B q y = y+q := by rw [turn,h,one_smul]
  have r : turn B y q = y+q := by rw [turn,sym B alt q y,h,one_smul,add_comm]
  have self (x : V) : turn B x x = x := by rw [turn,alt,zero_smul,add_zero]
  have t := (exchange B alt y q h)
  have s : turn B y (y+q) = q := by rw [← r,twiceTurn B alt]
  have k : turn B q (y+q) = y := by rw [← l,twiceTurn B alt]
  rw [expand B alt]
  rcases (by decide +kernel : ∀ j : ZMod 3, j=0 ∨ j=1 ∨ j=2) i with e|e|e <;>
    subst i <;> cases b <;> simp only [control,point,write,Bool.false_eq_true,ite_false,ite_true,
      add_zero,zero_add,show (1:ZMod 3)+1=2 by decide,show (2:ZMod 3)+1=0 by decide,
      show (2:ZMod 3) ≠ 0 by decide,show (2:ZMod 3) ≠ 1 by decide,one_ne_zero,
      self,l,r,s,k,t.1,t.2]
#print axioms reversible
#print axioms verdict
#print axioms table
end Interior.Witness

namespace Interior.Witness
open Interior.Currency
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

abbrev Hit (y : V) := {u : V // B y u = 1}
def event (q y : V) (u : Hit B y) := 1 + B (turn B u.val y) q
def visible (q y : V) (u : Hit B y) := (block B q u.val (y,q)).1

include alt in
theorem readout (q y : V) (h : B y q = 1) :
    Recovers (fun u : Hit B y => B (block B q u.val (y,q)).2 q) (event B q y) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  exact (verdict B alt q y _ h a.property).2.symm.trans
    (e.trans (verdict B alt q y _ h b.property).2)

include alt in
theorem min (q y : V) (h : B y q = 1) {M : Type} [Fintype M] :
    (∃ save : Hit B y → M, Recovers (fun u => (visible B q y u,save u))
      (event B q y)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,k⟩
    obtain ⟨_,b,_,_,e,g⟩ := Currency.fork B alt y q h
    have hit : B y (y+q) = 1 := b.1
    let u : Hit B y := ⟨q,h⟩
    let v : Hit B y := ⟨y+q,hit⟩
    have ne : f u ≠ f v := by
      intro same
      have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k u v
        (Prod.ext ((verdict B alt q y q h h).1.trans
          (verdict B alt q y (y+q) h hit).1.symm) same)
      change 1 + B (turn B q y) q = 1 + B (turn B (y+q) y) q at l
      exact one_ne_zero (e.symm.trans ((add_left_cancel l).trans g))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro hm
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using hm)
    refine ⟨fun u => f (B (block B q u.val (y,q)).2 q),
      (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
    intro a b e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (readout B alt q y h) a b
      (f.injective (congrArg Prod.snd e))

def episodes (q y : V) (i : ZMod 3) : List Bool → V × V
  | [] => (y,point q y i)
  | b::bs => block B q (control q y b) (episodes q y i bs)

include alt in
theorem cycle (q y : V) (h : B y q = 1) (i : ZMod 3) (bs : List Bool) :
    episodes B q y i bs = (y,point q y (i + (bs.count true : ZMod 3))) := by
  induction bs with
  | nil => simp [episodes]
  | cons b bs ih =>
    rw [episodes,ih,table B alt q y h]
    cases b <;> simp [add_assoc]

include alt in
theorem third (q y : V) (h : B y q = 1) :
    ¬ Recovers (episodes B q y 0) (fun w => true ∈ w) := by
  intro k
  have same : episodes B q y 0 [true,true,true] = episodes B q y 0 [false,false,false] := by
    rw [cycle B alt q y h,cycle B alt q y h]
    have z : (↑(List.count true [true,true,true]) : ZMod 3) =
        (↑(List.count true [false,false,false]) : ZMod 3) := by decide +kernel
    rw [z]
  have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k _ _ same
  simp at l

-- A bijective update cannot mark an unknown unrestricted register
-- for two different events if no other record survives.
theorem unprepared {W : Type} [Nonempty W] (f : Bool → W → W)
    (onto : ∀ b, Function.Surjective (f b)) :
    ¬ Recovers (fun p : Bool × W => f p.1 p.2) Prod.fst := by
  intro k
  obtain ⟨w⟩ := ‹Nonempty W›
  obtain ⟨v,e⟩ := onto false (f true w)
  have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k (false,v) (true,w) e
  contradiction
#print axioms readout
#print axioms min
#print axioms cycle
#print axioms third
#print axioms unprepared
end Interior.Witness

namespace Interior.Witness
open Interior.Revision Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
def readings (q y w : V) := (B w q,B w y)
include alt in
theorem idle (q y w : V) : block B q q (y,w) = (y,w) := by
  rw [expand B alt,write,write]
  have conjugate : turn B q (turn B (turn B q y) w) = turn B y (turn B q w) := by
    have k : B w (turn B q y) = B (turn B q w) y := by
      simpa only [twiceTurn B alt] using (common_turn B alt (turn B q w) y q)
    have l : ∀ a b, turn B q (a+b) = turn B q a + turn B q b := by
      intro a b
      unfold turn
      rw [map_add B,LinearMap.add_apply,add_smul,add_add_add_comm]
    have defn (u a : V) : turn B u a = a+B a u • u := rfl
    rcases (by decide +kernel : ∀ t : F, t=0 ∨ t=1) (B (turn B q w) y) with e|e
    · rw [defn (turn B q y) w,k,e,zero_smul,add_zero,defn y (turn B q w),e,zero_smul,add_zero]
    · rw [defn (turn B q y) w,k,e,one_smul,l,twiceTurn B alt,defn y (turn B q w),e,one_smul]
  rw [conjugate,twiceTurn B alt,twiceTurn B alt]

include alt in
theorem rotate (q y w : V) (h : B y q = 1) :
    readings B q y (block B q (y+q) (y,w)).2 = (B w q+B w y,B w q) := by
  rw [expand B alt,(exchange B alt y q h).1,write,write,twiceTurn B alt]
  dsimp only [readings]
  rw [same_probe B alt,response B w q y,h,mul_one,response B (turn B y w) y q,
      same_probe B alt,response B w q y,h,mul_one,sym B alt q y,h,mul_one,
      add_left_comm,twice,add_zero]
#print axioms idle
#print axioms rotate
end Interior.Witness
