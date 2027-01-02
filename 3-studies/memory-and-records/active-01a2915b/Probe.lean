import Obelisk
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
namespace Active
variable {H : Type}

theorem exchange (p s t : Bool) :
    net [false,true,false,true] (p,s) (p,t) ↔ t = !s := by
  rw [central_sign]
  cases p <;> cases s <;> cases t <;> decide
theorem route (x y : Bool) (v : Rec) :
    square 1 (y,x) v ↔ v = (y,x ^^ y) := by
  rw [square_law]
  cases x <;> cases y <;> rfl

abbrev Gate (K : Type) := Bool × K → Bool × K
def run (f g : Gate H) (h : H) : Bool × (Bool × H) :=
  let a := g (false,h)
  let b := f (false,a.2)
  (b.1, g (a.1 ^^ b.1,b.2))

-- g is the reciprocal. The output order is fusion, survivor, workspace.
theorem pair (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (h : H) (live : run f g h = (true,false,h)) :
    ∃ t, t ≠ h ∧ run f g t = (false,false,h) ∧
        (g (false,h)).1 = true ∧ g (false,t) = (false,h) := by
  generalize ha : g (false,h) = ak
  obtain ⟨a,k⟩ := ak
  have pre := fg (false,h)
  rw [ha] at pre
  generalize hb : f (false,k) = bt
  obtain ⟨b,t⟩ := bt
  simp only [run,ha,hb,Prod.mk.injEq] at live
  cases a with
  | false =>
    rw [pre] at hb
    exact absurd ((Prod.mk.inj hb).1.trans live.1) (by decide)
  | true =>
    have out := congrArg f live.2
    rw [fg,live.1] at out
    have ft : f (false,h) = (false,t) := out.symm
    have gt := gf (false,h)
    rw [ft] at gt
    refine ⟨t, ?_, ?_, ?_, gt⟩
    · intro eq
      rw [eq,ha] at gt
      cases gt
    · simp [run,gt,ft]
    · rfl

theorem obstruction (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (ret : ∀ h, (run f g h).2 = (false,h)) (h : H) : (run f g h).1 = false := by
  cases e : (run f g h).1 with
  | false => rfl
  | true =>
    have live : run f g h = (true,false,h) := Prod.ext e (ret h)
    obtain ⟨t,ne,rt,_⟩ := pair f g fg gf h live
    have ht := ret t
    rw [rt] at ht
    exact absurd (congrArg Prod.snd ht.symm) ne

def kept (f g : Gate H) (h : H) := (run f g h).2
theorem collision (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (h : H) (live : run f g h = (true,false,h)) :
    ¬ ∃ d : {b // ∃ v, kept f g v = b} → H, ∀ v, d ⟨kept f g v,v,rfl⟩ = v := by
  rw [Obelisk.recovery_iff_constant_on_fibres (kept f g) (fun v => v)]
  intro recov
  obtain ⟨t,ne,rt,_⟩ := pair f g fg gf h live
  apply ne
  apply recov
  rw [kept,kept,rt,live]

-- Explicit decoder of the entire input, using the one fusion bit.
def decode (f g : Gate H) (r : Bool × Bool × H) : H :=
  let l := f r.2
  let k := (g (r.1,l.2)).2
  (f (l.1 ^^ r.1,k)).2
theorem repair (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (h : H) : decode f g (run f g h) = h := by
  simp [decode,run,fg,gf]
#print axioms Active.exchange
#print axioms Active.route
#print axioms Active.pair
#print axioms Active.obstruction
#print axioms Active.collision
#print axioms Active.repair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.square_law
#print axioms Obelisk.Readings.ClosureMemory.central_sign
end Active

namespace Active
variable {H : Type}
def routed (f g : Gate H) (r : Bool → Bool → H → H) (h : H) :=
  let a := g (false,h)
  let b := f (false,a.2)
  (b.1,g (a.1 ^^ b.1,r a.1 b.1 b.2))
def forward (f : Gate H) (h : H) := (f (false,h)).2
def orbit (f : Gate H) (h : H) : Nat → H
 | 0 => h
 | n+1 => forward f (orbit f h n)

-- Only a single forward response must be preserved under reuse.
def agrees (f g : Gate H) (r : Bool → Bool → H → H) (h : H) :=
  (routed f g r h).2.1 = false ∧
  (f (false,(routed f g r h).2.2)).1 = (f (false,h)).1

theorem balance (f g : Gate H) (fg : ∀ p, f (g p) = p)
    (r : Bool → Bool → H → H) (h : H) (ok : agrees f g r h) :
    (f (false,h)).1 = ((g (false,h)).1 ^^ (routed f g r h).1) := by
  have a : (false,(routed f g r h).2.2) = (routed f g r h).2 := Prod.ext ok.1.symm rfl
  rw [← ok.2,a]
  simp [routed,fg]

theorem born (f g : Gate H) (fg : ∀ p, f (g p) = p)
    (r : Bool → Bool → H → H) (h : H) (live : (routed f g r h).1 = true) :
    (g (false,h)).1 = true := by
  cases e : (g (false,h)).1 with
  | true => rfl
  | false =>
    have a : (false,(g (false,h)).2) = g (false,h) := Prod.ext e.symm rfl
    simp [routed,a,fg] at live

theorem chain (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (r : Bool → Bool → H → H) (ok : ∀ t, agrees f g r t)
    (h : H) (live : (routed f g r h).1 = true) (n : Nat) :
    (f (false,orbit f h n)).1 = false := by
  induction n with
  | zero => rw [orbit,balance f g fg r h (ok h),live,born f g fg r h live]; rfl
  | succ n ih =>
    have a : (false,forward f (orbit f h n)) = f (false,orbit f h n) := Prod.ext ih.symm rfl
    rw [orbit,balance f g fg r _ (ok _)]
    simp [routed,a,gf,ih]

theorem escape (f g : Gate H) (fg : ∀ p, f (g p) = p) (gf : ∀ p, g (f p) = p)
    (r : Bool → Bool → H → H) (ok : ∀ t, agrees f g r t)
    (h : H) (live : (routed f g r h).1 = true) :
    ∀ i j, orbit f h i = orbit f h j → i = j := by
  have back : ∀ n, g (false,orbit f h (n+1)) = (false,orbit f h n) := by
    intro n
    have a : (false,orbit f h (n+1)) = f (false,orbit f h n) :=
      Prod.ext (chain f g fg gf r ok h live n).symm rfl
    rw [a,gf]
  have start : ∀ n, orbit f h 0 ≠ orbit f h (n+1) := by
    intro n e
    have b := born f g fg r h live
    change (g (false,orbit f h 0)).1 = true at b
    rw [e,back] at b
    cases b
  intro i
  induction i with
  | zero =>
    intro j e
    cases j with
    | zero => rfl
    | succ j => exact absurd e (start j)
  | succ i ih =>
    intro j e
    cases j with
    | zero => exact absurd e.symm (start i)
    | succ j =>
      have a := back i
      rw [e,back] at a
      exact congrArg Nat.succ (ih j (Prod.mk.inj a.symm).2)
#print axioms Active.balance
#print axioms Active.born
#print axioms Active.chain
#print axioms Active.escape
end Active
