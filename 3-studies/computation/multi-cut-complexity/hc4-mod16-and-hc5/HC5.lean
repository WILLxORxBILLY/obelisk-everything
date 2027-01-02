import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring
open Finset
open scoped Classical
namespace HC5
abbrev K := ZMod 2
variable {T : Type} [AddCommGroup T] [Fintype T]
variable {I : Type} [Fintype I]
noncomputable section

def polar (f : T → K) (x y : T) := f (x+y) - f x - f y + f 0

/-- Counting polar rows avoids any rank library. -/
theorem polarBound (f : T → K) (a b : I → T →+ K)
    (c d : I → K) (l : T →+ K) (e : K)
    (form : ∀ x, f x = l x + e + ∑ i, (a i x + c i)*(b i x + d i)) :
    (univ.image (polar f)).card ≤ 4 ^ Fintype.card I := by
  let read (x : T) (i : I) := (a i x,b i x)
  let dec (v : I → K × K) (y : T) := ∑ i, ((v i).1 * b i y + (v i).2 * a i y)
  have eq (x : T) : polar f x = dec (read x) := by
    funext y
    simp only [polar, form, map_add, map_zero, dec, read]
    rw [show ∀ p q r s A B C D : K, p+A-(q+B)-(r+C)+(s+D) =
      (p-q-r+s)+(A-B-C+D) from by intros; ring]
    rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
    have z : l x + l y + e - (l x + e) - (l y + e) + (0 + e) = 0 := by ring
    rw [z,zero_add]
    exact sum_congr rfl fun _ _ => by ring
  have sub : univ.image (polar f) ⊆ univ.image dec := by
    intro t ht
    obtain ⟨x,_,rfl⟩ := mem_image.mp ht
    exact mem_image.mpr ⟨read x,mem_univ _,(eq x).symm⟩
  refine (card_le_card sub).trans (card_image_le.trans ?_)
  simp [Fintype.card_prod,ZMod.card]


/-- A translation supported on units. The nonunit term is invariant,
and the remainder outside the displayed products has affine difference. -/
theorem directional (Q G : T → K) (a b l : I → T →+ K)
    (c d : I → K) (h : T)
    (fixedG : ∀ x, G (x+h) = G x)
    (fixedL : ∀ i, l i h = 0)
    (r : T →+ K) (e : K) (aff : ∀ x, Q (x+h)-Q x = r x + e) :
    let H := fun x => Q x + G x + ∑ i, (a i x+c i)*(b i x+d i)*l i x
    let S := univ.filter fun i => ¬ (a i h,b i h) = (0,0)
    (univ.image (polar fun x => H (x+h)-H x)).card ≤ 4^S.card := by
  intro H S
  let m (i : I) : T →+ K := {
    toFun := fun x => b i h * a i x + a i h * b i x
    map_zero' := by simp
    map_add' := by intros; simp only [map_add]; ring }
  let n (i : I) := b i h * c i + a i h * d i + a i h * b i h
  rw [← Fintype.card_coe S]
  refine polarBound _ (fun i : ↥S => m i) (fun i => l i) (fun i => n i)
    (fun _ => 0) r e ?_
  intro x
  have su : (∑ i : ↥S, (m i x+n i)*(l i x+0)) =
      ∑ i, (m i x+n i)*(l i x+0) := by
    rw [show (∑ i : ↥S, (m i x+n i)*(l i x+0)) =
        ∑ i ∈ S, (m i x+n i)*(l i x+0) from
          sum_attach S (fun i => (m i x+n i)*(l i x+0))]
    apply sum_subset (subset_univ S)
    intro i _ hi
    simp [S] at hi
    simp [m,n,hi.1,hi.2]
  rw [su,← aff]
  unfold H
  rw [fixedG,add_sub_add_comm,add_sub_add_right_eq_sub,← sum_sub_distrib]
  congr 1
  apply sum_congr rfl
  intro i _
  simp only [map_add,fixedL,m,n,AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  ring

/-- Enough zeroes in the direction code follow from injecting its polar rows. -/
theorem costBound {j w : ℕ} (size : 4^j ≤ 4^w) : j ≤ w :=
  (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 4)).mp size

/-- Fibres of the restriction map are translates of the zero fibre. -/
theorem fibre {V : Type} [AddCommGroup V] [Fintype V] (f : T →+ V) :
    Fintype.card T ≤ Fintype.card V * (univ.filter fun x => f x = 0).card := by
  let g (y : V) := if h : ∃ x, f x = y then Classical.choose h else (0:T)
  have hg (x : T) : f (g (f x)) = f x := by
    unfold g
    rw [dite_eq_left (show ∃ z, f z = f x from ⟨x,rfl⟩)]
    exact Classical.choose_spec (show ∃ z, f z = f x from ⟨x,rfl⟩)
  let S := univ.filter fun x => f x = 0
  let enc (x : T) : V × ↥S := (f x,⟨x - g (f x),by simp [S,map_sub,hg]⟩)
  have inj : Function.Injective enc := by
    intro x y h
    have a : f x = f y := congrArg Prod.fst h
    have b : x - g (f x) = y - g (f y) := congrArg (fun p => p.2.val) h
    rw [a] at b
    simpa only [sub_add_cancel] using congrArg (fun t => t + g (f y)) b
  simpa only [Fintype.card_prod,Fintype.card_coe,S] using Fintype.card_le_of_injective enc inj

/-- k omitted coordinates. A cost j needs at least j nonzero pairs. -/
theorem shorten (a : I → T →+ K × K) (cost : T → ℕ)
    (bound : ∀ x, cost x ≤ (univ.filter fun i => ¬ a i x = 0).card) (k : ℕ) :
    (Fintype.card I).choose k * (Fintype.card T - 4^k) ≤
      4^k * ∑ x ∈ univ.erase (0:T), (Fintype.card I - cost x).choose k := by
  let X := univ.erase (0:T)
  let S := univ.powersetCard k (α:=I)
  let Z (x : T) := univ.filter fun i => a i x = 0
  let p (s : Finset I) (x : T) : ℕ := if s ⊆ Z x then 1 else 0
  have low (s : Finset I) (hs : s ∈ S) :
      Fintype.card T - 4^k ≤ 4^k * ∑ x ∈ X, p s x := by
    let f : T →+ (↥s → K × K) := {
      toFun := fun x i => a i x
      map_zero' := by ext <;> simp
      map_add' := by intros; funext i; simp }
    have eq (x : T) : f x = 0 ↔ s ⊆ Z x := by
      simp [f,funext_iff,Z,Finset.subset_iff]
    have t := fibre f
    have fc : Fintype.card (↥s → K × K) = 4^k := by
      simp [Fintype.card_prod,ZMod.card,(mem_powersetCard.mp hs).2]
    rw [fc] at t
    simp only [eq] at t
    have sm : (∑ x, p s x) = (∑ x ∈ X, p s x) + 1 := by
      rw [← show p s 0 = 1 from ite_eq_left (by simp [Z,Finset.subset_iff])]
      exact (sum_erase_add _ _ (mem_univ _)).symm
    have se : (∑ x, p s x) = (univ.filter fun x => s ⊆ Z x).card := by simp [p]
    rw [← se,sm,mul_add,mul_one] at t
    omega
  have high (x : T) : (∑ s ∈ S, p s x) ≤ (Fintype.card I - cost x).choose k := by
    have eq : S.filter (fun s => s ⊆ Z x) = (Z x).powersetCard k := by
      ext; simp [S,mem_powersetCard,and_comm]
    simp only [p,sum_boole,Nat.cast_id,eq,card_powersetCard]
    apply Nat.choose_le_choose
    have q := card_filter_add_card_filter_not (s:=univ) (fun i => a i x = 0)
    rw [card_univ] at q
    unfold Z
    have r := bound x
    omega
  have h := sum_le_sum low
  rw [sum_const,smul_eq_mul,← mul_sum,sum_comm] at h
  have sc : S.card = (Fintype.card I).choose k := by simp [S]
  rw [sc] at h
  exact h.trans (Nat.mul_le_mul_left _ (sum_le_sum fun x _ => high x))

def weight (u k j : ℕ) := if j ≤ u then (u-j).choose k else 0
def available (u k : ℕ) := 35*weight u k 3 + weight u k 4 + 27*weight u k 5 +
  600*weight u k 6 + 7320*weight u k 7 + 8400*weight u k 8
def omitted (u : ℕ) := if u=0 then 0 else if u≤2 then 1 else if u≤4 then 2
  else if u≤7 then 3 else 4
theorem allEleven (u : ℕ) (h : u ≤ 10) :
    4^omitted u * available u (omitted u) <
    u.choose (omitted u) * (2^(u+2) - 4^omitted u) := by
  interval_cases u <;> decide +kernel

theorem obstruction (a : I → T →+ K × K) (cost : T → ℕ)
    (bound : ∀ x, cost x ≤ (univ.filter fun i => ¬ a i x = 0).card)
    (hu : Fintype.card I ≤ 10)
    (size : 2^(Fintype.card I+2) ≤ Fintype.card T)
    (hist : ∀ k, (∑ x ∈ univ.erase (0:T), (Fintype.card I - cost x).choose k)
      ≤ available (Fintype.card I) k) : False := by
  let k := omitted (Fintype.card I)
  have q := shorten a cost bound k
  exact (Nat.not_le_of_lt (allEleven _ hu))
    ((Nat.mul_le_mul_left _ (Nat.sub_le_sub_right size _)).trans
      (q.trans (Nat.mul_le_mul_left _ (hist k))))
/-- The target rank populations can bound the sum without knowing
which directions actually occur in the projection kernel. -/
theorem population (u k : ℕ) (cost : T → ℕ)
    (lim : ∀ x, cost x ≤ u)
    (N : ℕ → ℕ) (L : Finset ℕ)
    (cover : ∀ x ≠ 0, cost x ∈ L)
    (counts : ∀ j ∈ L, ((univ.erase (0:T)).filter fun x => cost x = j).card ≤ N j) :
    (∑ x ∈ univ.erase (0:T), (u - cost x).choose k) ≤
      ∑ j ∈ L, N j * weight u k j := by
  let X := univ.erase (0:T)
  have eq (x : T) (hx : x ∈ X) :
      (u-cost x).choose k = ∑ j ∈ L, if cost x = j then weight u k j else 0 := by
    simp [cover x (mem_erase.mp hx).1,weight,lim x]
  rw [sum_congr (s₁:=X) rfl eq,sum_comm]
  apply sum_le_sum
  intro j hj
  rw [← sum_filter,sum_const,smul_eq_mul]
  exact Nat.mul_le_mul_right _ (counts j hj)

def bins : Finset ℕ := {3,4,5,6,7,8}
def pop : ℕ → ℕ
  | 3 => 35
  | 4 => 1
  | 5 => 27
  | 6 => 600
  | 7 => 7320
  | 8 => 8400
  | _ => 0

theorem fromCounts (a : I → T →+ K × K) (cost : T → ℕ)
    (bound : ∀ x, cost x ≤ (univ.filter fun i => ¬ a i x = 0).card)
    (hu : Fintype.card I ≤ 10)
    (size : 2^(Fintype.card I+2) ≤ Fintype.card T)
    (cover : ∀ x ≠ 0, cost x ∈ bins)
    (counts : ∀ j ∈ bins, ((univ.erase (0:T)).filter fun x => cost x = j).card ≤ pop j) :
    False := by
  apply obstruction a cost bound hu size
  intro k
  have lim (x : T) : cost x ≤ Fintype.card I :=
    (bound x).trans (card_le_univ _)
  have h := population _ k cost lim pop bins cover counts
  simp [bins,pop] at h
  unfold available
  exact h.trans (le_of_eq (by ring))


/-- In a unit pair the translated block tests are A+u and B+v.
The two cross terms A*u' and B*v' from the single omissions remove
the cubic parts, leaving only the affine product and constant shifts. -/
theorem pairCarry (A B u v c d : K) :
    A*B + (A+u)*(B+v) + A*(v+c) + B*(u+d) = u*v+A*c+B*d := by
  have e (x : K) : x+x=0 := CharTwo.add_self_eq_zero _
  calc
    _ = (A*B+A*B)+(A*v+A*v)+(B*u+B*u)+(u*v+A*c+B*d) := by ring
    _ = _ := by rw [e (A*B),e (A*v),e (B*u)]; simp

/-- T is the frequency space. J ranges over directions mapping only
to unit blocks. The assumptions explicitly expose the spectral interface. -/
theorem joined {J : Type} [AddCommGroup J] [Fintype J]
    (embed : J →+ T) (Q G : T → K) (a b l : I → T →+ K)
    (c d : I → K) (H : T → K)
    (form : ∀ x, H x = Q x + G x + ∑ i, (a i x+c i)*(b i x+d i)*l i x)
    (fixedG : ∀ h x, G (x+embed h) = G x)
    (fixedL : ∀ h i, l i (embed h) = 0)
    (aff : ∀ h, ∃ (r : T →+ K) (e : K), ∀ x, Q (x+embed h)-Q x = r x + e)
    (hu : Fintype.card I ≤ 10)
    (size : 2^(Fintype.card I+2) ≤ Fintype.card J)
    (cost : J → ℕ)
    (rows : ∀ h, 4^cost h ≤ (univ.image (polar fun x => H (x+embed h) - H x)).card)
    (cover : ∀ x ≠ 0, cost x ∈ bins)
    (counts : ∀ j ∈ bins, ((univ.erase (0:J)).filter fun x => cost x = j).card ≤ pop j) :
    False := by
  let v (i : I) : J →+ K × K := (a i |>.comp embed).prod (b i |>.comp embed)
  refine fromCounts v cost ?_ hu size cover counts
  intro h
  obtain ⟨r,e,he⟩ := aff h
  have lb := rows h
  rw [funext form] at lb
  exact costBound (lb.trans (directional Q G a b l c d (embed h)
    (fixedG h) (fixedL h) r e he))

end
#print axioms pairCarry
#print axioms joined
#print axioms population
#print axioms fromCounts
#print axioms polarBound
#print axioms directional
#print axioms costBound
#print axioms fibre
#print axioms shorten
#print axioms allEleven
#print axioms obstruction
end HC5
