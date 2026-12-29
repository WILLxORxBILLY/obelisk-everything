import Visibility
open Preservation ObeliskDictionary
namespace Price
variable {n : Nat} {ι : Type}
local notation "Z" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile
abbrev Wire (n : Nat) := P n → Bool
variable {L K V : List (P n)} {a b : Wire n} {d : P n}

structure Sub (L : List (P n)) : Prop where
  nd : L.Nodup
  zero : Z ∈ L
  add : ∀ x ∈ L, ∀ y ∈ L, x +ₒ y ∈ L

def Flat (L : List (P n)) (a : Wire n) :=
  ∀ x ∈ L, ∀ y ∈ L, a (x +ₒ y) = ((a x ^^ a y) ^^ a Z)
def Dir (V : List (P n)) (a : Wire n) :=
  ∀ x, ∀ y ∈ V, a (x +ₒ y) = ((a x ^^ a y) ^^ a Z)

theorem size_split (f : Wire n) (L : List (P n)) :
    (L.filter f).length + (L.filter (fun i => !(f i))).length = L.length := by
  induction L with
  | nil => rfl
  | cons u l ih => cases h : f u <;> simp [h] <;> omega

theorem translate (f : P n → P n) (inj : Function.Injective f)
    (h : L.Nodup) : (L.map f).Nodup :=
  List.pairwise_map.mpr (List.Pairwise.imp (fun e q => e (inj q)) h)

theorem half (s : Sub L) (p : Flat L a) :
    ∃ J, Sub J ∧ J ⊆ L ∧ L.length ≤ 2 * J.length ∧
      ∀ z ∈ L, (z ∈ J ↔ a z = a Z) := by
  let f := fun z => a z == a Z
  let J := L.filter f
  have eq (z) : z ∈ J ↔ z ∈ L ∧ a z = a Z := by simp [J,f]
  have j : Sub J := by
    refine ⟨List.filter_sublist.nodup s.nd,(eq _).mpr ⟨s.zero,rfl⟩,?_⟩
    intro x i y l
    obtain ⟨u,h⟩ := (eq _).mp i
    obtain ⟨v,k⟩ := (eq _).mp l
    exact (eq _).mpr ⟨s.add x u y v,by rw [p x u y v,h,k,Bool.xor_self,Bool.false_xor]⟩
  refine ⟨J,j,List.filter_sublist.subset,?_,fun z h => (eq z).trans (and_iff_right h)⟩
  let R := L.filter (fun i => !(f i))
  have count : J.length + R.length = L.length := size_split f L
  by_cases ex : ∃ d, d ∈ R
  · obtain ⟨d,m⟩ := ex
    have neg (i) (u : i ∈ R) : i ∈ L ∧ a i ≠ a Z := by simpa [R,f] using u
    obtain ⟨e,g⟩ := neg d m
    have nd : (R.map (fun i => d +ₒ i)).Nodup := by
      refine translate _ ?_ (List.filter_sublist.nodup s.nd)
      intro a b h
      have t := congrArg (otherProfile d) h
      simpa only [Activity.cancel] using t
    have sub : R.map (fun i => d +ₒ i) ⊆ J := by
      intro y l
      obtain ⟨i,v,rfl⟩ := List.mem_map.mp l
      obtain ⟨b,u⟩ := neg i v
      refine (eq _).mpr ⟨s.add d e i b,?_⟩
      rw [p d e i b]
      revert g u
      cases a i <;> cases a d <;> cases a Z <;> decide
    have bd := nd.length_le_of_subset sub
    rw [List.length_map] at bd
    omega
  · have nil : R = [] := by
      cases t : R with
      | nil => rfl
      | cons a w => exact (ex ⟨a,by rw [t];exact List.mem_cons_self⟩).elim
    rw [nil,List.length_nil] at count
    omega

theorem swapxor (x y z u v w : Bool) :
    (((x ^^ y) ^^ z) ^^ ((u ^^ v) ^^ w)) = (((x ^^ u) ^^ (y ^^ v)) ^^ (z ^^ w)) := by
  revert x y z u v w;decide

theorem flatX (p : Flat L a) (q : Flat L b) : Flat L (fun x => a x ^^ b x) := by
  intro x h y k
  simp only [p _ h _ k,q _ h _ k]
  exact swapxor _ _ _ _ _ _

theorem dirX (p : Dir L a) (q : Dir L b) : Dir L (fun x => a x ^^ b x) := by
  intro x y h
  simp only [p _ _ h,q _ _ h]
  exact swapxor _ _ _ _ _ _


-- For each gate, preserve d while keeping at least half of the slice.
theorem slice (s : Sub L) (m : d ∈ L) (p : Flat L a) (q : Flat L b) :
    ∃ J, Sub J ∧ J ⊆ L ∧ d ∈ J ∧ L.length ≤ 2 * J.length ∧
      Flat J (fun x => a x && b x) := by
  by_cases u : a d = a Z
  · obtain ⟨J,t,k,e,l⟩ := half s p
    refine ⟨J,t,k,(l _ m).mpr u,e,?_⟩
    intro x i y j
    have h (z) (w : z ∈ J) := (l z (k w)).mp w
    simp only [h _ (t.add x i y j),h _ i,h _ j,q x (k i) y (k j)]
    cases a Z <;> simp
  by_cases v : b d = b Z
  · obtain ⟨J,t,k,e,l⟩ := half s q
    refine ⟨J,t,k,(l _ m).mpr v,e,?_⟩
    intro x i y j
    have h (z) (w : z ∈ J) := (l z (k w)).mp w
    simp only [h _ (t.add x i y j),h _ i,h _ j,p x (k i) y (k j)]
    cases b Z <;> simp
  obtain ⟨J,t,k,e,l⟩ := half s (flatX p q)
  have both : (a d ^^ b d) = (a Z ^^ b Z) := by
    revert u v;cases a d <;> cases a Z <;> cases b d <;> cases b Z <;> decide
  refine ⟨J,t,k,(l _ m).mpr both,e,?_⟩
  intro x i y j
  have hx := (l x (k i)).mp i
  have hy := (l y (k j)).mp j
  simp only [p x (k i) y (k j),q x (k i) y (k j)]
  revert hx hy
  cases a x <;> cases b x <;> cases a y <;> cases b y <;> cases a Z <;> cases b Z <;> decide

end Price
#print axioms Price.size_split
#print axioms Price.translate
#print axioms Price.half
#print axioms Price.swapxor
#print axioms Price.flatX
#print axioms Price.dirX
#print axioms Price.slice
