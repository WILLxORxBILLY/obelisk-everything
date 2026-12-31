import Std
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace SixBins

-- Full rational state, including diagonals generated after launch.
@[ext] structure Sheet where
  h11 : Rat
  h12 : Rat
  h13 : Rat
  h14 : Rat
  h15 : Rat
  h22 : Rat
  h23 : Rat
  h24 : Rat
  h25 : Rat
  h33 : Rat
  h34 : Rat
  h35 : Rat
  h44 : Rat
  h45 : Rat
  h55 : Rat
  deriving DecidableEq

-- Lexicographic launch coordinates. A packet uses ten fields in time order.
@[ext] structure Ten where
  p12 : Rat
  p13 : Rat
  p14 : Rat
  p15 : Rat
  p23 : Rat
  p24 : Rat
  p25 : Rat
  p34 : Rat
  p35 : Rat
  p45 : Rat
  deriving DecidableEq

def launch (p : Ten) : Sheet :=
  ⟨0, p.p12, p.p13, p.p14, p.p15, 0, p.p23, p.p24, p.p25, 0, p.p34, p.p35, 0, p.p45, 0⟩

-- A is five-path adjacency. Exterior indices have zero value.
def tick (h : Sheet) : Sheet :=
  ⟨
   (h.h12 + h.h12) / 4,
   (h.h22 + h.h11 + h.h13) / 4,
   (h.h23 + h.h12 + h.h14) / 4,
   (h.h24 + h.h13 + h.h15) / 4,
   (h.h25 + h.h14) / 4,
   (h.h12 + h.h23 + h.h12 + h.h23) / 4,
   (h.h13 + h.h33 + h.h22 + h.h24) / 4,
   (h.h14 + h.h34 + h.h23 + h.h25) / 4,
   (h.h15 + h.h35 + h.h24) / 4,
   (h.h23 + h.h34 + h.h23 + h.h34) / 4,
   (h.h24 + h.h44 + h.h33 + h.h35) / 4,
   (h.h25 + h.h45 + h.h34) / 4,
   (h.h34 + h.h45 + h.h34 + h.h45) / 4,
   (h.h35 + h.h55 + h.h44) / 4,
   (h.h45 + h.h45) / 4⟩

def packet (p : Ten) : Ten :=
  let a := tick (launch p)
  let b := tick a
  let c := tick b
  let d := tick c
  ⟨2*a.h11, 2*a.h22, 2*a.h33, 8*b.h11, 8*b.h22, 32*c.h11,
    32*c.h22, 32*c.h33, 128*d.h11, 128*d.h22⟩

def decode : Ten → Ten
  | ⟨a,b,c,d,e,f,g,i,j,k⟩ =>
    ⟨a, d, f-2*a-3*b, j-d-4*e, b-a, e-2*d,
      4*a+3*b-3*c-3*f+g, a-b+c, 4*d-j+k/4, -3*a+2*f-g+i/3⟩

-- Both directions matter. An arbitrary wrong packet still round-trips.
theorem recover (p : Ten) : decode (packet p) = p := by
  apply Ten.ext <;> simp only [packet, launch, tick, decode] <;> grind

theorem onto (p : Ten) : packet (decode p) = p := by
  cases p
  apply Ten.ext <;> simp only [packet, launch, tick, decode] <;> grind

theorem unique (p q : Ten) (h : packet p = packet q) : p = q := by
  have u := congrArg decode h
  simpa only [recover] using u

theorem launchRecover (p q : Ten) (h : tick (launch p) = tick (launch q)) : p = q := by
  apply unique
  unfold packet
  rw [h]

-- A previous positive-age sheet is unique even in the larger symmetric space.
theorem laterRecover (h k : Sheet) (u : tick (tick h) = tick (tick k)) : tick h = tick k := by
  simp only [tick, Sheet.mk.injEq] at u ⊢
  grind

def after : Nat → Sheet → Sheet
  | 0, h => h
  | n+1, h => after n (tick h)

theorem afterLast (n : Nat) (h : Sheet) : after (n+1) h = tick (after n h) := by
  induction n generalizing h with
  | zero => rfl
  | succ n ih => exact ih (tick h)

theorem fixedAge (n : Nat) (p q : Ten)
    (u : after n (launch p) = after n (launch q)) : p = q := by
  induction n with
  | zero =>
    apply launchRecover
    exact congrArg tick u
  | succ n ih =>
    cases n with
    | zero => exact launchRecover p q u
    | succ n =>
      rw [afterLast (n+1), afterLast (n+1), afterLast n, afterLast n] at u
      apply ih
      rw [afterLast, afterLast]
      exact laterRecover _ _ u

def W (r : Rat) : Ten := ⟨r,0,-r,0,0,0,-r,0,0,r⟩
def V (r : Rat) : Ten := ⟨0,r,0,-r,0,-r,0,0,r,0⟩

theorem one (r : Rat) : tick (launch (V (4*r))) = launch (W r) := by
  apply Sheet.ext <;> simp only [V, W, launch, tick] <;> grind

theorem two (r : Rat) : tick (tick (launch (W (4*r)))) = launch (W r) := by
  apply Sheet.ext <;> simp only [W, launch, tick] <;> grind

theorem evenAge (k : Nat) (r : Rat) :
    after (2*k) (launch (W (4^k*r))) = launch (W r) := by
  induction k with
  | zero => simp [after]
  | succ k ih =>
    rw [show 2*(k+1) = 2*k+1+1 by omega, after, after,
      show (4:Rat)^(k+1)*r=4*(4^k*r) by rw [Rat.pow_succ]; grind, two]
    exact ih

theorem oddAge (k : Nat) (r : Rat) :
    after (2*k+1) (launch (V (4*(4^k*r)))) = launch (W r) := by
  rw [after, one, evenAge]

theorem rival :
    let h := launch (V 4)
    let k := tick (launch (W 4))
    h ≠ k ∧ tick h = tick k := by decide +kernel

-- A deterministic miswiring can produce a valid packet for a different launch.
theorem miswire (actual : Ten → Ten) (p : Ten) (e : actual p ≠ packet p) :
    ∃ q, q ≠ p ∧ actual p = packet q := by
  refine ⟨decode (actual p), ?_, (onto _).symm⟩
  intro f
  apply e
  exact (onto _).symm.trans (congrArg packet f)

theorem noCheck (ok : Ten → Prop) (complete : ∀ p, ok (packet p)) (z : Ten) : ok z := by
  simpa only [onto] using complete (decode z)

theorem powUnique (i j : Nat) (h : (4:Rat)^i = 4^j) : i = j := by
  have strict : ∀ (a b : Nat), a < b → (4:Rat)^a < 4^b := by
    intro a b
    induction b with
    | zero => omega
    | succ b ih =>
      intro e
      have pos : 0 < (4:Rat)^b := Rat.pow_pos (by decide)
      rw [Rat.pow_succ]
      by_cases p : a = b
      · rw [p]
        grind
      · have u := ih (by omega)
        grind
  by_cases p : i = j
  · exact p
  · rcases Nat.lt_or_gt_of_ne p with a|a
    · have f := strict i j a
      grind
    · have f := strict j i a
      grind

def start (n : Nat) (r : Rat) : Ten :=
  if n%2=0 then W (4^(n/2)*r) else V (4*(4^(n/2)*r))

theorem shared (n : Nat) (r : Rat) :
    after n (launch (start n r)) = launch (W r) := by
  unfold start
  split
  · conv => lhs; arg 1; rw [show n = 2*(n/2) by omega]
    exact evenAge _ _
  · conv => lhs; arg 1; rw [show n = 2*(n/2)+1 by omega]
    exact oddAge _ _

theorem distinct (m n : Nat) {r : Rat} (hr : 0 < r)
    (h : start m r = start n r) : m = n := by
  have p : 0 < (4:Rat)^(m/2) := Rat.pow_pos (by decide)
  have q : 0 < (4:Rat)^(n/2) := Rat.pow_pos (by decide)
  have pp := Rat.mul_pos p hr
  have qq := Rat.mul_pos q hr
  have cancel : (4:Rat)^(m/2)*r = 4^(n/2)*r → m/2=n/2 := by
    intro e
    apply powUnique
    have d : ((4:Rat)^(m/2) - 4^(n/2))*r = 0 := by grind
    rw [Rat.mul_eq_zero] at d
    grind
  unfold start at h
  split at h <;> split at h <;> simp only [W, V, Ten.mk.injEq] at h <;> grind

-- The extra label must itself separate every allowed age on this family.
theorem ageLower {R : Type} (tag : Nat → Ten → R) (read : Sheet → R → Ten)
    (ok : ∀ n p, read (after n (launch p)) (tag n p) = p)
    (m n : Nat) {r : Rat} (hr : 0 < r)
    (same : tag m (start m r) = tag n (start n r)) : m = n := by
  apply distinct m n hr
  have a := ok m (start m r)
  have b := ok n (start n r)
  rw [shared, same] at a
  rw [shared] at b
  exact a.symm.trans b

#print axioms miswire
#print axioms noCheck
#print axioms powUnique
#print axioms shared
#print axioms distinct
#print axioms ageLower

#print axioms recover
#print axioms onto
#print axioms unique
#print axioms launchRecover
#print axioms laterRecover
#print axioms fixedAge
#print axioms one
#print axioms two
#print axioms evenAge
#print axioms oddAge
#print axioms rival
end SixBins
