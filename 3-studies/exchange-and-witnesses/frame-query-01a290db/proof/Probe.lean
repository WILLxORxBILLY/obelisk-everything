import Obelisk
import Obelisk.Readings.WitnessExchange
import ForceDictionary
open ObeliskDictionary
namespace FrameQuery
set_option maxHeartbeats 6000000

-- A general bridge from the guarded blindness theorem to frame invariance.
open Obelisk.Readings.WitnessExchange in
theorem noLeak {X : Type} (B : X → X → Bool) (p h : X) (g : X → X)
    (q : X → Bool) (hidden : ∀ x, blind B p h x (g x))
    (generated : ∀ x y, record B p h x = record B p h y → q x = q y) :
    ∀ x, q x = q (g x) :=
  fun x => generated x (g x) ((blind_iff B p h x (g x)).mp (hidden x))

-- Coordinates: neutral slot, first nonzero charge (0=E,1=M,2=F), product orientation.
abbrev I := Fin 3
abbrev X := I × I × Bool
def dir (x : X) := x.2.2
def next (a : I) (s : Bool) : I := if s then a+1 else a+2
def rotate (a : I) (s : Bool) := next a (!s)
def step (i : Bool) (x : X) : X :=
  let (p,a,s) := x
  if i then
    if p = 0 then (0,rotate a s,s) else (if p = 1 then 2 else 1,a,s)
  else
    if p = 2 then (2,rotate a s,s) else (if p = 0 then 1 else 0,a,s)
def frame (c : I) (x : X) : X := (x.1, c+c-x.2.1, !dir x)
def cubic (i : Bool) (x : X) := step i (step i (step i x))
def rotAll (x : X) :=
  step true (step false (step true (step false (step true (step false x)))))
-- Charge masks are E=(1,0), M=(0,1), F=(1,1).
abbrev P := Bool × Bool
def Z : P := (false,false)
def atom (a : I) : P := if a = 0 then (true,false) else if a = 1 then (false,true) else (true,true)
def pair (a b : P) := otherBit (changeBit a.1 b.2) (changeBit a.2 b.1)
def turn (a b : P) : P := if pair a b then (otherBit a.1 b.1,otherBit a.2 b.2) else b
def triple (x : X) : P × P × P :=
  let u := atom x.2.1
  let v := atom (next x.2.1 (dir x))
  if x.1 = 0 then (Z,u,v) else if x.1 = 1 then (u,Z,v) else (u,v,Z)
def chi (t : P × P × P) := pair (atom 2) (turn t.1 (turn t.2.1 (turn t.2.2 (atom 0))))
def crossing (i : Bool) (t : P × P × P) : P × P × P :=
  if i then (t.1,turn t.2.1 t.2.2,t.2.1) else (turn t.1 t.2.1,t.1,t.2.2)
theorem coordinates : ∀ p a : I, ∀ s : Bool,
    let x := (p,a,s)
    let t := triple x
    chi t = s ∧
    (∀ i : Bool, triple (step i x) = crossing i t) ∧
    (∀ c : I, triple (frame c x) =
      (turn (atom c) t.1,turn (atom c) t.2.1,turn (atom c) t.2.2)) := by decide +kernel
theorem laws : ∀ p a : I, ∀ s : Bool,
    let x := (p,a,s)
    (∀ i : Bool, dir (step i x) = s ∧
      (∀ c : I, frame c (step i x) = step i (frame c x))) ∧
    (∀ c : I, frame c (frame c x) = x) := by decide +kernel

variable {R : Type}
def Stable (q : X → R) := ∀ i x y, q x = q y → q (step i x) = q (step i y)
def Fixed (q : X → R) (c : I) := ∀ x, q x = q (frame c x)
def Sees (q : X → R) := ∀ x y, q x = q y → dir x = dir y

-- Cubing one crossing solely transposes the position of the neutral.
theorem cube : ∀ p a : I, ∀ s : Bool,
    cubic false (p,a,s) = (if p = 0 then 1 else if p = 1 then 0 else 2,a,s) ∧
    cubic true (p,a,s) = (if p = 2 then 1 else if p = 1 then 2 else 0,a,s) := by decide +kernel
def swapAway (p : I) (x : X) :=
  if p = 0 then cubic true x else if p = 2 then cubic false x
  else cubic false (cubic true (cubic false x))
theorem away : ∀ p q a b : I, ∀ s t : Bool,
    swapAway p (p,a,s) = (p,a,s) ∧
    (swapAway q (p,a,s)).1 = (swapAway p (q,b,t)).1 ∧
    dir (swapAway q (p,a,s)) = s ∧ dir (swapAway p (q,b,t)) = t := by decide +kernel
theorem shift (q : X → R) (h : Stable q) (p : I) (x y : X) (e : q x = q y) :
    q (swapAway p x) = q (swapAway p y) := by
  have k : ∀ i x y, q x = q y → q (cubic i x) = q (cubic i y) :=
    fun i u v f => h i _ _ (h i _ _ (h i u v f))
  unfold swapAway
  split
  · exact k true x y e
  · split
    · exact k false x y e
    · exact k false _ _ (k true _ _ (k false x y e))
theorem aligned : ∀ p a b : I, ∀ s t : Bool, s ≠ t → ∃ c : I, frame c (p,a,s) = (p,b,t) := by
  decide +kernel
theorem align (q : X → R) (h : Stable q) (x y : X) (e : q x = q y) (d : dir x ≠ dir y) :
    ∃ c : I, ∃ z : X, q z = q (frame c z) := by
  rcases x with ⟨p,a,s⟩
  rcases y with ⟨r,b,t⟩
  have f := shift q h p _ _ e
  have g := shift q h r _ _ e
  rw [(away p r a b s t).1] at f
  rw [(away r p b a t s).1] at g
  have eq := g.trans (e.symm.trans f)
  have aux : ∀ u v : X, u.1 = v.1 → dir u ≠ dir v → ∃ c : I, frame c u = v := by
    rintro ⟨l,i,j⟩ ⟨m,k,w⟩ hl hd
    change l = m at hl
    subst m
    exact aligned l i k j w hd
  obtain ⟨sp,ds,dt⟩ := (away p r a b s t).2
  obtain ⟨c,hc⟩ := aux _ _ sp (by rw [ds,dt]; exact d)
  refine ⟨c,swapAway r (p,a,s),?_⟩
  rw [hc]
  exact eq

def positions (x : X) : List X := [x,cubic false x,cubic true x,cubic false (cubic true x),cubic true (cubic false x)]
theorem position_hit : ∀ p a r : I, ∀ s : Bool, (r,a,s) ∈ positions (p,a,s) := by decide +kernel
theorem orbit_hit : ∀ p a b : I, ∀ s : Bool,
    let x := (p,a,s)
    (p,b,s) = x ∨ (p,b,s) = rotAll x ∨ (p,b,s) = rotAll (rotAll x) := by decide +kernel
theorem propagate (f : X → Prop) (h : ∀ i x, f x → f (step i x)) (x : X) (base : f x) :
    ∀ y : X, dir y = dir x → f y := by
  have k : ∀ i z, f z → f (cubic i z) := fun i z t => h i _ (h i _ (h i z t))
  have r : ∀ z, f z → f (rotAll z) := fun z t =>
    h true _ (h false _ (h true _ (h false _ (h true _ (h false z t)))))
  rcases x with ⟨p,a,s⟩
  rintro ⟨l,b,t⟩ ht
  change t = s at ht
  subst t
  have pos : f (l,a,s) := by
    have allp : ∀ z ∈ positions (p,a,s), f z := by
      intro z hz
      simp only [positions,List.mem_cons,List.not_mem_nil,or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact base
      · exact k false _ base
      · exact k true _ base
      · exact k false _ (k true _ base)
      · exact k true _ (k false _ base)
    exact allp _ (position_hit p a l s)
  rcases orbit_hit l a b s with m | m | m
  · rw [m]; exact pos
  · rw [m]; exact r _ pos
  · rw [m]; exact r _ (r _ pos)

theorem dichotomy (q : X → R) (h : Stable q) : (¬ Sees q) ↔ ∃ c, Fixed q c := by
  constructor
  · intro n
    have bad : ∃ x y, q x = q y ∧ dir x ≠ dir y :=
      Classical.byContradiction fun no => n (fun x y e =>
        Classical.byContradiction fun d => no ⟨x,y,e,d⟩)
    obtain ⟨x,y,e,d⟩ := bad
    obtain ⟨c,z,hz⟩ := align q h x y e d
    have preserve : ∀ i u, q u = q (frame c u) → q (step i u) = q (frame c (step i u)) := by
      rintro i ⟨p,a,s⟩ he
      rw [((laws p a s).1 i).2 c]
      exact h i _ _ he
    refine ⟨c,?_⟩
    intro y
    have all := propagate (fun u => q u = q (frame c u)) preserve z hz
    by_cases m : dir y = dir z
    · exact all y m
    · have k : dir (frame c y) = dir z := by
        change (!dir y) = dir z
        exact (show ∀ u v : Bool, u ≠ v → (!u) = v by decide) _ _ m
      have a := all _ k
      rw [(laws y.1 y.2.1 y.2.2).2 c] at a
      exact a.symm
  · rintro ⟨c,hc⟩ see
    have e := see (0,0,false) _ (hc (0,0,false))
    exact Bool.false_ne_true e

theorem flipTest {A : Type} (b : A → Bool) (f : A → A) (w x : A)
    (keep : ∀ u v, b u = b v → b (f u) = b (f v))
    (fixed : f w = w) (inv : f (f x) = x) : b (f x) = b x := by
  by_cases eq : b x = b w
  · have m := keep x w eq
    rw [fixed] at m
    exact m.trans eq.symm
  · by_cases hit : b (f x) = b w
    · have m := keep (f x) w hit
      rw [fixed,inv] at m
      exact False.elim (eq m)
    · exact (show ∀ a d e : Bool, a ≠ e → d ≠ e → a = d by decide) _ _ _ hit eq
theorem bare (q : X → Bool) (h : Stable q) (silent : ∀ a s, q (1,a,s) = false) :
    ∀ x, q x = false := by
  have k : ∀ i x y, q x = q y → q (cubic i x) = q (cubic i y) :=
    fun i u v f => h i _ _ (h i _ _ (h i u v f))
  have inv : ∀ (i : Bool) (p a : I) (s : Bool), cubic i (cubic i (p,a,s)) = (p,a,s) := by decide +kernel
  rintro ⟨p,a,s⟩
  have d : p = 0 ∨ p = 1 ∨ p = 2 := (show ∀ i : I, i = 0 ∨ i = 1 ∨ i = 2 by decide) p
  rcases d with m | m | m <;> subst p
  · have t := flipTest q (cubic false) (2,0,false) (0,a,s) (k false) (by decide) (inv _ _ _ _)
    rw [(cube 0 a s).1] at t
    exact t.symm.trans (silent a s)
  · exact silent a s
  · have t := flipTest q (cubic true) (0,0,false) (2,a,s) (k true) (by decide) (inv _ _ _ _)
    rw [(cube 2 a s).2] at t
    exact t.symm.trans (silent a s)

def grant (x : X) := changeBit (decide (x.1 ≠ 1)) (dir x)
theorem counter : Stable dir ∧ (∀ c, ¬ Fixed dir c) ∧ (∀ c, ¬ Fixed grant c) ∧
    (∀ (p a : I) (s : Bool), grant (p,a,s) = true → s = true) := by
  refine ⟨?_,?_,?_,?_⟩
  · rintro i ⟨p,a,s⟩ ⟨l,b,t⟩ e
    rw [((laws p a s).1 i).1,((laws l b t).1 i).1]
    exact e
  · intro c h
    exact Bool.false_ne_true (h (0,0,false))
  · intro c h
    exact Bool.false_ne_true (h (0,0,false))
  · decide +kernel

theorem forcedFrame (q : X → R) (h : Stable q) (hidden : ¬ Sees q)
    (a : X → Bool) (generated : ∀ x y, q x = q y → a x = a y) :
    ∃ c, Fixed a c := by
  obtain ⟨c,hc⟩ := (dichotomy q h).mp hidden
  exact ⟨c,fun x => generated x _ (hc x)⟩

theorem allOrMissing (q : X → R) (h : Stable q)
    (a : X → Bool) (generated : ∀ x y, q x = q y → a x = a y)
    (x : X) (yes : a x = true) (onlyOne : ∀ y, a y = true → dir y = dir x) : Sees q := by
  intro u v eq
  apply Classical.byContradiction
  intro d
  obtain ⟨c,hc⟩ := forcedFrame q h (fun sees => d (sees u v eq)) a generated
  have bad := onlyOne (frame c x) ((hc x).symm.trans yes)
  exact (show ∀ b : Bool, (!b) ≠ b by decide) (dir x) bad


def Eligible (x : X) : Bool := decide (x.1 ≠ 1)
def Generated (q : X → R) (b : X → Bool) := ∀ x y, q x = q y → b x = b y
def Incomplete (b : X → Bool) :=
  (∀ x, b x = true → Eligible x = true) ∧
  ∃ x, b x = true ∧ ∀ y, b y = true → dir y = dir x
theorem criterion (q : X → R) (h : Stable q) (site : Generated q Eligible) :
    (∃ b, Generated q b ∧ Incomplete b) ↔ Sees q := by
  constructor
  · rintro ⟨b,hb,_,x,hx,one⟩
    exact allOrMissing q h b hb x hx one
  · intro see
    refine ⟨grant,?_,?_,(0,0,true),rfl,?_⟩
    · intro x y e
      change changeBit (Eligible x) (dir x) = changeBit (Eligible y) (dir y)
      rw [site x y e,see x y e]
    · rintro ⟨p,a,s⟩ yes
      change changeBit (Eligible (p,a,s)) s = true at yes
      exact (show ∀ a b : Bool, changeBit a b = true → a = true by decide) _ _ yes
    · rintro ⟨p,a,s⟩ yes
      exact counter.2.2.2 p a s yes

theorem criterionFrame (q : X → R) (h : Stable q) (site : Generated q Eligible) :
    (¬ ∃ b, Generated q b ∧ Incomplete b) ↔ ∃ c, Fixed q c := by
  rw [criterion q h site,dichotomy q h]

theorem testOfQueries (q : X → R) (h : Stable q) (site : Generated q Eligible) :
    (∀ b, Generated q b → ∃ c, Fixed b c) ↔ ∃ c, Fixed q c := by
  constructor
  · intro k
    apply (criterionFrame q h site).mp
    rintro ⟨b,hb,_,x,hx,one⟩
    obtain ⟨c,e⟩ := k b hb
    exact (show ∀ y : Bool, (!y) ≠ y by decide) _ (one (frame c x) ((e x).symm.trans hx))
  · rintro ⟨c,hc⟩ b hb
    exact ⟨c,fun x => hb x _ (hc x)⟩
theorem slotFromFuture (q : X → R) (h : Stable q) (site : Generated q Eligible) :
    ∀ x y, q x = q y → x.1 = y.1 := by
  have locate : ∀ p a r b : I, ∀ s t : Bool,
      Eligible (p,a,s) = Eligible (r,b,t) →
      Eligible (step false (p,a,s)) = Eligible (step false (r,b,t)) → p = r := by decide +kernel
  rintro ⟨p,a,s⟩ ⟨r,b,t⟩ e
  exact locate p a r b s t (site _ _ e) (site _ _ (h false _ _ e))

def six (x : X) := (x.1,dir x)
theorem sharp (q : X → R) (h : Stable q) (site : Generated q Eligible)
    (bad : ∃ b, Generated q b ∧ Incomplete b) :
    ∀ x y, q x = q y → six x = six y :=
  fun x y e => Prod.ext (slotFromFuture q h site x y e) ((criterion q h site).mp bad x y e)
theorem attained : Stable six ∧ Generated six Eligible ∧ Sees six ∧
    (∀ v : I × Bool, six (v.1,0,v.2) = v) := by
  constructor
  · rintro i ⟨p,a,s⟩ ⟨r,b,t⟩ e
    change (p,s) = (r,t) at e
    obtain ⟨u,v⟩ := Prod.mk.inj e
    subst r
    subst t
    exact (show ∀ (j : Bool) (l m n : I) (d : Bool), six (step j (l,m,d)) = six (step j (l,n,d)) by decide +kernel) i p a b s
  · exact ⟨fun x y e => congrArg (fun p : I => decide (p ≠ 1)) (congrArg (fun z : I × Bool => z.1) e),
      fun x y e => (show (six x).2 = (six y).2 from congrArg Prod.snd e), fun _ => rfl⟩

end FrameQuery
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms FrameQuery.noLeak
#print axioms FrameQuery.coordinates
#print axioms FrameQuery.laws
#print axioms FrameQuery.cube
#print axioms FrameQuery.away
#print axioms FrameQuery.shift
#print axioms FrameQuery.aligned
#print axioms FrameQuery.align
#print axioms FrameQuery.position_hit
#print axioms FrameQuery.orbit_hit
#print axioms FrameQuery.propagate
#print axioms FrameQuery.dichotomy
#print axioms FrameQuery.flipTest
#print axioms FrameQuery.bare
#print axioms FrameQuery.counter
#print axioms FrameQuery.forcedFrame
#print axioms FrameQuery.allOrMissing
#print axioms FrameQuery.criterion
#print axioms FrameQuery.criterionFrame
#print axioms FrameQuery.testOfQueries
#print axioms FrameQuery.slotFromFuture
#print axioms FrameQuery.sharp
#print axioms FrameQuery.attained
