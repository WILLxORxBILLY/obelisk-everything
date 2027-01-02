import Lift
namespace Vacancy
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
open Site
set_option maxHeartbeats 7000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

-- First limit. With no site roles, exchanging two positions within one
-- field and renaming active labels preserves any anonymous observation.
def exchange : Site → Site
  | x => n | n => x | i => i
theorem anonymousShape :
    (∀ i, left (exchange i) = left i ∧ exchange (exchange i) = i) ∧
    hole = ink 3 2 ∘ start ∘ exchange ∧ Colour (ink 3 2) := by
  refine ⟨?_,?_,palette _ _ (by decide)⟩
  · intro i; cases i <;> decide
  · funext i; cases i <;> rfl

def phase (b : Bool) := if b then hole else start
theorem noAnonymous {Z : Type} (sense : Face → Z)
    (ignore : ∀ s, sense (ink 3 2 ∘ s ∘ exchange) = sense s) :
    ¬ Reads (sense ∘ phase) id ∧
    Reads (fun j => (sense (phase j),occ (phase j) x)) id ∧
    ∀ (Y : Type) (extra : Bool → Y),
      Reads (fun j => (sense (phase j),extra j)) id → extra false ≠ extra true := by
  have eq : sense (phase true) = sense (phase false) := by
    change sense hole = sense start
    rw [anonymousShape.2.1,ignore]
  refine ⟨fun r => (Ne.symm Bool.false_ne_true)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r true false eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e1
    exact (by decide +kernel : ∀ a b : Bool, occ (phase a) x = occ (phase b) x → a = b)
      i j (congrArg Prod.snd e1)
  · intro Y extra read h
    exact (Ne.symm Bool.false_ne_true) ((Obelisk.recovery_iff_constant_on_fibres _ _).mp read
      true false (Prod.ext eq h.symm))

-- A wire with two live sources and one destination may also inspect
-- individual neighbouring sites. A variable not sensed is masked to 0.
def restrict (m : Site → Bool) (s : Face) (i : Site) := if m i then s i else 0
theorem necessary {A : Type} (v : A → Face) (goal : A → Bool) (m : Site → Bool)
    (h : Reads (restrict m ∘ v) goal)
    (i j : A) (q : Site) (differ : goal i ≠ goal j)
    (only : ∀ r, r ≠ q → v i r = v j r) : m q = true := by
  cases hm : m q with
  | true => rfl
  | false =>
    apply False.elim
    apply differ
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
    funext r
    by_cases e1 : r = q
    · simp [Function.comp,restrict,e1,hm]
    · simp only [Function.comp,restrict,only r e1]

def launch (i : Fin 4) : Face :=
  if i = 0 then start else if i = 1 then set start N 3
  else if i = 2 then set start p 1 else set start P 2
def deliver (i : Fin 3) := if i = 0 then hole else if i = 1 then born else cut other
def yes4 (i : Fin 4) := i == 0
def yes3 (i : Fin 3) := i == 0
theorem landmarks :
    (∀ i, ((offers (launch i)).1.contains first) = yes4 i) ∧
    (∀ i, ((offers (deliver i)).1.contains same) = yes3 i) := by decide +kernel

theorem openMinimum (m : Site → Bool) :
    Reads (restrict m ∘ launch) yes4 ↔ m N ∧ m p ∧ m P := by
  constructor
  · intro h
    refine ⟨necessary launch yes4 m h 0 1 N (by decide) ?_,
      necessary launch yes4 m h 0 2 p (by decide) ?_,
      necessary launch yes4 m h 0 3 P (by decide) ?_⟩ <;>
      intro r <;> cases r <;> decide
  · rintro ⟨a,b,c⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j he
    have pin (r : Site) (ok : m r = true) : launch i r = launch j r := by
      simpa only [Function.comp,restrict,ok,ite_true] using congrFun he r
    exact (by decide +kernel : ∀ i j, launch i N = launch j N → launch i p = launch j p →
      launch i P = launch j P → yes4 i = yes4 j) i j (pin _ a) (pin _ b) (pin _ c)

theorem forkMinimum (m : Site → Bool) :
    Reads (restrict m ∘ deliver) yes3 ↔ m x ∧ m u := by
  constructor
  · intro h
    refine ⟨necessary deliver yes3 m h 0 1 x (by decide) ?_,
      necessary deliver yes3 m h 0 2 u (by decide) ?_⟩ <;>
      intro r <;> cases r <;> decide
  · rintro ⟨a,b⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j he
    have pin (r : Site) (ok : m r = true) : deliver i r = deliver j r := by
      simpa only [Function.comp,restrict,ok,ite_true] using congrFun he r
    exact (by decide +kernel : ∀ i j, deliver i x = deliver j x → deliver i u = deliver j u →
      yes3 i = yes3 j) i j (pin _ a) (pin _ b)

-- The next enabled menu on every state certified by 'explained'.
-- 'check' tests this at every prefix, including the terminal, and
-- 'equiv' transports it across all active label permutations.
def atWord (s : Face) (cs : List Pulse) :=
  cs.foldl (fun v1 c => pulse v1 c.g c.v) s
def seven := atWord start ((allWrites false).take 7)
def nine := atWord start ((allWrites false).take 9)
theorem repeatMask :
    explained seven ∧ explained nine ∧ occ seven = occ nine ∧
    seven p = 3 ∧ nine p = 1 ∧ bit seven ∧ ¬bit nine ∧
    offers seven = ([⟨p,x,y⟩],[]) ∧ offers nine = ([first],[]) := by
  refine ⟨by decide +kernel,by decide +kernel,?_,by decide +kernel⟩
  funext i; cases i <;> rfl

abbrev Domain := {s : Face // explained s = true}
def mask (s : Domain) := occ s.val
def action (s : Domain) := offers s.val
def early : Domain := ⟨seven,repeatMask.1⟩
def late : Domain := ⟨nine,repeatMask.2.1⟩
theorem bitMinimum :
    ¬ Reads mask action ∧ Reads (fun s : Domain => (mask s,bit s.val)) action ∧
    ∀ (Z : Type) (extra : Domain → Z), Reads (fun s => (mask s,extra s)) action →
      extra early ≠ extra late := by
  have diff : action early ≠ action late := by
    change offers seven ≠ offers nine
    obtain ⟨_,_,_,_,_,_,_,l,r⟩ := repeatMask
    rw [l,r]; decide
  have eq : mask early = mask late := repeatMask.2.2.1
  refine ⟨fun h => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h early late eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b h
    have hp (i : Domain) : action i = predict (mask i) (bit i.val) :=
      of_decide_eq_true i.property
    rw [hp,hp,show mask a = mask b from congrArg Prod.fst h,
      show bit a.val = bit b.val from congrArg Prod.snd h]
  · intro Z extra h bad
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h early late (Prod.ext eq bad))

-- A more general limitation. Once a mixed pulse changes a live label to
-- another live label, a mask-only dispatcher can repeat it forever.
def tick (s : Face) (g : Act) := pulse s g (cmd s g)
theorem repeatable (s : Face) (g : Act) (ok : safe g)
    (on : s g.dst ≠ 0) (unlike : s g.dst ≠ cmd s g) :
    occ (tick s g) = occ s ∧ tick (tick s g) g = s := by
  simp [safe] at ok
  have sameCmd : cmd (tick s g) g = cmd s g := by
    simp [tick,cmd,pulse,set,Ne.symm ok.1.1,Ne.symm ok.1.2]
  constructor
  · funext r
    by_cases h : r = g.dst
    · subst r
      simp only [occ,tick,pulse,set,ite_true]
      exact (by decide +kernel : ∀ a b : V, a ≠ 0 → a ≠ b → (xor a b != 0) = (a != 0))
        _ _ on unlike
    · simp [occ,tick,pulse,set,h]
  · rw [tick,sameCmd]
    funext r
    by_cases h : r = g.dst
    · simp only [tick,pulse,set,h,ite_true]
      exact (by decide : ∀ a b : V, xor (xor a b) b = a) _ _
    · simp [tick,pulse,set,h]

theorem adversary (s : Face) (g : Act) (ok : safe g) (on : s g.dst ≠ 0)
    (unlike : s g.dst ≠ cmd s g) (allowed : (Site → Bool) → Act → Prop)
    (startOK : allowed (occ s) g) :
    ∃ f : Nat → Face, f 0 = s ∧ ∀ j, allowed (occ (f j)) g ∧ f (j+1) = tick (f j) g := by
  obtain ⟨sameMask,back⟩ := repeatable s g ok on unlike
  let go : Nat → Face := fun i => if i % 2 = 0 then s else tick s g
  refine ⟨go,rfl,?_⟩
  intro i
  by_cases h : i % 2 = 0
  · have j : (i+1) % 2 ≠ 0 := by omega
    simp [go,h,j,startOK]
  · have j : (i+1) % 2 = 0 := by omega
    simp [go,h,j,sameMask,startOK,back]
