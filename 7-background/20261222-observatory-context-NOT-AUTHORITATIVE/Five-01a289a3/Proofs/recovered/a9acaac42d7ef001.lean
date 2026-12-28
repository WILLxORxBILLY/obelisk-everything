import Cancellation
namespace Bilateral
open Recursive Recursive.Term Complement Coding Cancellation
abbrev I := Fin 4
abbrev T := Term I
abbrev World := Bool × T
def K (i j : I) := i != j
def internal := pair K
def cross (mode : Bool) (x y : T) :=
  xor (internal x y) (mode || (grade x && grade y))
def compareAt (mode : Bool) (x y : World) :=
  if x.1 = y.1 then internal x.2 y.2 else cross mode x.2 y.2
def profile (m : Bool) (x : World) := compareAt m x

theorem ks : Sym K := by unfold Sym K; decide
theorem kd : Diag K := by unfold Diag K; decide
theorem foundation (m : Bool) : Sym (compareAt m) ∧ Diag (compareAt m) ∧
    (∀ s t i j, compareAt m (s,atom i) (t,atom j) = xor (K i j) (xor s t)) ∧
    compareAt m (false,atom 0) (true,atom 0) = true := by
  refine ⟨?_,?_,?_,?_⟩
  · rintro ⟨s,x⟩ ⟨t,y⟩
    have k := symmetric ks x y
    cases s <;> cases t <;> simp [compareAt,cross,internal,k,Bool.and_comm]
  · rintro ⟨s,x⟩
    simpa [compareAt,internal] using alternating ks kd x
  · intro s t i j
    cases m <;> cases s <;> cases t <;> simp [compareAt,cross,internal,base,grade,Recursive.read]
  · cases m <;> rfl

theorem across (m : Bool) (x y z : T) :
    cross m (diff x y) z = gate m (cross m x z) (cross m y z) ∧
    cross m z (diff x y) = gate m (cross m z x) (cross m z y) := by
  have law : ∀ a b p q r d : Bool,
      xor (xor a b) (d || (xor p q && r)) =
      gate d (xor a (d || (p && r))) (xor b (d || (q && r))) := by decide
  unfold cross internal
  rw [left,right]
  constructor
  · exact law _ _ (grade x) (grade y) (grade z) m
  · simp only [Bool.and_comm (grade z)]
    exact law _ _ (grade x) (grade y) (grade z) m

-- Two legal triangle restrictions, one matched probe and one missing the triangle.
def Fits (g : Gate) :=
  (∃ q, Seed q ∧ Law q g) ∧
  (∃ q, q Substitution.a = false ∧ q Substitution.b = false ∧
    q Substitution.c = false ∧ Law q g)

theorem modes (g : Gate) (f : Fits g) : g = gate false ∨ g = gate true := by
  obtain ⟨⟨q,h,l⟩,⟨u,i,j,k,v⟩⟩ := f
  rcases gate_constraint q g h l with e|⟨d,r,s⟩
  · left; rw [e]; funext x y; cases x <;> cases y <;> rfl
  right
  open Substitution in
    have w := v ac bc (by unfold legal; decide)
    change u ab = g (u ac) (u bc) at w
    rw [ab,ac,bc,v _ _ (by unfold legal; decide),v _ _ (by unfold legal; decide),
      v _ _ (by unfold legal; decide),i,j,k,d] at w
    funext x y
    cases x <;> cases y
    · exact d
    · exact r
    · exact s
    · exact w.symm

-- On a disjoint 2 by 2 block all four cross answers are negative.
theorem interchange (g h : Gate) (l : Fits g) (r : Fits h)
    (square : g (h false false) (h false false) = h (g false false) (g false false)) :
    ∃ m, g = gate m ∧ h = gate m := by
  rcases modes g l with rfl|rfl <;> rcases modes h r with rfl|rfl
  · exact ⟨false,rfl,rfl⟩
  · contradiction
  · contradiction
  · exact ⟨true,rfl,rfl⟩

def a : T := atom 0
def b : T := atom 1
def c : T := atom 2
def ab : T := diff a b
def panel (m : Bool) (x : World) :=
  (profile m x (false,a),profile m x (false,b),profile m x (false,ab))
def checksum (p : Bool × Bool × Bool) := xor p.1 (xor p.2.1 p.2.2)

theorem origin (m : Bool) (x : World) : checksum (panel m x) = (m && x.1) := by
  rcases x with ⟨s,t⟩
  cases s
  · change xor (pair K t a) (xor (pair K t b) (pair K t (diff a b))) = _
    rw [right]; cases pair K t a <;> cases pair K t b <;> cases m <;> rfl
  · change xor (cross m t a) (xor (cross m t b) (cross m t (diff a b))) = _
    rw [(across m a b t).2]
    cases m <;> cases cross _ t a <;> cases cross _ t b <;> rfl

def old (m : Bool) (x : World) := fun s i => profile m x (s,atom i)
def side (x : World) := x.1
def cd : T := diff c (atom 3)

theorem shared : profile false (false,ab) = profile false (true,ab) := by
  funext y
  rcases y with ⟨s,t⟩
  have e : grade ab = false := rfl
  cases s <;> simp [profile,compareAt,cross,e]

theorem original_failure (m : Bool) : ¬ Decodes (old m) side := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  cases m
  · have k := h (false,ab) (true,ab) (by unfold old; rw [shared])
    contradiction
  · have e : old true (false,ab) = old true (true,cd) := by
      funext s i
      have k : ∀ s i, old true (false,ab) s i = old true (true,cd) s i := by decide
      exact k s i
    have k := h _ _ e
    contradiction

theorem one_more (m : Bool) :
    Decodes (fun x => (old m x,profile m x (false,ab))) side ↔ m = true := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    cases m
    · have k := h (false,ab) (true,ab) (by unfold old; rw [shared])
      contradiction
    · rfl
  rintro rfl x y e
  have k : panel true x = panel true y :=
    Prod.ext (congrFun (congrFun (congrArg Prod.fst e) false) 0)
      (Prod.ext (congrFun (congrFun (congrArg Prod.fst e) false) 1) (show profile true x (false,ab) = profile true y (false,ab) from congrArg Prod.snd e))
  have u := congrArg checksum k
  rw [origin,origin] at u
  simpa [side] using u

theorem separation (m : Bool) : Decodes (profile m) side ↔ m = true := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    cases m
    · have k := h _ _ shared
      contradiction
    · rfl
  rintro rfl x y e
  have k : panel true x = panel true y := by unfold panel; rw [e]
  have u := congrArg checksum k
  rw [origin,origin] at u
  simpa [side] using u

abbrev U := Term (Fin 3)
def embed : U → T
 | atom i => atom i.castSucc
 | diff x y => diff (embed x) (embed y)
def tri (m : Bool) (x : U) := fun (s : Bool) (y : U) =>
    profile m (false,embed x) (s,embed y)

theorem missing (x : U) : internal (embed x) (atom 3) = grade x ∧
    grade (embed x) = grade x := by
  induction x with
  | atom i =>
    have k : ∀ j : Fin 3, j=0 ∨ j=1 ∨ j=2 := by decide
    rcases k i with rfl|rfl|rfl <;> exact ⟨rfl,rfl⟩
  | diff x y i j =>
    change xor (internal (embed x) (atom 3)) (internal (embed y) (atom 3)) =
      xor (grade x) (grade y) ∧ xor (grade (embed x)) (grade (embed y)) = _
    rw [i.1,j.1,i.2,j.2]
    exact ⟨rfl,rfl⟩

theorem aligned (m : Bool) : Decodes (tri m) grade ↔ m = false := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    cases m
    · rfl
    · have same (y : U) : internal c (embed y) = internal ab (embed y) := by
        induction y with
        | atom i =>
          have k : ∀ j : Fin 3, j=0 ∨ j=1 ∨ j=2 := by decide
          rcases k i with rfl|rfl|rfl <;> rfl
        | diff x y i j =>
          unfold internal at *
          rw [embed,right,right,i,j]
      have e : tri true (atom 2) = tri true (diff (atom 0) (atom 1)) := by
        funext s y
        change compareAt true (false,c) (s,embed y) = compareAt true (false,ab) (s,embed y)
        cases s <;> simp [compareAt,cross,same]
      have k := h _ _ e
      contradiction
  rintro rfl x y e
  have law (t : U) : xor (tri false t false (atom 2)) (tri false t true (atom 2)) = grade t := by
    change xor (internal (embed t) c) (xor (internal (embed t) c) (grade (embed t) && true)) = _
    rw [(missing t).2]
    cases internal (embed t) c <;> cases grade t <;> rfl
  exact (law x).symm.trans (by rw [e,law])

theorem unpaired :
    Decodes (fun x : U => cross true (embed x) (atom 3)) grade := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  simpa [cross,(missing x).1,(missing y).1] using e

#print axioms foundation
#print axioms across
#print axioms interchange
#print axioms original_failure
#print axioms one_more
#print axioms separation
#print axioms aligned
#print axioms unpaired

-- Right states have representatives among left states, with no gate hypothesis.
def Covered (F : T → T → Bool) := ∀ y, ∃ z,
  (∀ x, F x y = internal x z) ∧ (∀ u, F z u = internal y u)

def four (f : I → Bool) := xor (xor (f 0) (f 1)) (xor (f 2) (f 3))
theorem gradeFour (x : T) :
    four (fun i => internal x (atom i)) = grade x := by
  induction x with
  | atom i =>
    have e : ∀ j : I, four (fun k => internal (atom j) (atom k)) = grade (atom j) := by decide
    exact e i
  | diff x y h k =>
    have law : ∀ a b c d e f g h : Bool,
        xor (xor (xor a e) (xor b f)) (xor (xor c g) (xor d h)) =
        xor (xor (xor a b) (xor c d)) (xor (xor e f) (xor g h)) := by decide
    change _ = xor (grade x) (grade y)
    rw [← h,← k]
    exact law (internal x a) (internal x b) (internal x c) (internal x (atom 3))
      (internal y a) (internal y b) (internal y c) (internal y (atom 3))

theorem rigidity (F : T → T → Bool)
    (baseF : ∀ i j, F (atom i) (atom j) = !(K i j)) (cover : Covered F) :
    F = cross false := by
  have linear (x y t : T) : F (diff x y) t = xor (F x t) (F y t) := by
    obtain ⟨z,h,_⟩ := cover t
    rw [h,h,h]; rfl
  have orig (x : T) (i : I) : F x (atom i) = xor (internal x (atom i)) (grade x) := by
    induction x with
    | atom j => rw [baseF]; change _ = xor (K j i) true; simp
    | diff x y h k =>
      rw [linear,h,k]
      change _ = xor (xor (internal x (atom i)) (internal y (atom i))) (xor (grade x) (grade y))
      cases internal x (atom i) <;> cases internal y (atom i) <;>
        cases grade x <;> cases grade y <;> rfl
  funext x y
  obtain ⟨z,p,q⟩ := cover y
  have v (i : I) : xor (internal z (atom i)) (grade z) = internal y (atom i) :=
    (orig z i).symm.trans (q _)
  have eq : grade z = grade y := by
    rw [← gradeFour y]
    have law : ∀ a b c d k : Bool,
        xor (xor (xor a k) (xor b k)) (xor (xor c k) (xor d k)) =
        xor (xor a b) (xor c d) := by decide
    simp only [four]
    rw [← v,← v,← v,← v,law]
    exact (gradeFour z).symm
  induction x with
  | atom i =>
    rw [p]
    unfold cross internal
    rw [symmetric ks _ z,symmetric ks _ y]
    change _ = xor (internal y (atom i)) (grade y)
    rw [← v,eq]; simp [internal]
  | diff x y' h k =>
    rw [linear,h,k,(across false x y' y).1]
    simp [gate,enc]

#print axioms rigidity

def allFour := diff ab cd
theorem all_row (x : T) : internal allFour x = grade x := by
  induction x with
  | atom i =>
    have k : ∀ j : I, internal allFour (atom j) = true := by decide
    exact k i
  | diff x y h k =>
    unfold internal at *
    rw [right,h,k]; rfl

def switchSide (y : T) := if grade y then diff y allFour else y
theorem cover_xor : Covered (cross false) := by
  intro y
  refine ⟨switchSide y,?_,?_⟩
  · intro x
    unfold switchSide cross internal
    have v : pair K x allFour = grade x := (symmetric ks _ _).trans (all_row x)
    cases e : grade y <;> simp [right,v]
  · intro u
    have k : grade (diff y allFour) = grade y := by
      change xor (grade y) false = grade y
      simp
    have v : pair K allFour u = grade u := all_row u
    unfold switchSide cross internal
    cases e : grade y <;> simp [e,left,k,v]

theorem coverage_iff (F : T → T → Bool)
    (baseF : ∀ i j, F (atom i) (atom j) = !(K i j)) :
    Covered F ↔ F = cross false := by
  exact ⟨rigidity F baseF,fun h => h.symm ▸ cover_xor⟩
#print axioms coverage_iff
end Bilateral
