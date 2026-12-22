import Obelisk.Recovery
import ObeliskV6.Bridges.QuaternionFourClass

/-!
# Minimum return memory without relabelling symmetry

**Stated choice.** Three reversible translations of the visible Klein four table.
E i j transports a slot by the move i xor j. Name each nonblank fibre by
transport from blank (the chart condition). The observer knows the preparation
and the two words being compared, and reads only the final slot in their common
visible fibre. Separating triangles from repeats is an additional operational
choice. No symmetry of the lifts or bound on the history group is imposed.
-/
namespace ObeliskV6.Bridges.ReturnRecovery
open QuaternionFourClass
set_option maxHeartbeats 4000000
abbrev V := Fin 4
abbrev Edges (n : Nat) := V → V → Fin n → Fin n
variable {n : Nat}

/-- Recover which experiment ran from its endpoint. -/
def Distinguish {α : Type} (x y : α) : Prop :=
  let read := fun b : Bool => if b then x else y
  ∃ decode : {a // ∃ b, read b = a} → Bool, ∀ b, decode ⟨read b,b,rfl⟩ = b

theorem endpoint {α : Type} (x y : α) : Distinguish x y ↔ x ≠ y := by
  rw [show Distinguish x y ↔ _ from
    Obelisk.recovery_iff_constant_on_fibres (fun b : Bool => if b then x else y) id]
  constructor
  · intro h e
    exact Bool.noConfusion (h true false e)
  · intro h a b
    cases a <;> cases b <;> simp [h, Ne.symm h]

structure Chart (E : Edges n) : Prop where
  blank : ∀ i x, E 0 i x = x
  onto : ∀ i j, i ≠ j → ∀ y, ∃ x, E i j x = y
  inj : ∀ i j, i ≠ j → ∀ x y, E i j x = E i j y → x = y

structure Tests (E : Edges n) : Prop where
  two : ∀ i j, i ≠ j → ∀ x, Distinguish (E j i (E i j x)) x
  three : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → ∀ x,
    Distinguish (E k i (E j k (E i j x))) x
  order : ∀ i j k l, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
    ∀ x, Distinguish (E j l (E i j x)) (E k l (E i k x))

private theorem incoming {E : Edges n} (h : Chart E) (p : Tests E)
    (i j k : V) (a : i ≠ 0) (b : j ≠ 0) (c : k ≠ 0)
    (d : i ≠ j) (e : i ≠ k) (f : j ≠ k) (x : Fin n) :
    E i j x ≠ E k j x ∧ E j 0 (E i j x) ≠ x ∧ E j 0 (E k j x) ≠ x ∧ E j 0 x ≠ x := by
  simpa only [h.blank, endpoint] using
    And.intro (p.order 0 i k j a.symm c.symm b.symm e d f.symm x)
      (And.intro (p.three 0 i j a.symm b.symm d x) (And.intro (p.three 0 k j c.symm b.symm f.symm x)
       (p.two 0 j b.symm x)))

private theorem cycle {E : Edges n} (p : Tests E) (x : Fin n)
    (a : E 2 1 x = x ∨ E 3 1 x = x) (b : E 3 2 x = x ∨ E 1 2 x = x)
    (c : E 1 3 x = x ∨ E 2 3 x = x) : False := by
  have h := (endpoint _ _).mp (p.two 1 2 (by decide) x)
  have k := (endpoint _ _).mp (p.two 2 3 (by decide) x)
  have l := (endpoint _ _).mp (p.two 3 1 (by decide) x)
  have u := (endpoint _ _).mp (p.three 1 2 3 (by decide) (by decide) (by decide) x)
  have v := (endpoint _ _).mp (p.three 1 3 2 (by decide) (by decide) (by decide) x)
  grind only

theorem small_collision (hn : n = 1 ∨ n = 2 ∨ n = 3) (E : Edges n) (h : Chart E) :
    ¬ Tests E := by
  intro p
  have few : ∀ x y z t : Fin n, y ≠ z → y ≠ t → z ≠ t → x ≠ t → y = x ∨ z = x := by
    rcases hn with rfl | rfl | rfl <;> decide +kernel
  have ⟨x⟩ : Nonempty (Fin n) := ⟨⟨0, by omega⟩⟩
  have one (i j k : V) (a : i ≠ 0) (b : j ≠ 0) (c : k ≠ 0)
      (d : i ≠ j) (e : i ≠ k) (f : j ≠ k) : E i j x = x ∨ E k j x = x := by
    obtain ⟨t,ht⟩ := h.onto j 0 b x
    obtain ⟨u,v,w,r⟩ := incoming h p i j k a b c d e f x
    exact few x _ _ t u (fun eq => v (eq ▸ ht)) (fun eq => w (eq ▸ ht))
      (fun eq => r ((congrArg (E j 0) eq).trans ht))
  apply cycle p x
  · apply one 2 1 3 <;> decide
  · apply one 3 2 1 <;> decide
  · apply one 1 3 2 <;> decide
theorem shared (x u v r s : Fin 4)
    (h₁ : x ≠ u) (h₂ : x ≠ v) (h₃ : u ≠ v)
    (hr : r ≠ x ∧ r ≠ u ∧ r ≠ v) (hs : s ≠ x ∧ s ≠ u ∧ s ≠ v) :
    r = s := by
  revert x u v r s
  decide +kernel

def Full (E : Edges 4) := ∀ i j k l, i ≠ j → i ≠ k → j ≠ k → i ≠ l → ∀ x,
  Distinguish (E k i (E j k (E i j x))) (E l i (E i l x))

def TwoTriangles (E : Edges 4) := ∀ i l, i ≠ l → ∀ x,
  let y := E i (i ^^^ 3) x
  Distinguish (E (i ^^^ 1) i (E (i ^^^ 3) (i ^^^ 1) y)) (E l i (E i l x)) ∧
  Distinguish (E (i ^^^ 2) i (E (i ^^^ 3) (i ^^^ 2) y)) (E l i (E i l x))

def Common (E : Edges 4) := ∀ i j k, i ≠ j → i ≠ k → ∀ x,
  E j i (E i j x) = E k i (E i k x)

variable {E : Edges 4}

private theorem vertices : ∀ i : V, i ≠ i ^^^ 3 ∧ i ≠ i ^^^ 1 ∧ i ≠ i ^^^ 2 ∧
    i ^^^ 3 ≠ i ^^^ 1 ∧ i ^^^ 3 ≠ i ^^^ 2 ∧ i ^^^ 1 ≠ i ^^^ 2 := by decide

theorem two_common (p : Tests E) (t : TwoTriangles E) : Common E := by
  intro i j k hj hk x
  obtain ⟨a,b,c,d,e,f⟩ := vertices i
  have u := (endpoint _ _).mp (p.three _ _ _ a b d x)
  have v := (endpoint _ _).mp (p.three _ _ _ a c e x)
  have w := (endpoint _ _).mp (p.order _ _ _ _ d e a.symm f b.symm c.symm (E i (i ^^^ 3) x))
  apply shared x _ _ _ _ u.symm v.symm w
  · exact ⟨(endpoint _ _).mp (p.two i j hj x), ((endpoint _ _).mp (t i j hj x).1).symm,
      ((endpoint _ _).mp (t i j hj x).2).symm⟩
  · exact ⟨(endpoint _ _).mp (p.two i k hk x), ((endpoint _ _).mp (t i k hk x).1).symm,
      ((endpoint _ _).mp (t i k hk x).2).symm⟩

private theorem square (h : Chart E) (c : Common E) (i j : V) (d : i ≠ j) (x : V) :
    E j i (E i j x) = E 1 0 x := by
  by_cases a : i = 0
  · subst i
    simpa only [h.blank] using c 0 j 1 d (by decide) x
  · rw [c i j 0 d a, h.blank]
    simpa only [h.blank] using c 0 i 1 (Ne.symm a) (by decide) x

private theorem moves (h : Chart E) (c : Common E) (i j : V) (d : i ≠ j) (x : V) :
    E i j (E 1 0 x) = E 1 0 (E i j x) := by
  exact (congrArg (E i j) (square h c i j d x)).symm.trans (square h c j i d.symm _)

private theorem fixed (h : Chart E) (p : Tests E) (x : V) : E 1 0 x ≠ x := by
  simpa only [h.blank,endpoint] using p.two 0 1 (by decide) x

private theorem back (h : Chart E) (c : Common E) (j : V) (b : j ≠ 0) (x : V) :
    E j 0 x = E 1 0 x := by simpa only [h.blank] using square h c 0 j b.symm x

private theorem avoid (h : Chart E) (p : Tests E) (c : Common E)
    (i j : V) (a : i ≠ 0) (b : j ≠ 0) (d : i ≠ j) (x : V) :
    E i j x ≠ E 1 0 (E 1 0 x) := by
  have z := (endpoint _ _).mp (p.three 0 j i b.symm a.symm d.symm x)
  rw [h.blank, back h c i a] at z
  intro eq
  have r := square h c i j d x
  rw [eq,moves h c j i d.symm,moves h c j i d.symm] at r
  exact z (h.inj 1 0 (by decide) _ _ r)

private theorem invol (h : Chart E) (p : Tests E) (c : Common E) (x : V) :
    E 1 0 (E 1 0 x) = x := by
  let s := E 1 0
  have inj := h.inj 1 0 (by decide)
  have fx := fixed h p
  apply Classical.byContradiction
  intro ne
  have third : s (s (s x)) ≠ x := by
    intro eq
    have fourth : ∀ u v w : V, u ≠ v → u ≠ w → v ≠ w → ∃ t, t ≠ u ∧ t ≠ v ∧ t ≠ w := by
      decide +kernel
    obtain ⟨t,a,b,d⟩ := fourth x (s x) (s (s x)) (fx x).symm (Ne.symm ne) (fx _).symm
    exact fx t (shared x (s x) (s (s x)) (s t) t (fx x).symm (Ne.symm ne) (fx _).symm
      ⟨fun e => d (inj _ _ (e.trans eq.symm)), fun e => a (inj _ _ e),
       fun e => b (inj _ _ e)⟩ ⟨a,b,d⟩)
  obtain ⟨t,ht⟩ := h.onto 1 0 (by decide) x
  have one (i j k : V) (a : i ≠ 0) (b : j ≠ 0) (q : k ≠ 0)
      (d : i ≠ j) (e : i ≠ k) (f : j ≠ k) : E i j x = x ∨ E k j x = x := by
    obtain ⟨u,v,w,_⟩ := incoming h p i j k a b q d e f x
    rw [back h c j b] at v w
    apply Classical.byContradiction
    intro no
    exact u (shared x (s (s x)) t _ _ (Ne.symm ne)
      (fun r => fx x ((congrArg s r).trans ht)) (fun r => third ((congrArg s r).trans ht))
      ⟨fun r => no (.inl r), avoid h p c i j a b d x, fun r => v ((congrArg s r).trans ht)⟩
      ⟨fun r => no (.inr r), avoid h p c k j q b f.symm x, fun r => w ((congrArg s r).trans ht)⟩)
  apply cycle p x
  · apply one 2 1 3 <;> decide
  · apply one 3 2 1 <;> decide
  · apply one 1 3 2 <;> decide

private theorem opposite (h : Chart E) (p : Tests E) (c : Common E)
    (i j k : V) (a : i ≠ 0) (b : j ≠ 0) (q : k ≠ 0)
    (d : i ≠ j) (e : i ≠ k) (f : j ≠ k) (x : V) :
    E k j x = E 1 0 (E i j x) := by
  obtain ⟨u,v,w,_⟩ := incoming h p i j k a b q d e f x
  rw [back h c j b] at v w
  have l := avoid h p c i j a b d x
  have r := avoid h p c k j q b f.symm x
  rw [invol h p c] at l r
  have l' : E i j x ≠ E 1 0 x := fun t => v ((congrArg (E 1 0) t).trans (invol h p c x))
  apply shared x (E 1 0 x) (E i j x) _ _ (fixed h p _).symm l.symm l'.symm
  · exact ⟨r, fun t => w ((congrArg (E 1 0) t).trans (invol h p c x)), u.symm⟩
  · exact ⟨v,fun t => l (h.inj 1 0 (by decide) _ _ t),fixed h p _⟩

private theorem consecutive (h : Chart E) (p : Tests E) (c : Common E)
    (i j k : V) (a : i ≠ 0) (b : j ≠ 0) (q : k ≠ 0)
    (d : i ≠ j) (e : i ≠ k) (f : j ≠ k) (x : V) : E j k (E i j x) = x := by
  have z := square h c k j f.symm x
  rw [opposite h p c i j k a b q d e f, moves h c j k f] at z
  exact h.inj 1 0 (by decide) _ _ z

def shift (i j : V) : V :=
  if i = 0 then 0 else if j = 0 then 1 else
  if (i,j) = (1,2) ∨ (i,j) = (2,3) ∨ (i,j) = (3,1) then 2 else 3

def model : Edges 4 := fun i j x => x ^^^ shift i j

/-- The model is left multiplication by (i,1), (j,1), (k,1) in the registered group. -/
def lift (i : V) : G := if i = 0 then 0 else ⟨8+i.val,by omega⟩
def pack (i x : V) := gmul (lift i) ⟨4*x.val,by omega⟩
theorem quaternion :
    (∀ i j x y, pack i x = pack j y → i = j ∧ x = y) ∧
    (∀ g, ∃ i x, pack i x = g) ∧
    (∀ i j x, i ≠ j → pack j (model i j x) = gmul (lift (i ^^^ j)) (pack i x)) := by
  decide +kernel

/-- Every element has a word in the marked moves (rightmost acts first). -/
theorem generated (g : G) :
    ∃ w : List G, (∀ a ∈ w, a = 9 ∨ a = 10 ∨ a = 11) ∧ w.foldr gmul 0 = g := by
  let words : List (List G) := [[],[9],[10],[11],[9,9],[9,9,9],[9,9,10],[9,9,11],
    [11,10,9],[9,11,10,9],[10,11,10,9],[11,11,10,9],[11,9,10],
    [9,11,9,10],[10,11,9,10],[11,11,9,10]]
  have covers : ∀ t : G, ∃ w ∈ words, (∀ a ∈ w, a = 9 ∨ a = 10 ∨ a = 11) ∧
      List.foldr gmul 0 w = t := by unfold words; decide +kernel
  obtain ⟨w,_,hw⟩ := covers g
  exact ⟨w,hw⟩

def Regular (D : Edges 4) := ∃ slot : V → V,
  (∀ x y, slot x = slot y → x = y) ∧ (∀ y, ∃ x, slot x = y) ∧
  ∀ i j, i ≠ j → ∀ x, D i j (slot x) = slot (model i j x)

def names (a b c d : V) (k : V) := if k = 0 then a else if k = 1 then b else if k = 2 then c else d

private theorem numbering : ∀ a b c d : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    (∀ x y, names a b c d x = names a b c d y → x = y) ∧
    (∀ y, ∃ x, names a b c d x = y) := by decide +kernel

private theorem four (P : V → Prop) (a : P 0) (b : P 1) (c : P 2) (d : P 3) :
    ∀ i, P i := by
  intro i
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by revert i; decide
  rcases this with rfl|rfl|rfl|rfl <;> assumption

theorem common_regular (h : Chart E) (p : Tests E) (c : Common E) : Regular E := by
  have l := consecutive h p c 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have m := consecutive h p c 2 3 1 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have r := consecutive h p c 3 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have w (x) : E 3 1 x = E 1 2 x := by rw [← m (E 1 2 x),l]
  have v (x) : E 2 3 x = E 1 2 x := by rw [← r (E 2 3 x),m]
  have uu (x) : E 1 2 (E 1 2 x) = x := by rw [← v,l]
  have su := moves h c 1 2 (by decide)
  have ss := invol h p c
  let slot := names 0 (E 1 0 0) (E 1 2 0) (E 1 0 (E 1 2 0))
  have a := avoid h p c 1 2 (by decide) (by decide) (by decide) 0
  rw [ss] at a
  have b := (endpoint _ _).mp (p.three 0 1 2 (by decide) (by decide) (by decide) 0)
  rw [h.blank,back h c 2 (by decide)] at b
  have num := numbering _ _ _ _ (fixed h p 0).symm a.symm b.symm
    (fun t => b ((congrArg (E 1 0) t.symm).trans (ss 0)))
    (fun t => a (h.inj 1 0 (by decide) _ _ t.symm)) (fixed h p _).symm
  refine ⟨slot,num.1,num.2,?_⟩
  have S : ∀ x, E 1 0 (slot x) = slot (x ^^^ 1) := by
    apply four
    · rfl
    · exact ss 0
    · rfl
    · exact ss _
  have U : ∀ x, E 1 2 (slot x) = slot (x ^^^ 2) := by
    apply four
    · rfl
    · exact su 0
    · exact uu 0
    · exact (su _).trans (congrArg (E 1 0) (uu 0))
  have R (x) : E 1 0 (E 1 2 (slot x)) = slot (x ^^^ 3) := by
    rw [U,S,show ∀ y : V, (y ^^^ 2) ^^^ 1 = y ^^^ 3 by decide]
  have o32 := opposite h p c 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have o13 := opposite h p c 2 3 1 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have o21 := opposite h p c 3 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply four <;> apply four <;> intro d x
  · exact (d rfl).elim
  · exact (h.blank 1 (slot x)).trans (congrArg slot (show x = x ^^^ (0 : V) by revert x; decide))
  · exact (h.blank 2 (slot x)).trans (congrArg slot (show x = x ^^^ (0 : V) by revert x; decide))
  · exact (h.blank 3 (slot x)).trans (congrArg slot (show x = x ^^^ (0 : V) by revert x; decide))
  · exact (back h c 1 (by decide) _).trans (S x)
  · exact (d rfl).elim
  · exact U x
  · rw [o13, v]; exact R x
  · exact (back h c 2 (by decide) _).trans (S x)
  · rw [o21, w]; exact R x
  · exact (d rfl).elim
  · exact (v _).trans (U x)
  · exact (back h c 3 (by decide) _).trans (S x)
  · exact (w _).trans (U x)
  · rw [o32]; exact R x
  · exact (d rfl).elim

theorem model_tests : Chart model ∧ Tests model ∧ Full model := by
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩,?_⟩ <;> (try simp only [Full,endpoint]) <;> decide +kernel

theorem regular_full (r : Regular E) : Full E := by
  obtain ⟨s,inj,onto,t⟩ := r
  intro i j k l a b d e x
  obtain ⟨y,rfl⟩ := onto x
  rw [endpoint,t _ _ a,t _ _ d,t _ _ b.symm,t _ _ e,t _ _ e.symm]
  exact fun eq => (endpoint _ _).mp (model_tests.2.2 i j k l a b d e y) (inj _ _ eq)

/-- At sixteen states the two ordered triangles against all repeats suffice.
The hidden origin is free. -/
theorem classification (h : Chart E) (p : Tests E) :
    (TwoTriangles E ↔ Common E) ∧ (Common E ↔ Regular E) ∧ (Regular E ↔ Full E) := by
  have backStep : Full E → TwoTriangles E := by
    intro F i l d x
    obtain ⟨a,b,c,u,v,_⟩ := vertices i
    exact ⟨F _ _ _ _ a b u d x,F _ _ _ _ a c v d x⟩
  have f := two_common p
  have g := common_regular h p
  exact ⟨⟨f,fun c => backStep (regular_full (g c))⟩,
    ⟨g,fun r => f (backStep (regular_full r))⟩,⟨regular_full,fun t => g (f (backStep t))⟩⟩

namespace Rival
abbrev G := Fin 4 × Fin 4
def mul (x y : G) : G :=
  (if x.2.val % 2 = 0 then x.1 + y.1 else x.1 - y.1, x.2 + y.2)
def vis (x : G) : Nat := x.1.val % 2 + 2 * (x.2.val % 2)
def e : G := (0,0)
def A : G := (1,0)
def B : G := (0,1)
def C : G := (1,1)
local instance allG (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ i j : Fin 4, P (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exG (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ i j : Fin 4, P (i,j))
    ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩, fun ⟨x,h⟩ => ⟨x.1,x.2,h⟩⟩

theorem group :
    (∀ x y z, mul (mul x y) z = mul x (mul y z)) ∧
    (∀ x, mul e x = x ∧ mul x e = x ∧ ∃ y, mul x y = e ∧ mul y x = e) := by
  decide +kernel

theorem projection :
    vis e = 0 ∧ vis A = 1 ∧ vis B = 2 ∧ vis C = 3 ∧
    (∀ x y, vis (mul x y) = (vis x ^^^ vis y)) := by decide +kernel

def power (x : G) (n : Nat) : G := Nat.rec e (fun _ g => mul x g) n
theorem reachable (x : G) : mul (power A x.1.val) (power B x.2.val) = x := by
  revert x
  decide +kernel

def tests (x y z : G) : Prop :=
  mul x x ≠ e ∧ mul x y ≠ mul y x ∧ mul (mul x y) z ≠ e ∧ mul (mul x y) (mul x y) ≠ e
theorem persistence :
    tests A B C ∧ tests A C B ∧ tests B A C ∧ tests B C A ∧ tests C A B ∧ tests C B A := by
  unfold tests
  decide +kernel

theorem collision :
    mul (mul A B) C = mul B B ∧ mul A A ≠ mul B B ∧
    mul A A ≠ e ∧ mul B B ≠ e ∧ mul (mul A A) (mul A A) = e ∧
    mul (mul B B) (mul B B) = e := by decide +kernel

def mark (i : V) : G := if i = 0 then e else if i = 1 then A else if i = 2 then B else C
def label (i x : V) := mul (mark i) (2*x, if x.val < 2 then 0 else 2)
def table : Edges 4 := fun i j x =>
  x ^^^ (if i = 0 then 0 else if i = 1 then (if j = 0 ∨ j = 3 then 1 else 0)
    else if i = 2 then (if j = 0 then 2 else if j = 1 then 2 else 0)
    else if j = 0 then 2 else if j = 1 then 3 else 1)

theorem realization :
    (∀ i x, vis (label i x) = i.val) ∧
    (∀ i j x y, label i x = label j y → i = j ∧ x = y) ∧
    (∀ g, ∃ i x, label i x = g) ∧
    (∀ i j x, i ≠ j → label j (table i j x) = mul (mark (i ^^^ j)) (label i x)) := by
  decide +kernel

theorem rival : Chart table ∧ Tests table ∧ ¬ TwoTriangles table ∧ ¬ Regular table ∧
    (∀ x, ¬ Distinguish (mul A (mul B (mul C x))) (mul B (mul B x))) := by
  have h : Chart table := by constructor <;> decide +kernel
  have t : Tests table := by constructor <;> simp only [endpoint] <;> decide +kernel
  have ne : ¬ Common table := by unfold Common; decide +kernel
  exact ⟨h,t,fun w => ne (two_common t w), fun w => ne ((classification h t).2.1.mpr w),
    by simp only [endpoint]; decide +kernel⟩

end Rival

/-- Concrete preparations realizing both sides of the classification. -/
theorem separation_witness :
    (Chart model ∧ Tests model ∧ Regular model ∧ TwoTriangles model) ∧
    (Chart Rival.table ∧ Tests Rival.table ∧ ¬ TwoTriangles Rival.table) := by
  have r : Regular model := ⟨id, fun _ _ e => e, fun x => ⟨x,rfl⟩, fun _ _ _ _ => rfl⟩
  have c := classification model_tests.1 model_tests.2.1
  exact ⟨⟨model_tests.1,model_tests.2.1,r,c.1.mpr (c.2.1.mpr r)⟩,
    Rival.rival.1,Rival.rival.2.1,Rival.rival.2.2.1⟩

end ObeliskV6.Bridges.ReturnRecovery
