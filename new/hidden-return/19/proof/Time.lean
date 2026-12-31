import Words
import Conserved
import Boundary
open Blueprint19
namespace Repeated
set_option autoImplicit false
set_option maxHeartbeats 24000000

def mirror (x : W 10) : W 10 :=
  (if x.getLsbD 0 then 1 else 0) ^^^
  (if x.getLsbD 1 then 2 else 0) ^^^
  (if x.getLsbD 2 then 4 else 0) ^^^
  (if x.getLsbD 3 then 8 else 0) ^^^
  (if x.getLsbD 4 then 16 else 0) ^^^
  (if x.getLsbD 5 then 32 else 0) ^^^
  (if x.getLsbD 6 then 640 else 0) ^^^
  (if x.getLsbD 7 then 256 else 0) ^^^
  (if x.getLsbD 8 then 128 else 0) ^^^
  (if x.getLsbD 9 then 320 else 0)


def short (x : W 10) : W 10 :=
  (if x.getLsbD 0 then 96 else 0) ^^^
  (if x.getLsbD 1 then 80 else 0) ^^^
  (if x.getLsbD 2 then 136 else 0) ^^^
  (if x.getLsbD 3 then 308 else 0) ^^^
  (if x.getLsbD 4 then 522 else 0) ^^^
  (if x.getLsbD 5 then 521 else 0) ^^^
  (if x.getLsbD 6 then 520 else 0) ^^^
  (if x.getLsbD 7 then 304 else 0) ^^^
  (if x.getLsbD 8 then 131 else 0) ^^^
  (if x.getLsbD 9 then 372 else 0)


def sq (x : W 10) : W 10 :=
  (if x.getLsbD 0 then 589 else 0) ^^^
  (if x.getLsbD 1 then 590 else 0) ^^^
  (if x.getLsbD 2 then 439 else 0) ^^^
  (if x.getLsbD 3 then 443 else 0) ^^^
  (if x.getLsbD 4 then 1007 else 0) ^^^
  (if x.getLsbD 5 then 991 else 0) ^^^
  (if x.getLsbD 6 then 204 else 0) ^^^
  (if x.getLsbD 7 then 179 else 0) ^^^
  (if x.getLsbD 8 then 307 else 0) ^^^
  (if x.getLsbD 9 then 780 else 0)


def four (x : W 10) : W 10 :=
  (if x.getLsbD 0 then 385 else 0) ^^^
  (if x.getLsbD 1 then 386 else 0) ^^^
  (if x.getLsbD 2 then 4 else 0) ^^^
  (if x.getLsbD 3 then 8 else 0) ^^^
  (if x.getLsbD 4 then 400 else 0) ^^^
  (if x.getLsbD 5 then 416 else 0) ^^^
  (if x.getLsbD 6 then 115 else 0) ^^^
  (if x.getLsbD 7 then 128 else 0) ^^^
  (if x.getLsbD 8 then 256 else 0) ^^^
  (if x.getLsbD 9 then 563 else 0)


theorem physical (x : W 10) : run B10 five x = short x := by
  simp only [run,five,List.foldl_cons,List.foldl_nil]
  unfold short turn B10 B4 B6 dot6 dot4 mul6 mul4 high low
  bv_decide

theorem reflect (x : W 10) :
    mirror (mirror x) = x ∧ short (short x) = x ∧
    short (full x) = mirror x ∧ full (mirror x) = short x := by
  unfold mirror short full
  bv_decide

theorem conjugate (x : W 10) : short (full (short (full x))) = x := by
  rw [(reflect x).2.2.1, (reflect (mirror x)).2.2.1, (reflect x).1]

theorem power (x : W 10) :
    full (full x) = sq x ∧ sq (sq x) = four x ∧ four (four x) = x := by
  unfold full sq four
  bv_decide

theorem oddClean (x : W 10) (e : high x = 0) (f : high (full x) = 0) :
    full x = embed (D6 (low x)) := by
  unfold embed low D6 full high at *
  bv_decide

theorem evenClean (x : W 10) (e : high x = 0) :
    (high (sq x) = 0 → sq x = x) ∧ (high (four x) = 0 → four x = x) := by
  unfold high sq four at *
  bv_decide

theorem fixPlane (x : W 10) (e : high x = 0) : mirror x = x := by
  unfold high mirror at *
  bv_decide

theorem keep (x : W 10) :
    Installed.h (low (short x)) = Installed.h (low x) ∧
    Installed.h (low (full x)) = Installed.h (low x) := by
  unfold Installed.h low short full
  bv_decide

-- A common dirty endpoint requires four logical responses.
theorem collide :
    short (short 1) = 1 ∧ sq 21 = 21 ∧ D6 (D6 21) ≠ 21 ∧
    [1, D6 (D6 1), D6 (D6 (D6 (D6 1))),
      D6 (D6 (D6 (D6 (D6 (D6 1)))))].Nodup := by decide +kernel

-- An involutive disclosure along an eight-cycle. A reflection maps j to 1-j.
def colour {C : Type} (pi : C → C) (c : C) (i : Nat) :=
  if i%2=0 then c else pi c
theorem dihedral {C : Type} (pi : C → C) (c : C) (h : pi (pi c) = c)
    (i : Nat) (hi : i < 8) :
    colour pi c ((i+1)%8) = pi (colour pi c i) ∧
    colour pi c ((9-i)%8) = pi (colour pi c i) := by
  unfold colour
  constructor <;> split <;> split <;> first | omega | rfl | exact h.symm

-- The public image of all words depends only on the previous public image.
theorem project {X C : Type} (step : Bool → X → X) (f : X → C) (pi : C → C)
    (ok : ∀ b x, f (step b x) = pi (f x)) (w : List Bool) (x : X) :
    f (w.foldl (fun z b => step b z) x) = w.foldl (fun c _ => pi c) (f x) := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih =>
    simp only [List.foldl_cons, ih, ok]

-- Fix the current age t. Even if t<n, reverse cancellation still exposes
-- each subset of size at most t. Correctness is required only through n.
theorem age {S X : Type} (n t : Nat) (size : S → Nat)
    (sn : ∀ s, size s ≤ n) (st : ∀ s, size s ≤ t)
    (base : S → X) (bad : X → X) (inj : Function.Injective bad)
    (finish : S → X → Bool)
    (law : ∀ s u k, size s + k + (n-size u) ≤ n →
      (finish u (Boundary.pad bad k (base s)) = true ↔ s = u ∧ k = 0)) :
    Function.Injective (fun s => Boundary.pad bad (t-size s) (base s)) := by
  have sep (s u : S) (le : size s ≤ size u)
      (eq : Boundary.pad bad (t-size s) (base s) = Boundary.pad bad (t-size u) (base u)) :
      s = u := by
    have := st u
    have := sn u
    have e := Boundary.cancelPad bad inj _ _ _ _ (by omega) eq
    have ok := (law u u 0 (by omega)).mpr ⟨rfl,rfl⟩
    change finish u (base u) = true at ok
    rw [← e] at ok
    exact ((law s u _ (by omega)).mp ok).1
  intro s u eq
  rcases Nat.le_total (size s) (size u) with h|h
  · exact sep s u h eq
  · exact (sep u s h eq.symm).symm

theorem early {X : Type} (live : X → Bool) (bad : X → X) (h : Function.Injective bad)
    (x y : X) (p : live x = true) (q : live y = true)
    (halt : ∀ z, live z = true → live (bad z) = false) :
    x ≠ bad y ∧ (bad x = bad y → x = y) := by
  exact ⟨fun e => by rw [e,halt y q] at p; contradiction, fun e => h e⟩

theorem tariff (n h : Nat) :
    (n+1+h)*2^(n+1) - n*2^n = (n+2+2*h)*2^n := by
  rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm _ 2, ← Nat.mul_assoc, ← Nat.sub_mul]
  congr 1
  omega

#print axioms physical
#print axioms reflect
#print axioms conjugate
#print axioms power
#print axioms oddClean
#print axioms evenClean
#print axioms fixPlane
#print axioms keep
#print axioms collide
#print axioms dihedral
#print axioms project
#print axioms age
#print axioms early
#print axioms tariff
end Repeated
