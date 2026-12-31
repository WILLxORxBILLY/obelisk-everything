import Mathlib.Data.Nat.Basic
set_option autoImplicit false
namespace ThinRead
structure Access (W P Q Y : Type) where
  live : P → W → Prop
  charge : P → ℕ
  cost : Q → ℕ
  ok : W → Q → Y → Prop
  lock : ∀ p q, ∃ t a, charge t ≤ charge p + cost q ∧
    (∀ w, live t w → live p w) ∧ ∀ w, live t w → ok w q a

theorem lockRow {W P R Y : Type}
    (live : P → W → Prop) (row : W → R → Option Y)
    (valid : W → Y → Prop) (ne : ∀ w a, valid w a → ∃ r, row w r = some a)
    (pure : ∀ w a, valid w a → ∀ r b, row w r = some b → a = b)
    (diff : ∀ a : Y, ∃ b : Y, a ≠ b) (fallback : Y)
    (p : P) (charge : P → ℕ) (s : ℕ)
    (keep : ∀ w, live p w → ∀ r, ∃ t, charge t ≤ charge p + s ∧
      ∀ u, live t u → live p u ∧ row u r = row w r) :
    ∃ t b, charge t ≤ charge p + s ∧ (∀ u, live t u → live p u) ∧
      ∀ u, live t u → ∀ a, valid u a → a ≠ b := by
  by_cases h : ∃ w a, live p w ∧ valid w a
  · obtain ⟨w,a,hw,hv⟩ := h
    obtain ⟨r,hr⟩ := ne w a hv
    obtain ⟨t,ht,agree⟩ := keep w hw r
    obtain ⟨b,hab⟩ := diff a
    refine ⟨t,b,ht,fun u hu => (agree u hu).1,?_⟩
    intro u hu c hc
    rw [pure u c hc r a ((agree u hu).2.trans hr)]
    exact hab
  · exact ⟨p,fallback,Nat.le_add_right _ _,fun _ hp => hp,
      fun u hu a ha => False.elim (h ⟨u,a,hu,ha⟩)⟩

inductive Plan (Q Y : Type) where
| stop (guess : Bool)
| ask (q : Q) (next : Y → Plan Q Y)

variable {W P Q Y : Type} (A : Access W P Q Y)

def Fits : Plan Q Y → ℕ → Prop
| .stop _, _ => True
| .ask q next, b => ∃ t, A.cost q + t ≤ b ∧ ∀ y, Fits (next y) t

def Run (w : W) : Plan Q Y → Bool → Prop
| .stop z, b => z = b
| .ask q next, b => ∃ a, A.ok w q a ∧ Run w (next a) b

theorem transcript (plan : Plan Q Y) (p : P) (b : ℕ) (h : Fits A plan b) :
    ∃ t z, A.charge t ≤ A.charge p + b ∧
      ∀ w, A.live t w → A.live p w ∧ Run A w plan z := by
  induction plan generalizing b p with
  | stop z => exact ⟨p,z,Nat.le_add_right _ _, fun _ hw => ⟨hw,rfl⟩⟩
  | ask q next ih =>
    obtain ⟨d,hd,hf⟩ := h
    obtain ⟨t,y,ht,hs,ho⟩ := A.lock p q
    obtain ⟨u,z,hu,run⟩ := ih y t d (hf y)
    refine ⟨u,z,by omega,?_⟩
    intro w hw
    obtain ⟨hw',r⟩ := run w hw
    exact ⟨hs w hw', y, ho w hw',r⟩

theorem defeat (plan : Plan Q Y) (p : P) (b : ℕ) (h : Fits A plan b)
    (bit : W → Bool)
    (both : ∀ t, A.charge t ≤ A.charge p + b → ∀ z, ∃ w, A.live t w ∧ bit w = z) :
    ∃ w z, A.live p w ∧ Run A w plan z ∧ bit w ≠ z := by
  obtain ⟨t,z,ht,r⟩ := transcript A plan p b h
  obtain ⟨w,hw,he⟩ := both t ht (!z)
  exact ⟨w,z,(r w hw).1,(r w hw).2,by rw [he]; cases z <;> decide⟩

def carry (a b c : Bool) := a ^^ ((a ^^ b) && (a ^^ c))
theorem compressor (a b c : Bool) :
    a.toNat + b.toNat + c.toNat =
      (a ^^ b ^^ c).toNat + 2*(carry a b c).toNat := by
  cases a <;> cases b <;> cases c <;> rfl

theorem counts (a : ℕ → ℕ) (zero : a 0 = 0)
    (step : ∀ p, a (p+1) + 1 = a p + 2^p) (p : ℕ) :
    a p + p + 1 = 2^p := by
  induction p with
  | zero => simp [zero]
  | succ p ih => rw [Nat.pow_succ]; have := step p; omega

#print axioms lockRow
#print axioms transcript
#print axioms defeat
#print axioms compressor
#print axioms counts
end ThinRead
