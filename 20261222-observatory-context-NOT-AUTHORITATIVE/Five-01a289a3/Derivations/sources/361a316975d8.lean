import CrossingPhases

/-! Weak scalar action, without a bound on the denominators of any
unknown. The period is a positive even integer because the generator
exchanges the two geometric sites. -/
namespace Cross.Phases
open Junction Lean.Grind
set_option maxHeartbeats 1500000
variable {M : Type} [IntModule M] (S : Scale M)
abbrev Ops (M : Type) := Nat → LineM M
abbrev Modifications (M : Type) := Nat → Nat → K4 → M

structure Weak (F : Obj) (n : Nat) (L : Ops M) (c : Modifications M) : Prop where
  maps : ∀ i x y z, L i y z - L i x z + L i x y =
    S.f (2 * (F (atRow i x) (atRow i y) (atRow i z) - F x y z))
  equivariant : ∀ i x y, L i (halfTurn x) (halfTurn y) = L i x y
  unit : ∀ x y, L 0 x y = 0
  period : ∀ i x y, L (i+n) x y = L i x y
  normalized : ∀ i x, c 0 i x = 0 ∧ c i 0 x = 0
  stable : ∀ i j x, c i j (halfTurn x) = c i j x
  left : ∀ i j x, c (i+n) j x = c i j x
  right : ∀ i j x, c i (j+n) x = c i j x
  fill : ∀ i j x y, c i j y - c i j x - L (i+j) x y +
    L i x y + L j (atRow i x) (atRow i y) = 0
  assoc : ∀ i j k x, c i j x + c (i+j) k x - c j k (atRow i x) - c i (j+k) x = 0

def ExistsAction (F : Obj) (n : Nat) :=
  0 < n ∧ n % 2 = 0 ∧ ∃ L c, Weak S F n L c

variable {F : Obj} {n : Nat}

theorem eqMap (x y : Int) (h : Zero (x-y)) : S.f x = S.f y := by
  have k := S.turns _ h
  rw [sub] at k
  grind

theorem liftAction {p : Arrow} (a : Cyclic F p n) : ExistsAction S F n := by
  obtain ⟨hn,e,L,c,k⟩ := a
  refine ⟨hn,e,fun i x y => S.f (L i x y),fun i j x => S.f (c i j x),?_⟩
  constructor
  · intro i x y z
    have h := eqMap S _ _ ((k.maps i).1 x y z)
    simp only [pull,S.add,sub] at h
    exact h
  · exact fun i x y => eqMap S _ _ ((k.maps i).2 x y)
  · exact fun x y => S.turns _ (k.unit x y)
  · exact fun i x y => eqMap S _ _ (k.period i x y)
  · exact fun i x => ⟨S.turns _ (k.normalized i x).1,S.turns _ (k.normalized i x).2⟩
  · exact fun i j x => eqMap S _ _ (k.stable i j x)
  · exact fun i j x => eqMap S _ _ (k.left i j x)
  · exact fun i j x => eqMap S _ _ (k.right i j x)
  · intro i j x y
    have h := S.turns _ (k.fill i j x y)
    simp only [sub,S.add] at h
    exact h
  · intro i j l x
    have h := S.turns _ (k.assoc i j l x)
    simp only [sub,S.add] at h
    exact h

def total (L : Ops M) (c : Modifications M) (i : Nat) := L i 0 1 + c 1 i 0 - c i 1 0
variable {S} {L : Ops M} {c : Modifications M}

theorem difference (h : Weak S F n L c) (i : Nat) :
    total L c (i+1) = total L c i + L 1 (atRow i 0) (atRow i 1) := by
  have x := h.fill i 1 0 1
  have y := h.assoc 1 i 1 0
  rw [Nat.add_comm 1 i,show atRow 1 0 = 1 by rfl] at y
  unfold total
  grind

theorem pairs (h : Weak S F n L c) (i : Nat) :
    total L c (2*(i+1)) = total L c (2*i) + (L 1 0 1 + L 1 1 2) := by
  have rows (j : Nat) (x : K4) (y : K4) :
      L 1 (atRow (2*j) x) (atRow (2*j) y) = L 1 x y := by
    induction j with
    | zero => rfl
    | succ j ih =>
      have k : ∀ x, turn (turn x) = halfTurn x := by decide
      rw [show 2*(j+1)=2*j+1+1 by omega,rowSucc,rowSucc,rowSucc,rowSucc,k,k,
        h.equivariant,ih]
  rw [show 2*(i+1)=2*i+1+1 by omega,difference h,difference h,rows,← show
    atRow (2*i) 1 = atRow (2*i+1) 0 by rfl,← show atRow (2*i) 2 = atRow (2*i+1) 1 by rfl,rows]
  grind

theorem multiples (B : Box 1) (s r : Bool) (h : Weak S (route B s r) n L c)
    (evenN : n % 2 = 0) : n % 8 = 0 := by
  obtain ⟨p,e⟩ := (square B s r).1
  have k := fourSum S (fixedHalf B s r) e (v:=L 1) (h.maps 1)
  rw [(square B s r).2 p e] at k
  have a : L 1 2 3 = L 1 0 1 := h.equivariant 1 0 1
  have b : L 1 3 0 = L 1 1 2 := h.equivariant 1 1 2
  let d := L 1 0 1 + L 1 1 2
  have dd : d+d = S.f 8 := by
    change L 1 0 1 + L 1 1 2 + L 1 2 3 + L 1 3 0 = S.f 8 at k
    unfold d
    grind
  have half := S.half
  have cancel : S.f 8 + S.f 8 = 0 := (S.add 8 8).symm.trans (S.turns _ rfl)
  have z : total L c 0 = 0 := by
    unfold total
    rw [h.unit,(h.normalized 1 0).2,(h.normalized 1 0).1]
    grind
  have four (i : Nat) : total L c (2*(i+4)) = total L c (2*i) := by
    rw [pairs h (i+3),pairs h (i+2),pairs h (i+1),pairs h i]
    unfold d at dd
    grind
  have mod4 (j : Nat) : total L c (2*j) = total L c (2*(j%4)) := by
    induction j using Nat.strongRecOn with
    | ind j ih =>
      by_cases q : j < 4
      · rw [Nat.mod_eq_of_lt q]
      · exact (show total L c (2*j) = total L c (2*(j-4)) by
          simpa only [show j-4+4 = j by omega] using four (j-4)).trans
          (by rw [ih (j-4) (by omega),show (j-4)%4 = j%4 by omega])
  have p0 : total L c (2*(n/2)) = total L c 0 := by
    rw [show 2*(n/2)=0+n by omega]
    unfold total
    rw [h.period,h.right,h.left]
  rw [mod4] at p0
  have e1 : total L c 2 = total L c 0 + d := pairs h 0
  have e2 : total L c 4 = total L c 2 + d := pairs h 1
  have e3 : total L c 6 = total L c 4 + d := pairs h 2
  have cases4 : 2*(n/2%4) = 0 ∨ 2*(n/2%4) = 2 ∨ 2*(n/2%4) = 4 ∨ 2*(n/2%4) = 6 := by omega
  rcases cases4 with j|j|j|j
  · omega
  · rw [j,e1,z,AddCommMonoid.zero_add] at p0
    rw [p0,AddCommMonoid.zero_add] at dd
    exact (half dd.symm).elim
  · rw [j,e2,e1,z,AddCommMonoid.zero_add,dd] at p0
    exact (half p0).elim
  · rw [j,e3,e2,e1,z,AddCommMonoid.zero_add,dd] at p0
    have w : d = S.f 8 := by
      calc
        d = 0 + d := (AddCommMonoid.zero_add _).symm
        _ = (S.f 8 + S.f 8) + d := by rw [cancel]
        _ = S.f 8 := by rw [AddCommMonoid.add_assoc,p0,AddCommMonoid.add_zero]
    rw [w,cancel] at dd
    exact (half dd.symm).elim

theorem universal (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool) (n : Nat) :
    ExistsAction S (route B s r) n ↔ 0 < n ∧ n%2 = 0 ∧ (t = 0 ∨ n%8 = 0) := by
  constructor
  · rintro ⟨a,b,L,c,h⟩
    refine ⟨a,b,?_⟩
    by_cases z : t = 0
    · exact Or.inl z
    have q : t = 1 := by omega
    subst t
    exact Or.inr (multiples B s r h b)
  · rintro ⟨a,b,k⟩
    obtain ⟨p,e,v⟩ := (spectrum B s r (4*(t.val : Int))).mpr (Or.inl rfl)
    apply liftAction S (p:=p)
    rw [exactOrder B s r e,v]
    unfold order
    split <;> try split
    all_goals omega

end Cross.Phases
#print axioms Cross.Phases.eqMap
#print axioms Cross.Phases.liftAction
#print axioms Cross.Phases.difference
#print axioms Cross.Phases.pairs
#print axioms Cross.Phases.multiples
#print axioms Cross.Phases.universal
