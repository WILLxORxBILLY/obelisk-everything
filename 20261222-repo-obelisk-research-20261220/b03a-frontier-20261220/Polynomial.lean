import Main
import Product.Helpers
namespace Phantom.Product
open Filter
noncomputable section
open Classical
set_option maxHeartbeats 1400000

def Standard (n d : ℕ) : Prop :=
  ∃ (S R T : Type) (_ : Fintype S) (_ : Fintype R) (_ : Fintype T)
    (C : Base S R T), Fintype.card S ≤ n ∧ BaseDX C d ∧ BaseDZ C d ∧
    (∀ r, nn (fun s => C.A s r) ≤ 5) ∧ (∀ t, nn (C.E t) ≤ 5) ∧
    (∀ s, nn (C.A s) + nn (fun t => C.E t s) ≤ 6)

def PolySupply : Prop :=
  ∃ c p : ℕ, ∀ᶠ r : ℕ in atTop, ∃ d, 2^r ≤ (c*r)^p*d ∧ Standard (2^r*(c*r)^p) d

theorem poly_margin (c p a : ℕ) :
    ∀ᶠ k : ℕ in atTop, (c*((a+1)*k^2))^p ≤ 2^(k^2) := by
  filter_upwards [eventually_ge_atTop (c*(a+1)),eventually_ge_atTop (3*p)] with k hc hp
  have ht : k ≤ 2^k := Nat.lt_two_pow_self.le
  calc
    _ = (c*(a+1)*k^2)^p := by ring
    _ ≤ (2^k*(2^k)^2)^p :=
      Nat.pow_le_pow_left (Nat.mul_le_mul (hc.trans ht) (Nat.pow_le_pow_left ht _)) _
    _ = 2^(k*(3*p)) := by
      rw [show k*(3*p)=(k+k*2)*p by ring,pow_mul,pow_add,pow_mul]
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by nlinarith)

theorem standard_to_inner {n d d₀ : ℕ} (hs : Standard n d) (h₂ : 2 ≤ d₀) (hd : d₀ ≤ d) :
    ∃ (S R T : Type) (_ : Fintype S) (_ : Fintype R) (_ : Fintype T)
      (C : Base S R T), InnerGood C d₀ ∧ Fintype.card S ≤ n := by
  obtain ⟨S,R,T,fS,fR,fT,C,hn,hx,hz,hc,hr,hg⟩ := hs
  obtain ⟨U,V,fU,fV,B,hU,_,hl,hX,hZ,_⟩ := normalize_input C (h₂.trans hd) hx hz hc hr hg
  exact ⟨_,_,_,_,_,_,B,⟨hl,base_size B,hd.trans (base_long B hZ),
      fun x h g => hd.trans (hX x h g),fun z h g => hd.trans (hZ z h g)⟩,hU.trans hn⟩

theorem construct_poly (hs : PolySupply) (a : ℕ) (ha : 0 < a) :
    ∀ᶠ k : ℕ in atTop, ∃ n : ℕ, Realized k n (2^(a*k^2)) ∧
      Rate.Band a (a+1+8) k n := by
  obtain ⟨c,p,h⟩ := hs
  obtain ⟨r₀,hr₀⟩ := eventually_atTop.1 h
  filter_upwards [eventually_ge_atTop r₀,eventually_ge_atTop 1,poly_margin c p a]
    with k hkr hp hm
  obtain ⟨d,hd,hs⟩ := hr₀ ((a+1)*k^2)
    (hkr.trans (le_trans (by nlinarith : k ≤ k^2) (Nat.le_mul_of_pos_left _ (by omega))))
  have h₂ : 2 ≤ (2:ℕ)^(a*k^2) := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < 2)
      (show 1 ≤ a*k^2 from Nat.mul_pos ha (by positivity))
  have h₀ : 2^(a*k^2) ≤ d := by
    have hw := hd.trans (Nat.mul_le_mul_right d hm)
    rw [show (a+1)*k^2=k^2+a*k^2 by ring,pow_add] at hw
    exact Nat.le_of_mul_le_mul_left hw (by positivity)
  obtain ⟨S,R,T,fS,fR,fT,C,hg,hl⟩ := standard_to_inner hs h₂ h₀
  have hu := hl.trans (Nat.mul_le_mul_left _ hm)
  have hz := size_bounds (M:=FrameCode.Row k) (Q:=FrameCode.Site k)
    (by exact le_trans (by exact Nat.pow_pos (by decide : 0 < 2)) FrameCode.lower_size) hg.size
  refine ⟨_,⟨_,_,_,_,_,_,_,_,_,_,_,_,_,rfl,assemble hg k⟩, hg.long.trans hz.1, hz.2.trans ?_⟩
  rw [show (a+1+8)*k^2=7*k^2+((a+1)*k^2+k^2) by ring, pow_add, pow_add _ ((a+1)*k^2)]
  exact Nat.mul_le_mul (FrameCode.upper_size hp) hu
theorem one_minus_poly (hs : PolySupply) {ε : ℝ} (he : 0 < ε) (he' : ε < 1) :
    ∃ L U : ℝ, 0 < L ∧ 0 < U ∧
    ∀ᶠ k : ℕ in atTop, ∃ n d : ℕ, Realized k n d ∧ 2^(k^2) ≤ n ∧
      L*k ≤ Real.sqrt (Real.log n) ∧ Real.sqrt (Real.log n) ≤ U*k ∧
      (n:ℝ)^(1-ε) ≤ d := by
  obtain ⟨a,ha,h⟩ := Rate.choose_scale 8 he
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨Real.sqrt ((a:ℝ)*Real.log 2),Real.sqrt (((a+1+8:ℕ):ℝ)*Real.log 2),
    by positivity,by positivity,?_⟩
  filter_upwards [construct_poly hs a ha] with k hkn
  obtain ⟨n,hn,hb⟩ := hkn
  obtain ⟨l,u⟩ := Rate.sqrtBounds hb
  exact ⟨n,_,hn,le_trans (Nat.pow_le_pow_right (by decide)
    (Nat.le_mul_of_pos_left _ ha)) hb.1,l,u,Rate.trade hb.2 le_rfl (by linarith) h⟩

end
end Phantom.Product

