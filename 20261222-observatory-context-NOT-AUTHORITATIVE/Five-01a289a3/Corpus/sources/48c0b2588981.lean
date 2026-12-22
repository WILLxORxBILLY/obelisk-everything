import ClassProduct

/-! Every rational closed difference of decorations on this action
groupoid splits. Construct the splitting first on the cyclic stabilizer,
then extend using the two coset representatives. No normalization needed. -/
open ObeliskV6.Bridges.QuaternionClass (Q mul)
namespace TwistStudy.Memory
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
abbrev Dec := Bool → Q → Q → Rat
def Closed (C : Dec) := ∀ s a b c,
  Eq4 (C s b c + C s a (mul b c)) (C s (mul a b) c + C (site s c) a b)
def Split (C : Dec) (u : T) := ∀ s g h,
  Eq4 (u (site s h) g + u s h) (u s (mul g h) + C s g h)

theorem cyclic (C : Dec) (hc : Closed C) :
    ∃ l : Fin 4 → Rat, ∀ i j, Eq4 (l i + l j) (l (i+j) + C false (powI i) (powI j)) := by
  let v := (C false 0 1 + C false 1 1 + C false 4 1 + C false 5 1)/4
  let l : Fin 4 → Rat := fun i => if i = 0 then C false 0 1 else if i = 1 then v
    else if i = 2 then 2*v - C false 1 1 else 3*v - C false 1 1 - C false 4 1
  have step (i : Fin 4) : l i + l 1 = l (i+1) + C false (powI i) 1 := by
    match i with
    | 0 => change C false 0 1 + v = v + C false 0 1; grind
    | 1 => change v + v = 2*v - C false 1 1 + C false 1 1; grind
    | 2 => change 2*v - C false 1 1 + v = 3*v - C false 1 1 - C false 4 1 + C false 4 1; grind
    | 3 => change 3*v - C false 1 1 - C false 4 1 + v = C false 0 1 + C false 5 1
           unfold v; grind
  have add : ∀ i j, mul (powI i) (powI j) = powI (i+j) := by decide
  refine ⟨l,fun i => ?_⟩
  let P (j : Fin 4) := Eq4 (l i + l j) (l (i+j) + C false (powI i) (powI j))
  have start : P 1 := ⟨0,by rw [step]; change _ + C false _ 1 - (_ + C false _ 1) = _; grind⟩
  have next (j : Fin 4) (h : P j) : P (j+1) := by
    obtain ⟨n,hn⟩ := h
    obtain ⟨m,hm⟩ := hc false (powI i) (powI j) (powI 1)
    rw [add,add,show site false (powI 1) = false by rfl,show powI 1 = 1 by rfl] at hm
    have r := step j
    have s := step (i+j)
    refine ⟨n-m,?_⟩
    rw [← (by decide : ∀ a b : Fin 4, a+b+1 = a+(b+1)) i j]
    push_cast; grind
  have h2 : P 2 := next 1 start
  have h3 : P 3 := next 2 h2
  intro j
  match j with
  | 0 => exact next 3 h3
  | 1 => exact start
  | 2 => exact h2
  | 3 => exact h3

theorem splitting (C : Dec) (hc : Closed C) : ∃ u, Split C u := by
  obtain ⟨l,hl⟩ := cyclic C hc
  refine ⟨fun s g => C false g (sec s) - C false (sec (site s g)) (powI (localI s g)) +
    l (localI s g),fun s g h => ?_⟩
  let i := localI (site s h) g
  let j := localI s h
  let d := site s (mul g h)
  have add : ∀ i j, mul (powI i) (powI j) = powI (i+j) := by decide
  have loc : ∀ s g h, localI s (mul g h) = localI (site s h) g + localI s h := by decide +kernel
  obtain ⟨a,ha⟩ := hc false g h (sec s)
  obtain ⟨b,hb⟩ := hc false g (sec (site s h)) (powI j)
  obtain ⟨c,hh⟩ := hc false (sec d) (powI i) (powI j)
  obtain ⟨n,hn⟩ := hl i j
  have fs : site false (powI j) = false := (cosets.2.2 _).mpr ⟨_,rfl⟩
  rw [show site false (sec s) = s by cases s <;> rfl,cosets.1] at ha
  rw [fs,cosets.1 (site s h) g,cosets.2.1] at hb
  rw [fs,add] at hh
  refine ⟨a-b+c+n,?_⟩
  simp only [cosets.2.1,loc]
  unfold i j d at *
  push_cast; grind

#print axioms cyclic
#print axioms splitting
end TwistStudy.Memory
