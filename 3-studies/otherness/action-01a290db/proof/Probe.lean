import Obelisk
open Obelisk.Readings.PortRecovery
open ObeliskV6.Bridges.FourStates (d1 d2)
namespace Across
set_option maxHeartbeats 2000000

-- An exterior order, with the choice unavailable at the output.
def W (b : Bool) (x : Rec) : Rec := (!x.1, (x.2 ^^ x.1) ^^ b)
def order (b : Bool) : Rel := if b then join (slip markBit) (square 1)
  else join (square 1) (slip markBit)
theorem order_actual (b : Bool) (x y : Rec) : order b x y ↔ y = W b x := by
  cases b <;> simp only [order, Bool.false_eq_true, ite_false, ite_true, join, square_law,
    slip_law, exists_eq_left]
  all_goals
    rcases x with ⟨p,s⟩
    rcases y with ⟨q,t⟩
    cases p <;> cases s <;> cases q <;> cases t <;> decide

theorem overlap (x y : Rec) :
    (∃ i j, W i x = W j y) ↔ x.1 = y.1 := by
  rcases x with ⟨p,s⟩
  rcases y with ⟨q,t⟩
  revert p s q t
  decide

-- Sign is the second coordinate of the current record. The first can vary freely.
abbrev Runs (G : Rel) := {z : Rec × Rec × Bool // G z.1 z.2.1}
def output {G : Rel} (z : Runs G) := W z.val.2.2 z.val.2.1
def target {G : Rel} (z : Runs G) := z.val.1.2
def Retain (G : Rel) : Prop :=
  ∃ d : {v // ∃ z : Runs G, output z = v} → Bool,
    ∀ z : Runs G, d ⟨output z,z,rfl⟩ = target z
def Controls (G : Rel) : Prop :=
  ∀ x y u v, G x u → G y v → u.1 = v.1 → x.2 = y.2
theorem reduction (G : Rel) : Retain G ↔ Controls G := by
  unfold Retain
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y u v hx hy e
    obtain ⟨i,j,eq⟩ := (overlap u v).mpr e
    exact h ⟨(x,u,i),hx⟩ ⟨(y,v,j),hy⟩ eq
  · intro h x y eq
    exact h _ _ _ _ x.property y.property
      ((overlap _ _).mp ⟨x.val.2.2,y.val.2.2,eq⟩)

def Total (G : Rel) := ∀ x, ∃ u, G x u
def Exposes (G : Rel) (k : Bool) := ∀ x u, G x u → u.1 = (x.2 ^^ k)
theorem first (G : Rel) (ht : Total G) : Retain G ↔ ∃ k, Exposes G k := by
  rw [reduction]
  constructor
  · intro h
    obtain ⟨a,ha⟩ := ht blank
    obtain ⟨b,hb⟩ := ht signBit
    have ab : a.1 ≠ b.1 := fun e => Bool.false_ne_true (h _ _ _ _ ha hb e)
    refine ⟨a.1, ?_⟩
    intro x u hu
    have l : u.1 = a.1 → x.2 = false := h _ _ _ _ hu ha
    have r : u.1 = b.1 → x.2 = true := h _ _ _ _ hu hb
    revert l r ab
    cases u.1 <;> cases a.1 <;> cases b.1 <;> cases x.2 <;> decide
  · rintro ⟨k,h⟩ x y u v hx hy eq
    rw [h _ _ hx,h _ _ hy] at eq
    cases k <;> simpa using eq

theorem square_effect (G : Rel) (ht : Total G) (h : Retain G) :
    ∃ k, ∀ x u v, G x u → square 1 u v → (u.2 ^^ v.2) = (x.2 ^^ k) := by
  obtain ⟨k,hk⟩ := (first G ht).mp h
  refine ⟨k, ?_⟩
  intro x u v hu hv
  rw [square_law] at hv
  rw [hv, ← hk x u hu]
  rcases u with ⟨p,s⟩
  cases p <;> cases s <;> decide

theorem reciprocal (G : Rel) (ht : Total G) (hr : symmetric G) :
    Retain G ↔ G = graph d1 ∨ G = graph d2 := by
  rw [first G ht]
  constructor
  · rintro ⟨k,e⟩
    let f : Rec → Rec := fun x => (x.2 ^^ k,x.1 ^^ k)
    have one (x u : Rec) (hu : G x u) : u = f x := by
      have hh : G u x := by change rev G x u; rw [hr]; exact hu
      exact Prod.ext (e _ _ hu) (by rw [show (f x).2 = (x.1 ^^ k) from rfl, e _ _ hh]; simp)
    have gf : G = graph f := by
      funext x u; apply propext
      constructor
      · exact one x u
      · intro h
        obtain ⟨v,hv⟩ := ht x
        rw [show u = f x from h, ← one _ _ hv]; exact hv
    rw [gf]
    cases k
    · left; congr 1; funext x; simp [f,d1]
    · right; rfl
  · rintro (h|h)
    · subst G; exact ⟨false,fun x u a => by rw [show u = d1 x from a]; simp [d1]⟩
    · subst G; exact ⟨true,fun x u a => by rw [show u = d2 x from a]; simp [d2]⟩

theorem forced (G : Rel) (ht : Total G) (hr : symmetric G) (zero : G blank blank) :
    Retain G ↔ G = graph d1 := by
  rw [reciprocal G ht hr]
  exact or_iff_left (fun h => by rw [h] at zero; exact (by unfold graph; decide : ¬graph d2 blank blank) zero)

theorem attained : Total (graph d1) ∧ symmetric (graph d1) ∧
    graph d1 blank blank ∧ Retain (graph d1) := by
  have t : Total (graph d1) := fun x => ⟨d1 x,rfl⟩
  have h : symmetric (graph d1) := by
    funext x u; apply propext
    change x = d1 u ↔ u = d1 x
    constructor <;> intro eq <;> rw [eq] <;> rfl
  exact ⟨t,h,rfl,(forced _ t h rfl).mpr rfl⟩

theorem actual_gate (p s : Bool) (v : Rec) :
    join (graph d1) (square 1) (p,s) v ↔ v = (s,p ^^ s) := by
  simp only [join,graph,exists_eq_left,square_law]
  cases p <;> cases s <;> rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms order_actual
#print axioms overlap
#print axioms reduction
#print axioms first
#print axioms square_effect
#print axioms reciprocal
#print axioms forced
#print axioms attained
#print axioms actual_gate
end Across

namespace Across
-- The weaker task permits the receiver to know p.
def Local (G : Rel) := ∀ p s t u v i j,
  G (p,s) u → G (p,t) v → W i u = W j v → s = t
def hand (f : Bool → Bool) (x : Rec) : Rec :=
  let a := x.2 ^^ f x.1
  (a,x.1 ^^ f a)
theorem relative (G : Rel) (ht : Total G) (hr : symmetric G) (h : Local G) :
    ∃ f, G = graph (hand f) := by
  have pt (p : Bool) : ∃ b, ∀ s u, G (p,s) u → u.1 = (s ^^ b) := by
    obtain ⟨a,ha⟩ := ht (p,false)
    obtain ⟨b,hb⟩ := ht (p,true)
    have eq (s t : Bool) (u v : Rec) (l : G (p,s) u) (r : G (p,t) v)
        (e : u.1 = v.1) : s = t := by
      obtain ⟨i,j,w⟩ := (overlap u v).mpr e
      exact h p s t u v i j l r w
    have ab : a.1 ≠ b.1 := fun e => Bool.false_ne_true (eq _ _ _ _ ha hb e)
    refine ⟨a.1, ?_⟩
    intro s u hu
    have l := eq _ _ _ _ hu ha
    have r := eq _ _ _ _ hu hb
    revert l r ab
    cases u.1 <;> cases a.1 <;> cases b.1 <;> cases s <;> decide
  let f (p : Bool) := Classical.choose (pt p)
  have e (x u : Rec) (h : G x u) : u.1 = (x.2 ^^ f x.1) :=
    Classical.choose_spec (pt x.1) x.2 u h
  have one (x u : Rec) (hu : G x u) : u = hand f x := by
    have hh : G u x := by change rev G x u; rw [hr]; exact hu
    refine Prod.ext (e _ _ hu) ?_
    change u.2 = (x.1 ^^ f (x.2 ^^ f x.1))
    rw [← e x u hu,e _ _ hh]
    simp
  refine ⟨f, ?_⟩
  funext x u; apply propext
  constructor
  · exact one x u
  · intro g
    obtain ⟨v,hv⟩ := ht x
    rw [show u = hand f x from g, ← one _ _ hv]; exact hv

abbrev Sh := shear true
theorem family (f : Bool → Bool) (x : Rec) :
    hand f (hand f x) = x ∧
    hand f (Sh (hand f x)) = Sh (hand f (Sh x)) ∧
    (Sh (hand f x) = x ∨ Sh (hand f (Sh (hand f x))) ≠ x) ∧
    Sh (hand f (Sh (hand f (Sh (hand f x))))) = x := by
  have e : f = (fun b => if b then f true else f false) := by funext b; cases b <;> rfl
  rw [e]
  rcases x with ⟨p,s⟩
  cases f true <;> cases f false <;> cases p <;> cases s <;> decide

theorem braid (G : Rel) (ht : Total G) (hr : symmetric G) (h : Local G) :
    join (join G (square 1)) G = join (join (square 1) G) (square 1) := by
  obtain ⟨f,rfl⟩ := relative G ht hr h
  funext x y
  simp only [join, graph, square_law, exists_eq_left]
  rw [show ((1 : V) != 0) = true by decide, (family f x).2.1]

theorem across (G : Rel) (ht : Total G) (hr : symmetric G) (zero : G blank blank)
    (h : Retain G) (p s : Bool) (v : Rec) :
    join (join G (square 1)) G (p,s) v ↔ v = (p ^^ s,s) := by
  rw [(forced G ht hr zero).mp h]
  simp only [join, graph, square_law, exists_eq_left]
  cases p <;> cases s <;> rfl

theorem other {B : Type} (j : B → B) (h : OneLaw.Law j)
    (p : B) (q : B → Bool) :
    d1 (q p,q (j p)) = (q (j p),q (j (j p))) := by
  rw [OneLaw.twice j h]; rfl

theorem old_blind (w : Obelisk.Readings.ClosureMemory.Word) (x : Rec) :
    Obelisk.Readings.ClosureMemory.act (Obelisk.Readings.ClosureMemory.code w)
      (plusR x signBit) =
    plusR (Obelisk.Readings.ClosureMemory.act (Obelisk.Readings.ClosureMemory.code w) x) signBit := by
  have check : ∀ (a : Fin 8) (p s : Bool),
      Obelisk.Readings.ClosureMemory.act a (plusR (p,s) signBit) =
      plusR (Obelisk.Readings.ClosureMemory.act a (p,s)) signBit := by decide +kernel
  exact check _ x.1 x.2

#print axioms relative
#print axioms family
#print axioms braid
#print axioms across
#print axioms other
#print axioms old_blind
end Across

namespace Across
-- The difference between the two word placements is central sign translation.
def Z (a : Bool) (v : Rec) : Rec := (v.1,v.2 ^^ a)
theorem normalized (a : Bool) (x : Rec) : W a x = Z a (W false x) := by
  rcases x with ⟨p,s⟩; cases p <;> cases s <;> cases a <;> rfl

-- Follow the source, the reversible comparison at the receiver, and the converse relation.
def Echo (G : Rel) (a b : Bool) : Prop :=
  ∃ x u, G (Z a x) u ∧ G x (Sh (Z b u))

theorem closed_failure (G : Rel) :
    Local G ↔ ∀ b, ¬ Echo G true b := by
  constructor
  · rintro h b ⟨⟨p,s⟩,u,l,r⟩
    have eq : u.1 = (Sh (Z b u)).1 := rfl
    obtain ⟨i,j,e⟩ := (overlap _ _).mpr eq
    have bad := h p (s ^^ true) s u _ i j l r e
    cases s <;> contradiction
  · intro reject p s t u v i j l r h
    have a := (overlap u v).mp ⟨i,j,h⟩
    have b : ∃ b, Sh (Z b u) = v := by
      rcases u with ⟨q,z⟩; rcases v with ⟨q',z'⟩
      change q = q' at a
      subst q'
      cases q <;> cases z <;> cases z' <;> decide
    obtain ⟨b,hb⟩ := b
    by_cases eq : s = t
    · exact eq
    · have flip : Z true (p,t) = (p,s) := by
        cases s <;> cases t <;> first | contradiction | rfl
      exact False.elim (reject b ⟨(p,t),u,flip.symm ▸ l, hb.symm ▸ r⟩)

theorem closed_read (G : Rel) (ht : Total G) (h : Local G) (a b : Bool) :
    Echo G a b ↔ a = false := by
  cases a
  · refine iff_of_true ?_ rfl
    obtain ⟨x,ex⟩ := ht (false,false)
    obtain ⟨y,ey⟩ := ht (false,true)
    have sep : x.1 ≠ y.1 := by
      intro e
      obtain ⟨i,j,w⟩ := (overlap _ _).mpr e
      exact Bool.false_ne_true (h _ _ _ _ _ _ _ ex ey w)
    have hit : ∃ z u, G z u ∧ u.1 = b := by
      by_cases t : x.1 = b
      · exact ⟨_,_,ex,t⟩
      · refine ⟨_,_,ey,?_⟩
        revert t sep
        cases x.1 <;> cases y.1 <;> cases b <;> decide
    obtain ⟨z,u,l,e⟩ := hit
    have fixed : Sh (Z b u) = u := by
      subst b
      rcases u with ⟨p,s⟩; cases p <;> cases s <;> rfl
    have zero : Z false z = z := by simp [Z]
    exact ⟨z,u,by rwa [zero],by rwa [fixed]⟩
  · exact iff_of_false ((closed_failure G).mp h b) (by decide)
#print axioms normalized
#print axioms closed_failure
#print axioms closed_read
end Across

namespace Across
open ObeliskV6.Bridges.FourStates
def label (x : Rec) : Nat := if x.1 then (if x.2 then 3 else 0)
                             else (if x.2 then 2 else 1)
def aLabel (m n : Bool) : Nat := (if m then 0 else 1) + (if n then 2 else 0)
def dual (m : Bool) := if m then d2 else d1
theorem borrow (m n : Bool) (x : Rec) :
    Bq (aLabel m n,label x) = (label (dual m x),aLabel m n) := by
  rcases x with ⟨p,s⟩
  cases m <;> cases n <;> cases p <;> cases s <;> rfl
theorem returned (m n p s : Bool) :
    Bqinv (label (Sh (dual m (p,s))),aLabel m n) =
      (aLabel m n, label ((p ^^ s) ^^ m,s)) := by
  cases m <;> cases n <;> cases p <;> cases s <;> rfl
theorem unknown_order (m n p s b : Bool) :
    Bqinv (label (W b (dual m (p,s))),aLabel m n) =
      (aLabel m n, label (((p ^^ s) ^^ m) ^^ b,!s)) := by
  cases m <;> cases n <;> cases p <;> cases s <;> cases b <;> rfl

theorem visible_cycle (x : Rec) :
    Sh (d1 (Sh (d1 (Sh (d1 x))))) = x ∧
    (Sh (d1 x) = x ↔ x = blank) := by
  rcases x with ⟨p,s⟩
  cases p <;> cases s <;> decide
#print axioms borrow
#print axioms returned
#print axioms unknown_order
#print axioms visible_cycle
end Across

namespace Across
open ObeliskV6.Bridges.ToricDatum
open Obelisk.Distinctions Obelisk.ExteriorField
-- One repeated triple 211 has known mark 1. It alone must give two different next moves.
def turns (g : Rec → Rec) := ∀ i j, W i (g (true,false)) ≠ W j (g (true,true))
theorem single_turn (g : Rec → Rec) (inj : Function.Injective g)
    (zero : g blank = blank)
    (surface : ∀ x, over (label (g x)) = over (label x))
    (h : turns g) : g = d1 := by
  have neq : (g (true,false)).1 ≠ (g (true,true)).1 := by
    intro e
    obtain ⟨i,j,w⟩ := (overlap _ _).mpr e
    exact h i j w
  have t : ∀ a b c : Rec, a ≠ blank → b ≠ blank → c ≠ blank → a ≠ b → a ≠ c →
      over (label c) = over 3 → over (label b) = over 0 → b.1 ≠ c.1 →
      a = (true,false) ∧ b = (false,true) ∧ c = (true,true) := by
        rintro ⟨p,s⟩ ⟨q,t⟩ ⟨r,w⟩
        revert p s q t r w
        decide +kernel
  have nb (x : Rec) (e : x ≠ blank) : g x ≠ blank := fun w => e (inj (w.trans zero.symm))
  obtain ⟨a,b,c⟩ := t (g (false,true)) (g (true,false)) (g (true,true))
    (nb _ (by decide)) (nb _ (by decide)) (nb _ (by decide))
    (fun e => (by decide : ((false,true) : Rec) ≠ (true,false)) (inj e))
    (fun e => (by decide : ((false,true) : Rec) ≠ (true,true)) (inj e))
    (surface (true,true)) (surface (true,false)) neq
  funext x
  rcases x with ⟨p,s⟩
  cases p <;> cases s
  · exact zero
  · exact a
  · exact b
  · exact c

def port (x : Rec) : Port Int :=
  if x.1 then (if x.2 then both else is) else (if x.2 then isNot else neither)
theorem chart_exchange (x : Rec) : Coincide (exchIs (port x)) (port (d1 x)) := by
  rcases x with ⟨p,s⟩
  cases p <;> cases s <;> unfold Coincide <;> decide +kernel

theorem square_not_harmonic :
    ¬ Harmonic (port (Sh (true,false))) (port (Sh (false,true)))
      (port (Sh (true,true))) (port (Sh blank)) := by
  unfold Harmonic
  decide +kernel
#print axioms single_turn
#print axioms chart_exchange
#print axioms square_not_harmonic
end Across
