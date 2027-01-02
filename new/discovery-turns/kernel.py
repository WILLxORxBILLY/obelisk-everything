import json,os
from pathlib import Path
p=json.load(open(Path(os.getenv("DATA","data"))/'profiles.json'))
s="""import Std
namespace PanelCost
set_option maxRecDepth 8000
set_option maxHeartbeats 8000000

/-- A distance potential prices any route, including non-shortest ones. -/
theorem route {X A : Type} (step : X → A → X) (d : X → Nat)
    (bound : ∀ x a, d (step x a) ≤ d x + 1)
    (x : X) (w : List A) : d (w.foldl step x) ≤ d x + w.length := by
  induction w generalizing x with
  | nil => exact Nat.le_refl _
  | cons a w ih =>
    have h := ih (step x a)
    have j := bound x a
    rw [List.foldl_cons, List.length_cons]
    omega

structure Price where
  center : Nat
  left : Nat
  right : Nat
  pairCosts : List Nat
  exteriorCosts : List Nat

def rows : List Price := [
"""
lines=[]
for i in sorted(map(int,p)):
 a,b,_,(c,e)=p[str(i)]
 lines.append(f'  ⟨{i}, {a}, {b}, {sorted(map(int,c))}, {sorted(map(int,e))}⟩')
s+=',\n'.join(lines)+"""]

def ok (v : Price) : Bool :=
  (v.pairCosts.all fun p => decide (v.left ≤ p)) &&
  (v.exteriorCosts.all fun e => decide (v.right ≤ e)) &&
  v.pairCosts.contains v.left && v.exteriorCosts.contains v.right &&
  decide (55 ≤ v.left + v.right) &&
  (decide (55 < v.left + v.right) || v.center == 6 || v.center == 33)

theorem checked : rows.all ok = true := by decide +kernel

theorem price (v : Price) (hv : v ∈ rows)
    (p e : Nat) (hp : p ∈ v.pairCosts) (he : e ∈ v.exteriorCosts) :
    55 ≤ p+e ∧ (p+e=55 → v.center=6 ∨ v.center=33) := by
  have h := List.all_eq_true.mp checked v hv
  simp only [ok, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    beq_iff_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨lp,re⟩,_⟩,_⟩,z⟩,c⟩ := h
  have a := lp p hp
  have b := re e he
  omega

theorem tightCount (n : Nat) (doubleCount : n*64 = 135*(344064+2408448)) :
    n=5806080 := by omega
end PanelCost
#print axioms PanelCost.route
#print axioms PanelCost.price
#print axioms PanelCost.tightCount
"""
Path(os.environ['OUT'],'Cost.lean').write_text(s)
