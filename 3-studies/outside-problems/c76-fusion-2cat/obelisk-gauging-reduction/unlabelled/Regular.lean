import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport

/- The free two-site boundary, in the signed permutation basis of arrows.
   No decomposition into simple lines enters the trace. -/
namespace Regular
open ObeliskV6.Bridges
open QuaternionClass (Q mul x y)
open CosetTransport (powI site factor)
open Obelisk.Readings.ClosureMemory (E prod)
set_option maxHeartbeats 16000000
set_option maxRecDepth 12000

def inv (g : Q) := mul (mul g g) g
def side (a : Q) := y a == 1
def offset (a b : Q) := side a ^^ side b
def rel (a b : Q) := mul (inv a) b
def beta (t e : Bool) (g a : Q) := t && e && (x g == 1) && (x a == 1)
def sg (b : Bool) : Int := if b then -1 else 1

theorem wall : ∀ t l p e g a, CosetTransport.B t l (p ^^ e) g a % 4 =
    (CosetTransport.B t l p g a + 2 * (beta t e g a).toNat) % 4 := by
  have h : ∀ t e g a, factor t e g a = 2 * (beta t e g a).toNat := by decide +kernel
  intro t l p e g a
  rw [CosetTransport.multiplier,h]

-- Entry R[p,q] uses every arrow a of source seed 0 and target p, for both q.
theorem free_row : ∀ a g n, side (mul g a) = site (side a) g ∧
    side (mul a (powI n)) = side a := by decide +kernel

theorem projective : ∀ t e g h a,
    (beta t e h a ^^ beta t e g (mul h a)) =
    (beta t e g h ^^ beta t e (mul g h) a) := by decide +kernel

-- Right twisted translation is an actual endomorphism, commuting with the left action.
theorem natural : ∀ t e g a n,
    mul g (mul a (powI n)) = mul (mul g a) (powI n) ∧
    (beta t e a (powI n) ^^ beta t e g (mul a (powI n))) =
    (beta t e g a ^^ beta t e (mul g a) (powI n)) := by decide +kernel

def left (t : Bool) (g a b : Q) :=
  beta t (offset a b) g a ^^ beta t (offset a b) g b
def linkSign (t : Bool) (h a b : Q) :=
  beta t (offset a b) a h ^^ beta t (offset a b) (mul b (inv h)) h
def dest (h d : Q) := mul (mul (inv h) d) (inv h)
def signBit (t : Bool) (h d : Q) := t && side d && (x h == 1)
def sectionBit (t : Bool) (a b : Q) := left t a 0 (rel a b)
abbrev V := Q → Int
abbrev Paths := Q → Q → Int
def lift (t : Bool) (v : V) : Paths := fun a b => sg (sectionBit t a b) * v (rel a b)
def invariant (t : Bool) (f : Paths) :=
  ∀ g a b, f (mul g a) (mul g b) = sg (left t g a b) * f a b
def restrict (f : Paths) : V := f 0
def paired (t : Bool) (h : Q) (f : Paths) : Paths := fun a b =>
  sg (linkSign t h a b) * f (mul a h) (mul b (inv h))
def reduced (t : Bool) (h : Q) (v : V) : V := fun d =>
  sg (signBit t h d) * v (dest h d)

theorem slice : ∀ a b, mul a 0 = a ∧ mul a (rel a b) = b ∧ rel 0 b = b := by
  decide +kernel
theorem extend (t : Bool) (v : V) : restrict (lift t v) = v := by
  funext d
  have z : ∀ t d, sectionBit t 0 d = false := by decide +kernel
  simp [restrict,lift,z,(slice 0 d).2.2,sg]
theorem unique (t : Bool) (f : Paths) (hf : invariant t f) : lift t (restrict f) = f := by
  funext a b
  have h := hf a 0 (rel a b)
  rw [(slice a b).1,(slice a b).2.1] at h
  exact h.symm

theorem transported : ∀ t g a b,
    rel (mul g a) (mul g b) = rel a b ∧
    sg (sectionBit t (mul g a) (mul g b)) = sg (left t g a b) * sg (sectionBit t a b) := by
  decide +kernel
theorem vacuum (t : Bool) (v : V) : invariant t (lift t v) := by
  intro g a b
  obtain ⟨e,k⟩ := transported t g a b
  simp only [lift,k,e,Int.mul_assoc]

theorem descend : ∀ t n a b,
    let h := powI n
    rel (mul a h) (mul b (inv h)) = dest h (rel a b) ∧
    sg (linkSign t h a b) * sg (sectionBit t (mul a h) (mul b (inv h))) =
    sg (sectionBit t a b) * sg (signBit t h (rel a b)) := by decide +kernel
theorem intertwine (t : Bool) (n : Fin 4) (v : V) :
    paired t (powI n) (lift t v) = lift t (reduced t (powI n) v) := by
  funext a b
  obtain ⟨e,k⟩ := descend t n a b
  simp only [paired,lift,reduced,e,← Int.mul_assoc,k]

def diag (t : Bool) (h d : Q) : Int :=
  if dest h d = d then sg (signBit t h d) else 0
def basis (d : Q) : V := fun c => if c = d then 1 else 0
theorem diagonal (t : Bool) (h d : Q) : reduced t h (basis d) d = diag t h d := by
  unfold reduced basis diag
  split <;> simp
def tr (t : Bool) (n : Fin 4) : Int :=
  ((List.finRange 8).map (diag t (powI n))).sum
def aggregate (t : Bool) : Int := ((List.finRange 4).map (tr t)).sum / 4
theorem character_free : ∀ t n, tr t n =
    if n.val % 2 = 0 then 8 else if t then -4 else 4 := by decide +kernel
theorem answer : ∀ t, aggregate t = (if t then 2 else 6) := by decide +kernel

-- Even the choice of an odd translation is unnecessary. The full stabilizer
-- acts through an involution. These finite identities give the Reynolds projector.
theorem representation : ∀ t (m n : Fin 4) d,
    let h := powI m
    let k := powI n
    dest k (dest h d) = dest (powI (m+n)) d ∧
    sg (signBit t h d) * sg (signBit t k (dest h d)) = sg (signBit t (powI (m+n)) d) := by
  decide +kernel
theorem action (t : Bool) (m n : Fin 4) (v : V) :
    reduced t (powI m) (reduced t (powI n) v) = reduced t (powI (m+n)) v := by
  funext d
  obtain ⟨e,k⟩ := representation t m n d
  simp only [reduced,e,← Int.mul_assoc,k]
theorem unit_action (t : Bool) (v : V) : reduced t (powI 0) v = v := by
  have r : ∀ t d, dest (powI 0) d = d ∧ sg (signBit t (powI 0) d) = 1 := by decide +kernel
  funext d
  simp [reduced,(r t d).1,(r t d).2]
def twice (t : Bool) (v : V) : V := fun d => v d + reduced t (powI 1) v d
theorem even_action (t : Bool) (v : V) : reduced t (powI 2) v = v := by
  have r : ∀ t d, dest (powI 2) d = d ∧ sg (signBit t (powI 2) d) = 1 := by decide +kernel
  funext d
  simp [reduced,(r t d).1,(r t d).2]
theorem projector (t : Bool) (v : V) (d : Q) :
    twice t (twice t v) d = 2 * twice t v d := by
  have h := congrFun (action t 1 1 v) d
  rw [show (1 + 1 : Fin 4) = 2 from rfl,even_action] at h
  simp only [twice,reduced,Int.mul_add] at h ⊢
  omega
theorem mean (t : Bool) (v : V) (d : Q) :
    ((List.finRange 4).map (fun n => reduced t (powI n) v d)).sum = 2 * twice t v d := by
  have r : reduced t (powI 3) v = reduced t (powI 1) v := by
    rw [show (3 : Fin 4) = 1 + 2 from rfl, ← action, even_action]
  change reduced t (powI 0) v d + (reduced t (powI 1) v d +
    (reduced t (powI 2) v d + (reduced t (powI 3) v d + 0))) = _
  rw [unit_action,even_action,r]
  unfold twice
  omega

-- Unlinked regular powers. With a freely chosen first arrow, left translation
-- has no fixed point unless g is the unit. The sign on the unit is trivial.
def cyc (t : Bool) (g start prev : Q) : List Q → Bool
  | [] => beta t (offset prev start) g prev
  | a::w => beta t (offset prev a) g prev ^^ cyc t g start a w
def fixed (g : Q) : List Q → Bool
  | [] => true
  | a::w => (mul g a == a) && fixed g w
def contribution (t : Bool) (a : Q) (w : List Q) : Int :=
  ((List.finRange 8).map (fun g =>
    if fixed g (a::w) then sg (cyc t g a a w) else 0)).sum
theorem neutral (t : Bool) (a b : Q) (w : List Q) : cyc t 0 a b w = false := by
  have z : ∀ t e b, beta t e 0 b = false := by decide +kernel
  induction w generalizing b with
  | nil => simp [cyc,z]
  | cons c w ih => simp [cyc,z,ih]
theorem free_trace (t : Bool) (a : Q) (w : List Q) : contribution t a w = 1 := by
  have free : ∀ g a, mul g a = a ↔ g = 0 := by decide +kernel
  have u : fixed 0 w = true := by
    induction w with
    | nil => rfl
    | cons b w ih => simp [fixed,ih,(QuaternionClass.one_mul b).1]
  have r (g : Q) : (if fixed g (a::w) then sg (cyc t g a a w) else 0) =
      (if g = 0 then 1 else 0) := by
    by_cases h : g = 0
    · subst g; simp [fixed,u,neutral,sg,(QuaternionClass.one_mul a).1]
    · simp [fixed,free,h]
  simp only [contribution,r]
  decide +kernel

def total : Nat → (List Q → Int) → Int
  | 0,f => f []
  | n+1,f => ((List.finRange 8).map (fun b => total n (fun w => f (b::w)))).sum
theorem sum_const (n : Nat) (f : List Q → Int) (hf : ∀ w, f w = 1) :
    total n f = 8^n := by
  induction n generalizing f with
  | zero => exact (hf []).trans (by decide +kernel)
  | succ n ih =>
    have s (b : Q) : total n (fun w => f (b::w)) = 8^n := ih _ (fun _ => hf _)
    simp only [total,s,Int.pow_succ]
    rw [show List.finRange 8 = [0,1,2,3,4,5,6,7] from rfl]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    omega

def ordinary (t : Bool) (n : Nat) : Int :=
  ((List.finRange 8).map (fun a => total n (contribution t a))).sum / 8
theorem plain (t : Bool) (n : Nat) : ordinary t n = 8^n := by
  have s (a : Q) := sum_const n _ (free_trace t a)
  simp only [ordinary,s]
  rw [show List.finRange 8 = [0,1,2,3,4,5,6,7] from rfl]
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  omega

def Recovers {X Y : Type} (r : X → Y) (target : X → Bool) :=
  ∃ f : {y // ∃ x, r x = y} → Bool, ∀ x, f ⟨r x,x,rfl⟩ = target x
def bit (t : Bool) := decide (aggregate t < 4)
theorem decode : ∀ t, bit t = t := by decide +kernel
theorem blind : ¬ Recovers ordinary id := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true
    (by funext n; rw [plain,plain])
  contradiction
theorem minimum {Y : Type} (r : Bool → Y) :
    Recovers (fun t => (ordinary t,r t)) id ↔ r false ≠ r true := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have m := h false true (Prod.ext (by funext n; simp only [plain]) e)
    contradiction
  · intro h a b e
    have k : r a = r b := congrArg Prod.snd e
    cases a <;> cases b <;> simp_all
theorem repair : Recovers (fun t => (ordinary t,bit t)) id :=
  (minimum bit).mpr (by rw [decode,decode]; decide +kernel)
theorem weighted (a b c d : Int) :
    (a * tr false 0 + b * tr false 1 + c * tr false 2 + d * tr false 3 =
     a * tr true 0 + b * tr true 1 + c * tr true 2 + d * tr true 3) ↔ b+d = 0 := by
  change (a*8 + b*4 + c*8 + d*4 = a*8 + b*(-4) + c*8 + d*(-4)) ↔ _
  omega

-- An anonymous simple, even a fresh tuple of arbitrary length, can be confined
-- to rotations. Every multiplication word then has exactly the same value.
def run (t : Bool) : List E → E
  | [] => 0
  | a::w => prod t a (run t w)
theorem trapped (w : List E) (h : ∀ a ∈ w, a.val < 4) :
    run false w = run true w := by
  have same : ∀ a b : E, a.val < 4 → prod false a b = prod true a b := by decide +kernel
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [run,run,ih (fun b k => h b (by simp [k])),same a _ (h a (by simp))]
theorem hidden :
    ¬ Recovers (fun z : Bool × E => fun n => run z.1 (List.replicate n z.2) == 0) Prod.fst := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (false,1) (true,1)
  have k (n : Nat) := trapped (List.replicate n 1) (by
    intro a r
    have m := (List.mem_replicate.mp r).2
    subst a; decide +kernel)
  have u := e (by funext n; simp only [k])
  contradiction

-- A rotation of a closed chain permutes its directed edges. If the rotation
-- followed by g fixes the chain, its multiset of directed edges is g-invariant.
abbrev Arc := Q × Q
def move (g : Q) (p : Arc) : Arc := (mul g p.1,mul g p.2)
def weight (t : Bool) (g : Q) (p : Arc) := beta t (offset p.1 p.2) g p.1
def mark (t : Bool) (g : Q) (p : Arc) :=
  weight t g p && (p.1.val >= 4)
def parity (f : Arc → Bool) : List Arc → Bool
  | [] => false
  | p::w => f p ^^ parity f w
theorem permute (f : Arc → Bool) {u v : List Arc} (h : u.Perm v) :
    parity f u = parity f v := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [parity,ih]
  | swap a b w => simp only [parity,Bool.xor_left_comm]
  | trans _ _ ih ik => exact ih.trans ik

theorem sign_pair : ∀ t g a b,
    weight t g (a,b) = (mark t g (a,b) ^^ mark t g (move g (move g (a,b)))) := by
  decide +kernel
theorem cancel (t : Bool) (g : Q) (w : List Arc) :
    parity (weight t g) w =
    (parity (mark t g) w ^^ parity (mark t g) ((w.map (move g)).map (move g))) := by
  induction w with
  | nil => rfl
  | cons p w ih =>
    rcases p with ⟨a,b⟩
    simp only [List.map_cons,parity,sign_pair t g a b,ih]
    exact (by decide +kernel : ∀ a b c d : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

theorem rotate_blind (t : Bool) (g : Q) (w : List Arc)
    (h : w.Perm (w.map (move g))) : parity (weight t g) w = false := by
  rw [cancel,← permute _ (h.trans (h.map (move g))),Bool.xor_self]

-- Matrix of all two-slot insertions B_n and inverse B_m on the vacuum slice.
def entry (t : Bool) (n m : Fin 4) (d : Q) : Int :=
  let a := powI n
  let b := mul d (inv (powI m))
  let e := side d
  if rel a b = d then sg (beta t e b (powI m) ^^ sectionBit t a b) else 0
def pairTrace (t : Bool) (n m : Fin 4) : Int :=
  ((List.finRange 8).map (entry t n m)).sum
theorem on_link : ∀ t n, pairTrace t n n = tr t n := by decide +kernel
theorem full_matrix : ∀ n m,
    pairTrace false n m - pairTrace true n m =
    (if n = m ∧ n.val%2 = 1 then 8 else 0) := by decide +kernel
theorem single_slot : ∀ n,
    pairTrace false 0 n = pairTrace true 0 n ∧ pairTrace false n 0 = pairTrace true n 0 := by
  decide +kernel
theorem one_copy : ∀ t n a,
    beta t false a (powI n) = false ∧ left t a 0 0 = false := by decide +kernel

def functional (t : Bool) (c : Fin 4 → Fin 4 → Int) : Int :=
  ((List.finRange 4).map (fun n =>
    ((List.finRange 4).map (fun m => c n m * pairTrace t n m)).sum)).sum
theorem response (c : Fin 4 → Fin 4 → Int) :
    functional false c - functional true c = 8 * (c 1 1 + c 3 3) := by
  have tab : ∀ t (n m : Fin 4), pairTrace t n m =
      if n.val%2 = 0 then (if n = m then 8 else 0)
      else if n = m then (if t then -4 else 4) else if m.val%2 = 1 then 4 else 0 := by
    decide +kernel
  simp only [functional,show List.finRange 4 = [0,1,2,3] from rfl,List.map_cons,
    List.map_nil,List.sum_cons,List.sum_nil,tab]
  simp [show (3 : Fin 4).val = 3 by rfl]
  omega
theorem detects_iff (c : Fin 4 → Fin 4 → Int) :
    Recovers (fun t => (ordinary t,functional t c)) id ↔ c 1 1 + c 3 3 ≠ 0 := by
  rw [minimum]
  have h := response c
  omega


-- Matrix coefficients of an arbitrary endomorphism in the free arrow basis.
-- All coefficients are forced by the column at the seed on each offset.
def EndLaw (t : Bool) (A : Bool → Q → Q → Int) :=
  (∀ e a b, side a ≠ side b → A e a b = 0) ∧
  ∀ e g a b, A e (mul g a) (mul g b) =
    sg (beta t e g a ^^ beta t e g b) * A e a b
theorem expansion {t : Bool} {A : Bool → Q → Q → Int} (h : EndLaw t A)
    (e : Bool) (a b : Q) :
    A e a b = if side a = side b then sg (beta t e a (rel a b)) * A e 0 (rel a b)
      else 0 := by
  split
  · have p := h.2 e a 0 (rel a b)
    have z : ∀ t e a, beta t e a 0 = false := by decide +kernel
    rw [(slice a b).1,(slice a b).2.1,z,Bool.false_xor] at p
    exact p
  · apply h.1; assumption
theorem spans : ∀ a b, side a = side b ↔ ∃ n, rel a b = powI n := by decide +kernel
def translate (t : Bool) (n : Fin 4) (e : Bool) (a b : Q) : Int :=
  if mul a (powI n) = b then sg (beta t e a (powI n)) else 0
theorem translations (t : Bool) (n : Fin 4) : EndLaw t (translate t n) := by
  constructor
  · intro e a b h
    have r := (free_row a 0 n).2
    unfold translate
    split
    · next he => exact False.elim (h (he ▸ r.symm))
    · rfl
  · intro e g a b
    have c : ∀ g a b, mul g a = mul g b ↔ a = b := by decide +kernel
    have q := natural t e g a n
    simp only [translate,← q.1,c]
    split
    · next he =>
      subst b
      exact (by decide +kernel : ∀ t e g a n,
        sg (beta t e (mul g a) (powI n)) =
        sg (beta t e g a ^^ beta t e g (mul a (powI n))) * sg (beta t e a (powI n))) t e g a n
    · simp

def balanced (t : Bool) (v : V) := ∀ n, reduced t (powI n) v = v
theorem equalizer (t : Bool) (v : V) :
    balanced t v ↔ ∀ d, twice t v d = 2 * v d := by
  constructor
  · intro h d; unfold twice; rw [h 1]; omega
  · intro h
    have p : reduced t (powI 1) v = v := by
      funext d
      have k := h d
      unfold twice at k
      omega
    intro n
    have k : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := (by decide +kernel :
      ∀ n : Fin 4, n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3) n
    rcases k with rfl|rfl|rfl|rfl
    · exact unit_action t v
    · exact p
    · exact even_action t v
    · rw [show (3 : Fin 4) = 1+2 from rfl,← action,even_action,p]
theorem image_balanced (t : Bool) (v : V) : balanced t (twice t v) :=
  (equalizer t _).mpr (projector t v)


-- Inserting B_h and B_k^{-1} multiplies entry (h,k) by z_h / z_k.
-- Only (1,3) and (3,1) are nonzero off the diagonal. Use independent
-- formal integer coordinates for Re(z_1/z_3), Im(z_1/z_3). Testing just
-- the three actual phases 1, -1 and i is already decisive.
def calibrated (t : Bool) (c : Fin 4 → Fin 4 → Int) (u v : Int) : Int × Int :=
  (functional t c + 4 * ((c 1 3 + c 3 1) * (u - 1)), 4 * ((c 1 3 - c 3 1) * v))
theorem phase_free (t : Bool) (c : Fin 4 → Fin 4 → Int) :
    (calibrated t c 1 0 = calibrated t c (-1) 0 ∧
      calibrated t c 1 0 = calibrated t c 0 1) ↔ (c 1 3 = 0 ∧ c 3 1 = 0) := by
  simp only [calibrated,Prod.mk.injEq]
  simp
  omega
theorem immune (t : Bool) (c : Fin 4 → Fin 4 → Int) (h : c 1 3 = 0 ∧ c 3 1 = 0)
    (u v : Int) : calibrated t c u v = (functional t c,0) := by
  simp [calibrated,h.1,h.2]
theorem independent_collision :
    calibrated false (fun _ _ => 1) (-1) 0 = (16,0) ∧
    calibrated true (fun _ _ => 1) 1 0 = (16,0) := by decide +kernel

-- A basis-independent test asks if acting on the first or second slot
-- gives the same result for every endomorphism. Work with pullbacks.
def leg (t : Bool) (f : Paths) (a b : Q) (n : Fin 4) (second : Bool) : Int :=
  let h := powI n
  if second then sg (beta t (offset a b) b h) * f a (mul b h)
  else sg (beta t (offset a b) a h) * f (mul a h) b

theorem sign_move (u w : Bool) (a b : Int) :
    sg u * a = sg w * b ↔ sg (u ^^ w) * a = b := by
  cases u <;> cases w <;> simp [sg] <;> omega

theorem sew (t : Bool) (f : Paths) (n : Fin 4) :
    (∀ a b, leg t f a b n false = leg t f a b n true) ↔
      paired t (powI n) f = f := by
  have p : ∀ a b n, offset a (mul b (powI n)) = offset a b ∧
      mul (mul b (powI n)) (inv (powI n)) = b ∧
      mul (mul b (inv (powI n))) (powI n) = b := by decide +kernel
  constructor
  · intro h
    funext a b
    have z := h a (mul b (inv (powI n)))
    have r : ∀ a b n, offset a (mul b (inv (powI n))) = offset a b := by decide +kernel
    simp only [leg,Bool.false_eq_true,ite_false,ite_true,r,(p a b n).2.2,sign_move] at z
    exact z
  · intro h a b
    have z := congrFun (congrFun h a) (mul b (powI n))
    simp only [paired,linkSign,(p a b n).1,(p a b n).2.1] at z
    simp only [leg,Bool.false_eq_true,ite_false,ite_true,sign_move]
    exact z

def slot (t : Bool) (f : Paths) (c : Bool → Fin 4 → Int) (a b : Q) (s : Bool) :=
  ((List.finRange 4).map (fun n => c (offset a b) n * leg t f a b n s)).sum
def equalSlots (t : Bool) (f : Paths) :=
  ∀ c a b, slot t f c a b false = slot t f c a b true

theorem pick (t : Bool) (f : Paths) (a b : Q) (s : Bool) (n : Fin 4) :
    slot t f (fun _ k => if k = n then 1 else 0) a b s = leg t f a b n s := by
  have k : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := (by decide +kernel :
    ∀ n : Fin 4, n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3) n
  rcases k with rfl|rfl|rfl|rfl <;>
    simp [slot,show List.finRange 4 = [0,1,2,3] from rfl]

theorem intrinsic (t : Bool) (v : V) :
    equalSlots t (lift t v) ↔ balanced t v := by
  constructor
  · intro h n
    have e : paired t (powI n) (lift t v) = lift t v := by
      apply (sew _ _ _).mp
      intro a b
      rw [← pick t _ a b false n,← pick t _ a b true n]
      apply h
    rw [intertwine] at e
    have z := congrArg restrict e
    rwa [extend,extend] at z
  · intro h c a b
    have same (n : Fin 4) : leg t (lift t v) a b n false = leg t (lift t v) a b n true :=
      (sew t (lift t v) n).mpr (by rw [intertwine,h n]) a b
    simp only [slot,same]

end Regular
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Regular.wall
#print axioms Regular.free_row
#print axioms Regular.projective
#print axioms Regular.natural
#print axioms Regular.slice
#print axioms Regular.extend
#print axioms Regular.unique
#print axioms Regular.transported
#print axioms Regular.vacuum
#print axioms Regular.descend
#print axioms Regular.intertwine
#print axioms Regular.diagonal
#print axioms Regular.character_free
#print axioms Regular.answer
#print axioms Regular.representation
#print axioms Regular.action
#print axioms Regular.unit_action
#print axioms Regular.even_action
#print axioms Regular.projector
#print axioms Regular.mean
#print axioms Regular.neutral
#print axioms Regular.free_trace
#print axioms Regular.sum_const
#print axioms Regular.plain
#print axioms Regular.decode
#print axioms Regular.blind
#print axioms Regular.minimum
#print axioms Regular.repair
#print axioms Regular.weighted
#print axioms Regular.trapped
#print axioms Regular.hidden
#print axioms Regular.permute
#print axioms Regular.sign_pair
#print axioms Regular.cancel
#print axioms Regular.rotate_blind
#print axioms Regular.on_link
#print axioms Regular.full_matrix
#print axioms Regular.single_slot
#print axioms Regular.one_copy
#print axioms Regular.response
#print axioms Regular.detects_iff
#print axioms Regular.expansion
#print axioms Regular.spans
#print axioms Regular.translations
#print axioms Regular.equalizer
#print axioms Regular.image_balanced
#print axioms Regular.phase_free
#print axioms Regular.immune
#print axioms Regular.independent_collision
#print axioms Regular.sign_move
#print axioms Regular.sew
#print axioms Regular.pick
#print axioms Regular.intrinsic
