import Turns
import Distance
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance
namespace Geometry
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D

-- All equalities of meaning below concern comparison rows. The input
-- table can be degenerate. No complement or choice of basis is required.
def Keeps (U : P n → P n) := ∀ x y, B (U x) (U y) = B x y
def Same (U V : P n → P n) := ∀ x, Row D (U x) (V x)
def PositiveChange (U : P n → P n) :=
  ∀ x, B x (U x) = false → Row D (U x) x
def delta (U : P n → P n) (x : P n) := x +ₒ U x

theorem all_profiles (n : Nat) : ∃ xs : List (P n), ∀ x, x ∈ xs := by
  induction n with
  | zero =>
    refine ⟨[fun _ => false],fun x => List.mem_singleton.mpr ?_⟩
    funext i; exact Fin.elim0 i
  | succ n ih =>
    obtain ⟨xs,h⟩ := ih
    let add (b : Bool) (x : P n) : P (n+1) := Fin.cases b x
    refine ⟨xs.map (add false) ++ xs.map (add true),fun y => ?_⟩
    let x : P n := fun i => y i.succ
    have e : add (y 0) x = y := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i <;> rfl
    rw [List.mem_append]
    cases j : y 0 with
    | false => exact Or.inl (List.mem_map.mpr ⟨x,h x,by rwa [j] at e⟩)
    | true => exact Or.inr (List.mem_map.mpr ⟨x,h x,by rwa [j] at e⟩)

variable {U : P n → P n}
theorem reflects (k : Keeps D U) {x y} (h : Row D (U x) (U y)) : Row D x y := by
  intro r
  rw [← k,← k r y,h (U r)]

-- A finite orbit must repeat. Reflection rules out a missing predecessor.
theorem onto (k : Keeps D U) (x : P n) : ∃ y, Row D x (U y) := by
  apply Classical.byContradiction
  intro hole
  have grow (m : Nat) :
      ∃ l : List (P n), l.length = m ∧ l.Pairwise (fun a b => ¬ Row D a b) := by
    induction m with
    | zero => exact ⟨[],rfl,by simp⟩
    | succ m ih =>
      obtain ⟨t,s,e⟩ := ih
      refine ⟨x :: t.map U,by simp [s],List.pairwise_cons.mpr ⟨?_,?_⟩⟩
      · intro a i
        obtain ⟨b,_,eq⟩ := List.mem_map.mp i
        exact fun q => hole ⟨b,eq.symm ▸ q⟩
      · exact e.map U (fun _ _ ne same => ne (reflects D k same))
  obtain ⟨xs,f⟩ := all_profiles n
  obtain ⟨l,m,h⟩ := grow (xs.length+1)
  have u : l.Nodup := List.nodup_iff_pairwise_ne.mpr
    (h.imp (fun {a b} ne eq => ne (fun r => by rw [eq])))
  have := u.length_le_of_subset (show l ⊆ xs from fun {a} _ => f a)
  omega

include sym
theorem side {u v} (e : Row D u v) (r) : B u r = B v r := by
  rw [pairD_symm D sym u r,pairD_symm D sym v r,e r]

theorem ext (k : Keeps D U) {v w} (h : ∀ z, B (U z) v = B (U z) w) : Row D v w := by
  intro r
  obtain ⟨z,q⟩ := onto D k r
  rw [side D sym q,side D sym q,h]

theorem respects (k : Keeps D U) {x y} (h : Row D x y) : Row D (U x) (U y) :=
  ext D sym k (fun z => by rw [k,k,h])

theorem linear (k : Keeps D U) (x y) :
    Row D (U (x +ₒ y)) (U x +ₒ U y) :=
  ext D sym k (fun z => by rw [k,Routing.addR,Routing.addR,k,k])

theorem delta_add (k : Keeps D U) (x y) :
    Row D (delta U (x +ₒ y)) (delta U x +ₒ delta U y) := by
  intro r
  unfold delta
  rw [Routing.addR,linear D sym k x y r]
  simp only [Routing.addR]
  cases B r x <;> cases B r y <;> cases B r (U x) <;> cases B r (U y) <;> rfl

omit sym in
theorem transport (k : Keeps D U) (x y) :
    B (delta U x) y = B (U x) (delta U y) := by
  unfold delta
  rw [Routing.add,Routing.addR,k,Bool.xor_comm]

theorem polar (k : Keeps D U) (x y) :
    B (delta U x) (delta U y) =
      xor (B (x +ₒ y) (U (x +ₒ y))) (xor (B x (U x)) (B y (U y))) := by
  rw [linear D sym k x y (x +ₒ y)]
  unfold delta
  simp only [Routing.add,Routing.addR]
  rw [k x y]
  rw [pairD_symm D sym (U x) y]
  cases B x y <;> cases B x (U x) <;> cases B y (U y) <;>
    cases B x (U y) <;> cases B y (U x) <;> rfl

include diag
theorem hit_delta (x) : B (delta U x) x = B x (U x) := by
  rw [delta,Routing.add,pairD_self D sym diag,pairD_symm D sym (U x) x,Bool.false_xor]

omit diag in
theorem equal_delta (k : Keeps D U) (h : PositiveChange D U)
    {x y} (e : B x (U x) = true) (g : B y (U y) = true)
    (s : B (delta U x) (delta U y) = false) :
    Row D (delta U x) (delta U y) := by
  rw [polar D sym k,e,g] at s
  have q : B (x +ₒ y) (U (x +ₒ y)) = false := by simpa using s
  intro r
  have a := delta_add D sym k x y r
  rw [delta,Routing.addR,h _ q,Routing.addR,Bool.xor_self] at a
  rw [Routing.addR] at a
  cases u : B r (delta U x) <;> cases v : B r (delta U y) <;> simp [u,v] at a ⊢

omit sym diag in
theorem still (k : Keeps D U) (h : PositiveChange D U) {z}
    (s : B z (U z) = false) (x) : B (delta U x) z = false := by
  rw [transport D k,delta,Routing.addR,h z s,Bool.xor_self]

end Geometry
#print axioms Geometry.all_profiles
#print axioms Geometry.reflects
#print axioms Geometry.onto
#print axioms Geometry.side
#print axioms Geometry.ext
#print axioms Geometry.respects
#print axioms Geometry.linear
#print axioms Geometry.delta_add
#print axioms Geometry.transport
#print axioms Geometry.polar
#print axioms Geometry.hit_delta
#print axioms Geometry.equal_delta
#print axioms Geometry.still
