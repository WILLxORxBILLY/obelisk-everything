import Action
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! Report 26. Pulling observable functions back through a total turn.
Every comparison, bank and weight is explicit. -/
set_option autoImplicit false
namespace ActionTriangle
open ObservableAction Finset

/-- F8 in bit convention. No nondegeneracy is needed for the observation results. -/
structure Pairing (V : Type*) [AddCommGroup V] where
  B : V → V → Bool
  symm : ∀ u x, B u x = B x u
  add : ∀ u v x, B (u+v) x = (B u x ^^ B v x)
  silent : ∀ u, B u u = false
  twice : ∀ u : V, u+u = 0

namespace Pairing
variable {V : Type*} [AddCommGroup V] (P : Pairing V)

/-- Total F18. -/
def turn (a x : V) := if P.B a x then x+a else x

theorem zero (x : V) : P.B 0 x = false := by
  rw [← P.twice x, P.add, P.silent]
  rfl

theorem pull (u a x : V) :
    P.B u (P.turn a x) = (P.B u x ^^ (P.B u a && P.B a x)) := by
  unfold turn
  cases h : P.B a x
  · simp
  · simp only [ite_true, Bool.and_true]
    rw [P.symm, P.add, P.symm x, P.symm a]

theorem involution (a : V) : Function.Involutive (P.turn a) := by
  intro x
  have h : P.B a (P.turn a x) = P.B a x := by rw [P.pull, P.silent]; simp
  change (if P.B a (P.turn a x) then P.turn a x + a else P.turn a x) = x
  rw [h]
  cases e : P.B a x <;> simp [turn,e,add_assoc,P.twice]

theorem hit_sign (u a x : V) (h : P.B u a = true) :
    sign (P.B u (P.turn a x)) = sign (P.B u x) * sign (P.B a x) := by
  rw [P.pull,h]
  cases P.B u x <;> cases P.B a x <;> simp [sign]

/-- Adjoin only named actors that hit a retained comparison, closing under sums. -/
inductive Need (seed bank : V → Prop) : V → Prop
  | kept {u} : seed u → Need seed bank u
  | origin : Need seed bank 0
  | fuse {u v} : Need seed bank u → Need seed bank v → Need seed bank (u+v)
  | hit {a u} : bank a → Need seed bank u → P.B u a = true → Need seed bank a

def Same (S : V → Prop) (x y : V) := ∀ u, S u → P.B u x = P.B u y

def run (bank : V → Prop) (x : V) : List {a // bank a} → V
  | [] => x
  | a :: w => run bank (P.turn a.val x) w

theorem step (seed bank : V → Prop) (a : V) (ha : bank a) (x y : V)
    (same : P.Same (P.Need seed bank) x y) :
    P.Same (P.Need seed bank) (P.turn a x) (P.turn a y) := by
  intro u hu
  rw [P.pull,P.pull,same u hu]
  cases h : P.B u a
  · simp
  · rw [same a (.hit ha hu h)]

/-- Exact for any two starts, hence also on a restricted set of starts.
The generated span may have redundant readings on this set. -/
theorem closure (seed bank : V → Prop) (x y : V) :
    P.Same (P.Need seed bank) x y ↔
    ∀ w, P.Same seed (P.run bank x w) (P.run bank y w) := by
  constructor
  · intro same w
    induction w generalizing x y with
    | nil => exact fun u hu => same u (.kept hu)
    | cons a w ih => exact ih _ _ (P.step seed bank a.val a.property x y same)
  · intro all u hu
    induction hu generalizing x y with
    | kept h => exact all [] _ h
    | origin => rw [P.zero,P.zero]
    | fuse _ _ h k => rw [P.add,P.add,h x y all,k x y all]
    | @hit a v ha _ hv ih =>
      have t := ih (P.turn a x) (P.turn a y) (fun w => all (⟨a,ha⟩::w))
      rw [P.pull,P.pull,ih x y all,hv,Bool.true_and,Bool.true_and] at t
      cases h : P.B v y <;> simp [h] at t <;> exact t

/-- All letters of a full bank can be compared after a single nonradical seed. -/
theorem all_names (u v : V) (h : P.B u v = true) (a : V) :
    P.Need (fun i => i = u) (fun _ => True) a := by
  have start : P.Need (fun i => i = u) (fun _ => True) u := .kept rfl
  cases e : P.B u a
  · have eq : P.B u (a+v) = true := by
      rw [P.symm,P.add,P.symm a,P.symm v,h,e]
      rfl
    have r := Pairing.Need.fuse (P:=P) (seed:=fun i => i=u) (bank:=fun _ => True)
      (.hit trivial start eq) (.hit trivial start h)
    rwa [add_assoc,P.twice,add_zero] at r
  · exact .hit trivial start e

#print axioms pull
#print axioms involution
#print axioms hit_sign
#print axioms step
#print axioms closure
#print axioms all_names
end Pairing

namespace Fibre
variable {X : Type*} [Fintype X]

/-- Finite-fibre mean identities, leaving the common total mass explicit. -/
def Mean (p f : X → ℝ) (m : ℝ) : Prop := (∑ x, p x * f x) = (∑ x, p x) * m

/-- On one old record, f has value b on a miss and c on a hit. -/
def readout (h : X → Bool) (b c : ℝ) (x : X) := if h x then c else b

theorem average (p : X → ℝ) (h : X → Bool) (m b c : ℝ)
    (av : Mean p (sign ∘ h) m) :
    Mean p (readout h b c) ((b+c)/2 + (b-c)/2*m) := by
  have f (x : X) : p x * readout h b c x =
      p x * ((b+c)/2) + (b-c)/2 * (p x * (sign ∘ h) x) := by
    cases e : h x <;> simp [readout,e,sign] <;> ring
  unfold Mean at *
  simp_rw [f]
  rw [sum_add_distrib,← sum_mul,← mul_sum,av]
  ring

/- Pointwise equality of the two residuals up to the recorded half-difference. -/
omit [Fintype X] in
theorem residual (h : X → Bool) (m b c : ℝ) (x : X) :
    readout h b c x - ((b+c)/2 + (b-c)/2*m) =
      (b-c)/2 * (sign (h x) - m) := by
  cases e : h x <;> simp [readout,e,sign] <;> ring

theorem covariance (p : X → ℝ) (h : X → Bool) (m b c d e : ℝ)
    (av : Mean p (sign ∘ h) m) :
    ∑ x, p x * ((readout h b c x - ((b+c)/2 + (b-c)/2*m)) *
                (readout h d e x - ((d+e)/2 + (d-e)/2*m))) =
      (∑ x, p x) * (1-m^2) * ((b-c)/2) * ((d-e)/2) := by
  have each (x : X) :
      p x * ((readout h b c x - ((b+c)/2 + (b-c)/2*m)) *
             (readout h d e x - ((d+e)/2 + (d-e)/2*m))) =
      (p x * (1+m^2) - 2*m*(p x * (sign ∘ h) x)) * ((b-c)/2) * ((d-e)/2) := by
    rw [residual,residual]
    cases k : h x <;> simp [sign,k] <;> ring
  unfold Mean at av
  simp_rw [each]
  rw [← sum_mul,← sum_mul,sum_sub_distrib,← sum_mul,← mul_sum,av]
  ring

/-- Exact signed test in a nonempty fibre with all atoms positive. -/
theorem zero_iff (p : X → ℝ) (h : X → Bool) (m : ℝ) (hp : ∀ x, 0 < p x)
    (hn : ∑ x, p x ≠ 0) (av : Mean p (sign ∘ h) m) :
    1 - m^2 = 0 ↔ ∀ x y, h x = h y := by
  have sq (x : X) : (sign ∘ h) x ^ 2 = 1 := by cases e : h x <;> simp [sign,e]
  have n : (2:ℝ) * (∑ x, p x)^2 ≠ 0 := mul_ne_zero two_ne_zero (pow_ne_zero _ hn)
  have l := loss_zero p (sign ∘ h) hp
  rw [signed_loss p _ m sq av,mul_eq_zero,or_iff_right n] at l
  rw [l]
  refine forall_congr' fun x => forall_congr' fun y => ?_
  simp only [Function.comp_apply]
  cases h x <;> cases h y <;> simp [sign] <;> linarith

end Fibre

namespace Pairing
variable {V : Type*} [AddCommGroup V] (P : Pairing V)

/-- A recorded comparison vector is displaced by a fixed vector on a hit. -/
theorem vector_formula {I : Type*} (u : I → V) (a x : V) :
    (fun i => P.B (u i) (P.turn a x)) =
    if P.B a x then (fun i => P.B (u i) x ^^ P.B (u i) a)
               else (fun i => P.B (u i) x) := by
  funext i
  rw [P.pull]
  cases P.B a x <;> simp

/-- Specialization to signed comparisons, with no uniformity assumption. -/
theorem cell_loss {X : Type*} [Fintype X] (states : X → V) (p : X → ℝ)
    (u a : V) (fixed : ∀ x y, P.B u (states x) = P.B u (states y)) :
    loss p (fun x => sign (P.B u (P.turn a (states x)))) =
    if P.B u a then loss p (fun x => sign (P.B a (states x))) else 0 := by
  cases e : P.B u a
  · simp only [Bool.false_eq_true,ite_false]
    unfold loss
    refine sum_eq_zero fun x _ => sum_eq_zero fun y _ => ?_
    dsimp only
    rw [P.pull,P.pull,fixed x y]
    simp [e]
  · simp only [ite_true]
    unfold loss
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    dsimp only
    rw [P.hit_sign _ _ _ e,P.hit_sign _ _ _ e,fixed x y]
    have sq : sign (P.B u (states y))^2 = 1 := by cases P.B u (states y) <;> simp [sign]
    rw [← mul_sub,mul_pow,sq,one_mul]

end Pairing

#print axioms Fibre.average
#print axioms Fibre.residual
#print axioms Fibre.covariance
#print axioms Fibre.zero_iff
#print axioms Pairing.vector_formula
#print axioms Pairing.cell_loss


namespace Block
noncomputable section

/-- Two record cells of masses u,v. The turn transports t mass in each direction. -/
def act (u v t : ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (z.1+(z.2-z.1)*t/u,z.2+(z.1-z.2)*t/v)

def ray (u v c : ℝ) : ℝ × ℝ := (v*c,-u*c)
def root (u v t : ℝ) := 1-t/u-t/v
def bias (u t : ℝ) := 1-2*t/u
def lossMode (u v t : ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  z - act u v t (act u v t z)

theorem basis (u v x y : ℝ) (h : u+v ≠ 0) :
    let z := (u*x+v*y)/(u+v)
    (x,y) = (z,z) + ray u v ((x-y)/(u+v)) := by
  dsimp
  ext <;> simp [ray] <;> field_simp <;> ring

theorem on_constant (u v t z : ℝ) : lossMode u v t (z,z) = 0 := by
  simp [lossMode,act]

theorem on_ray (u v t c : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) :
    act u v t (ray u v c) = ray u v (root u v t*c) := by
  ext <;> simp [act,ray,root] <;> field_simp <;> ring

theorem mode_defect (u v t c : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) :
    lossMode u v t (ray u v c) = ray u v ((1-root u v t^2)*c) := by
  unfold lossMode
  rw [on_ray u v _ _ hu hv,on_ray u v _ _ hu hv]
  ext <;> simp [ray] <;> ring

theorem weighted_law (u v t : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) :
    (u+v)*(u*(1-bias u t^2)+v*(1-bias v t^2)) = 4*u*v*(1-root u v t^2) := by
  unfold root bias
  field_simp
  ring

theorem puncture (m : ℝ) (hm : 1 ≤ m) :
    1 - root (2*m-1) (2*m) m ^ 2 = 1 - 1/(4*(2*m-1)^2) := by
  have h₁ : 2*m-1 ≠ 0 := by linarith
  have h₂ : m ≠ 0 := by linarith
  have eq : root (2*m-1) (2*m) m = -1/(2*(2*m-1)) := by
    have z : ((2*m-1):ℝ) * ((2*m-1)⁻¹) = 1 := mul_inv_cancel₀ h₁
    have p : m * m⁻¹ = 1 := mul_inv_cancel₀ h₂
    unfold root
    simp only [div_eq_mul_inv,mul_inv_rev]
    nlinarith only [z,p]
  rw [eq,div_pow,mul_pow]
  norm_num

theorem parameter (u v t : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) (hs : u+v ≠ 0) :
    let r := (u-v)/(u+v)
    let l := root u v t
    u/(u+v) = (1+r)/2 ∧ v/(u+v) = (1-r)/2 ∧
    bias u t = l+r*(1-l) ∧ bias v t = l-r*(1-l) := by
  dsimp [bias,root]
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp <;> ring

def left (r l : ℝ) := l+r*(1-l)
def right (r l : ℝ) := l-r*(1-l)
def depth (r l : ℝ) := r^2 + (1-r^2)*l
def unresolved (r l : ℝ) := (1-r^2)*(1-l^2)

theorem coordinates (r l : ℝ) :
    let b := left r l
    let c := right r l
    let d := depth r l
    let U := unresolved r l
    (1+r)/2*b + (1-r)/2*c = d ∧
    (1+r)/2*(1-b^2) + (1-r)/2*(1-c^2) = U ∧
    1-d^2-U = r^2*(1-r^2)*(1-l)^2 ∧
    U = (1-d)*(1+l) := by
  dsimp [depth,unresolved,left,right]
  refine ⟨?_,?_,?_,?_⟩ <;> ring

theorem invert (r l : ℝ) (h : 1 - depth r l ≠ 0) :
    l = unresolved r l / (1-depth r l) - 1 ∧
    r^2 = (depth r l - l)/(1-l) := by
  have h' : 1-l ≠ 0 := by
    intro e
    have eq : l = 1 := (sub_eq_zero.mp e).symm
    simp [depth,eq] at h
  constructor
  · rw [(coordinates r l).2.2.2]
    field_simp
    ring
  · field_simp
    unfold depth
    ring

theorem upper_locus (r l : ℝ) :
    left r l ^ 2 = right r l ^ 2 ↔ l = 0 ∨ r = 0 ∨ l = 1 := by
  have diff : left r l ^ 2 - right r l ^ 2 = 4 * (l*(r*(1-l))) := by
    unfold left right
    ring
  rw [← sub_eq_zero,diff]
  have four : (4:ℝ) ≠ 0 := by norm_num
  rw [mul_eq_zero,or_iff_right four,mul_eq_zero,mul_eq_zero,sub_eq_zero,eq_comm (a:=(1:ℝ))]


theorem boundary (r l : ℝ) :
    let d := depth r l
    let U := unresolved r l
    U*(3+d) - 2*(1-d^2) = (1-d)*(1+left r l)*(1+right r l) := by
  dsimp [left,right,depth,unresolved]
  ring

/-- Positive cell proportions, no negative transfer, and no more hits than
the smaller cell can supply. The lower bounds on the two signed means
encode the last requirement. -/
def Admits (r l : ℝ) : Prop := -1 < r ∧ r < 1 ∧ l ≤ 1 ∧
  -1 ≤ left r l ∧ -1 ≤ right r l

theorem physical (r l : ℝ) (h : Admits r l) :
    let u := (1+r)/2
    let v := (1-r)/2
    let t := (1-depth r l)/4
    0 < u ∧ 0 < v ∧ u+v = 1 ∧ 0 ≤ t ∧ t ≤ u ∧ t ≤ v ∧
    root u v t = l ∧ bias u t = left r l ∧ bias v t = right r l := by
  obtain ⟨hm,hp,hl,hb,hc⟩ := h
  have hu : 0 < 1+r := by linarith
  have hv : 0 < 1-r := by linarith
  have U : 0 < (1+r)/2 := by linarith
  have V : 0 < (1-r)/2 := by linarith
  have pos := mul_nonneg (mul_nonneg hu.le hv.le) (sub_nonneg.mpr hl)
  have b := mul_nonneg hu.le (sub_nonneg.mpr hb)
  have c := mul_nonneg hv.le (sub_nonneg.mpr hc)
  unfold left at b
  unfold right at c
  dsimp [depth]
  refine ⟨U,V,by ring,by linarith,by linarith only [b],by linarith only [c],?_,?_,?_⟩
  · unfold root
    field_simp
    ring
  · unfold bias left
    field_simp
    ring
  · unfold bias right
    field_simp
    ring

theorem region (d U : ℝ) (lo : -1 < d) (hi : d < 1) :
    (∃ r l, Admits r l ∧ depth r l = d ∧ unresolved r l = U) ↔
      2*(1-d^2) ≤ U*(3+d) ∧ U ≤ 1-d^2 := by
  constructor
  · rintro ⟨r,l,⟨hr,hr',_,hb,hc⟩,rfl,rfl⟩
    constructor
    · apply sub_nonneg.mp
      rw [boundary]
      exact mul_nonneg (mul_nonneg (sub_nonneg.mpr hi.le)
        (by linarith only [hb])) (by linarith only [hc])
    · have g := (coordinates r l).2.2.1
      have z := mul_nonneg (mul_nonneg (sq_nonneg r)
        (show 0 ≤ 1-r^2 by nlinarith [(mul_pos (sub_pos.mpr hr') (sub_pos.mpr hr))]))
        (sq_nonneg (1-l))
      exact sub_nonneg.mp (g.symm ▸ z)
  · rintro ⟨ha,hb⟩
    have k : 0 < 1-d := sub_pos.mpr hi
    have k₂ : 0 < 1-d^2 := by nlinarith [mul_pos k (sub_pos.mpr lo)]
    have Upos : 0 < U := pos_of_mul_pos_left (by linarith only [k₂,ha] : 0 < U*(3+d))
      (by linarith : 0 ≤ 3+d)
    let l := U/(1-d)-1
    have llo : -1 < l := by unfold l; linarith [div_pos Upos k]
    have lhi : l ≤ d := by
      have z : U/(1-d) ≤ d+1 := (div_le_iff₀ k).mpr (by linarith only [hb])
      exact sub_le_iff_le_add.mpr z
    have hol : 0 < 1-l := by linarith
    have sq := Real.sq_sqrt (div_nonneg (sub_nonneg.mpr lhi) hol.le)
    let r := Real.sqrt ((d-l)/(1-l))
    have mul : r^2*(1-l) = d-l := by
      unfold r
      rw [sq,div_mul_cancel₀ _ hol.ne']
    have dep : depth r l = d := by unfold depth; linarith only [mul]
    have un : unresolved r l = U := by
      rw [(coordinates r l).2.2.2,dep]
      have eq : 1+l = U/(1-d) := by unfold l; ring
      rw [eq,mul_div_cancel₀ _ k.ne']
    have hr : r^2 < 1 := (mul_lt_mul_iff_left₀ hol).mp (by linarith only [mul,hi])
    have nonneg : 0 ≤ (1+left r l)*(1+right r l) := by
      have h := boundary r l
      dsimp only at h
      rw [dep,un,mul_assoc] at h
      apply nonneg_of_mul_nonneg_right _ k
      linarith only [ha,h]
    have sum : 0 < (1+left r l) + (1+right r l) := by
      unfold left right
      linarith only [llo]
    refine ⟨r,l,⟨by nlinarith,by nlinarith,by linarith,?_,?_⟩,dep,un⟩
    · by_contra! bad
      have t := mul_neg_of_neg_of_pos (show 1+left r l < 0 by linarith)
        (show 0 < 1+right r l by linarith)
      exact t.not_ge nonneg
    · by_contra! bad
      have t := mul_neg_of_pos_of_neg (show 0 < 1+left r l by linarith)
        (show 1+right r l < 0 by linarith)
      exact t.not_ge nonneg

theorem unequal (d U : ℝ) (lo : -1 < d) (hi : d < 1)
    (h : ∃ r l, Admits r l ∧ depth r l = d ∧ unresolved r l = U) :
    1-d^2-U < U := by
  obtain ⟨ha,_⟩ := (region d U lo hi).mp h
  have hd : 0 < 1-d^2 := by nlinarith [mul_pos (sub_pos.mpr hi) (sub_pos.mpr lo)]
  have hu : 0 < U := pos_of_mul_pos_left (by linarith : 0 < U*(3+d)) (by linarith)
  nlinarith [mul_pos (sub_pos.mpr hi) hu]

theorem counted_impossible :
    ¬∃ r l, Admits r l ∧ depth r l = 6/7 ∧ unresolved r l = 4/147 := by
  rw [region _ _ (by norm_num) (by norm_num)]
  norm_num


/-- Hit-conditioned weighting, paired without a second sample. -/
theorem hits (r l x y : ℝ) :
    (1+r)/2*(1-left r l)*x+(1-r)/2*(1-right r l)*y =
    (1-depth r l)*((x+y)/2) := by
  unfold left right depth
  ring

/-- Every signed return is an average over the two ends of the same edge. -/
theorem returns (r l : ℝ) (j : ℕ) :
    let b := left r l
    let c := right r l
    (1+r)/2*(1-b^2)*b^j+(1-r)/2*(1-c^2)*c^j =
      (1-depth r l)*(((1+b)*b^j+(1+c)*c^j)/2) := by
  dsimp only
  rw [← hits]
  ring

/-- Loss on the contrast is missing just the product of the paired means
when all signed marginal returns are supplied. -/
theorem cross (r l : ℝ) :
    let b := left r l
    let c := right r l
    1-l^2 = 1-((b^2+c^2)/2+b*c)/2 := by
  dsimp [left,right]
  ring

/-- A finite bank of disjoint reversible pairs. Its scalar meridian
recovers the mean contrast eigenvalue under the hit measure. -/
theorem aggregate {I : Type*} [Fintype I] (w r l : I → ℝ)
    (mass : ∑ i, w i = 1) :
    let d := ∑ i, w i * depth (r i) (l i)
    let U := ∑ i, w i * unresolved (r i) (l i)
    ∑ i, w i * (1-depth (r i) (l i)) * l i = U - (1-d) := by
  dsimp only
  have a (i : I) :
      w i * (1-depth (r i) (l i)) * l i =
      w i * unresolved (r i) (l i) - (w i - w i * depth (r i) (l i)) := by
    rw [(coordinates (r i) (l i)).2.2.2]
    ring
  simp_rw [a]
  rw [sum_sub_distrib,sum_sub_distrib,mass]

theorem dispersion {I : Type*} [Fintype I] (a l : I → ℝ) (z : ℝ)
    (mean : ∑ i, a i * l i = (∑ i, a i)*z) :
    (∑ i, a i*(1-l i^2)) + (∑ i, a i*(l i-z)^2) = (∑ i, a i)*(1-z^2) := by
  have expansion (i : I) : a i*(1-l i^2) + a i*(l i-z)^2 =
      a i*(1+z^2) - 2*z*(a i*l i) := by ring
  rw [← sum_add_distrib]
  simp_rw [expansion]
  rw [sum_sub_distrib,← sum_mul,← mul_sum,mean]
  ring

theorem sharp {I : Type*} [Fintype I] (a l : I → ℝ) (z : ℝ)
    (mean : ∑ i, a i * l i = (∑ i, a i)*z)
    (pos : ∀ i, 0 ≤ a i) :
    (∑ i, a i*(1-l i^2)) ≤ (∑ i, a i)*(1-z^2) ∧
    ((∑ i, a i*(1-l i^2)) = (∑ i, a i)*(1-z^2) ↔ ∀ i, a i ≠ 0 → l i = z) := by
  have nonneg (i : I) (_ : i ∈ univ) : 0 ≤ a i*(l i-z)^2 :=
    mul_nonneg (pos i) (sq_nonneg _)
  rw [← dispersion a l z mean]
  refine ⟨le_add_of_nonneg_right (sum_nonneg nonneg),?_⟩
  rw [eq_comm,add_eq_left,sum_eq_zero_iff_of_nonneg nonneg]
  simp only [mem_univ,forall_const,mul_eq_zero,sq_eq_zero_iff,sub_eq_zero]
  exact forall_congr' fun i => or_iff_not_imp_left


/-- A sum-of-squares identity for a single pair. -/
theorem gap (r l k : ℝ) :
    (1-depth r l)*(1-l^2) - 2*k*unresolved r l + k^2*(1+depth r l) =
      (1-r^2)*(1+l)*(1-l-k)^2 + 2*k^2*r^2 := by
  unfold depth unresolved
  ring

theorem gap_zero (r l k : ℝ) (h : Admits r l) (hk : 0 < k) :
    0 ≤ (1-r^2)*(1+l)*(1-l-k)^2 + 2*k^2*r^2 ∧
    ((1-r^2)*(1+l)*(1-l-k)^2 + 2*k^2*r^2 = 0 ↔
      r = 0 ∧ (l = -1 ∨ l = 1-k)) := by
  obtain ⟨hr,hr',_,hx,hy⟩ := h
  unfold left at hx
  unfold right at hy
  have h0 : 0 < 1-r^2 := by nlinarith [mul_pos (sub_pos.mpr hr') (sub_pos.mpr hr)]
  have h1 : 0 ≤ 1+l := by linarith only [hx,hy]
  have h2 := mul_nonneg (mul_nonneg h0.le h1) (sq_nonneg (1-l-k))
  have h3 := mul_pos (show (0:ℝ) < 2 by norm_num) (sq_pos_of_pos hk)
  have h4 := mul_nonneg h3.le (sq_nonneg r)
  refine ⟨add_nonneg h2 h4, ?_⟩
  rw [add_eq_zero_iff_of_nonneg h2 h4, mul_eq_zero, mul_eq_zero,
    or_iff_right h0.ne',sq_eq_zero_iff,mul_eq_zero,or_iff_right h3.ne',sq_eq_zero_iff,and_comm]
  exact and_congr_right fun _ => or_congr (by constructor <;> intro eq <;> linarith)
    (by constructor <;> intro eq <;> linarith)

theorem lower {I : Type*} [Fintype I] (w r l : I → ℝ)
    (mass : ∑ i, w i = 1) (positive : ∀ i, 0 < w i) (ok : ∀ i, Admits (r i) (l i))
    (d U k : ℝ) (h : 0 < k)
    (hd : ∑ i, w i * depth (r i) (l i) = d) (hu : ∑ i, w i * unresolved (r i) (l i) = U)
    (hk : k*(1+d) = U) :
    let M := ∑ i, w i*(1-depth (r i) (l i))*(1-l i^2)
    k*U ≤ M ∧ (M = k*U ↔ ∀ i, r i = 0 ∧ (l i = -1 ∨ l i = 1-k)) := by
  let G (i : I) := (1-r i^2)*(1+l i)*(1-l i-k)^2+2*k^2*r i^2
  have nonneg (i : I) (_ : i ∈ univ) : 0 ≤ w i * G i :=
    mul_nonneg (positive i).le (gap_zero _ _ _ (ok i) h).1
  have terms (i : I) : w i*(1-depth (r i) (l i))*(1-l i^2) =
      w i*G i + 2*k*(w i*unresolved (r i) (l i)) - k^2*(w i+w i*depth (r i) (l i)) := by
    unfold G
    rw [← gap]
    ring
  dsimp only
  simp_rw [terms]
  rw [sum_sub_distrib,sum_add_distrib,← mul_sum,← mul_sum,sum_add_distrib,mass,hd,hu,
    show k^2*(1+d) = k*U by rw [← hk];ring]
  constructor
  · linarith only [sum_nonneg nonneg]
  · have eq : (∑ i, w i*G i) = 0 ↔ ∀ i, r i = 0 ∧ (l i = -1 ∨ l i = 1-k) := by
      rw [sum_eq_zero_iff_of_nonneg nonneg]
      simp only [mem_univ,forall_const]
      refine forall_congr' fun i => ?_
      rw [mul_eq_zero,or_iff_right (positive i).ne']
      exact (gap_zero _ _ _ (ok i) h).2
    rw [← eq]
    constructor <;> intro e <;> linarith only [e]

/-- Every admissible aggregate can be realized on two equally balanced
pairs (meaning r=0 within each pair). The total masses of the two pairs
can differ. The endpoints below are exact. -/
theorem endpoints (d U : ℝ) (lo : -1 < d) (hi : d < 1) (pos : 0 < U)
    (bound : U ≤ 1-d^2) :
    let k := U/(1+d)
    let z := U/(1-d)-1
    let a := (1+d)/(2-k)
    let b := (1-d)/(1-z)
    0 < a ∧ a ≤ 1 ∧ 0 < b ∧ b ≤ 1 ∧
    Admits 0 (1-k) ∧ Admits 0 z ∧
    a*(1-k)+(1-a)*(-1) = d ∧ a*(1-(1-k)^2) = U ∧
    a*(1-(1-k))*(1-(1-k)^2) = k*U ∧
    b*z+(1-b)*1 = d ∧ b*(1-z^2) = U ∧
    b*(1-z)*(1-z^2) = (1-d)*(1-z^2) := by
  intro k z a b
  have p : 0 < 1+d := by linarith
  have q : 0 < 1-d := by linarith
  have hk : 0 < k := div_pos pos p
  have hk' : k ≤ 1-d := (div_le_iff₀ p).mpr (by linarith only [bound])
  have hz : -1 < z := by unfold z; linarith [div_pos pos q]
  have hz' : z ≤ d := sub_le_iff_le_add.mpr
    ((div_le_iff₀ q).mpr (by linarith only [bound]))
  have s : 0 < 2-k := by linarith
  have t : 0 < 1-z := by linarith
  have x : a*(2-k) = 1+d := div_mul_cancel₀ _ s.ne'
  have y : b*(1-z) = 1-d := div_mul_cancel₀ _ t.ne'
  have kU : k*(1+d) = U := div_mul_cancel₀ _ p.ne'
  have zU : (1+z)*(1-d) = U := by
    have h : 1+z = U/(1-d) := by unfold z; ring
    rw [h,div_mul_cancel₀ _ q.ne']
  have ga : a*(1-(1-k)^2) = U := by
    rw [← kU,← x]
    ring
  have gb : b*(1-z^2) = U := by
    rw [← zU,← y]
    ring
  exact ⟨div_pos p s, (div_le_one s).mpr (by linarith), div_pos q t,
    (div_le_one t).mpr (by linarith),
    by unfold Admits left right; split_ands <;> linarith,
    by unfold Admits left right; split_ands <;> linarith,
    by linarith only [x], ga, by rw [← ga];ring,
    by linarith only [y], gb, by rw [y]⟩

#print axioms basis
#print axioms on_constant
#print axioms on_ray
#print axioms mode_defect
#print axioms weighted_law
#print axioms puncture
#print axioms parameter
#print axioms coordinates
#print axioms invert
#print axioms upper_locus
#print axioms boundary
#print axioms physical
#print axioms region
#print axioms unequal
#print axioms counted_impossible
#print axioms hits
#print axioms returns
#print axioms cross
#print axioms aggregate
#print axioms dispersion
#print axioms sharp
#print axioms gap
#print axioms gap_zero
#print axioms lower
#print axioms endpoints
end
end Block
end ActionTriangle
