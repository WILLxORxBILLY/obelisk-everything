import Mark
open OnlyThoseTwo
namespace Counts
variable {V : Type}

def sum (l : List V) (f : V → Int) : Int := (l.map f).sum
def sign (b : Bool) : Int := if b then -1 else 1
def bit (b : Bool) : Int := if b then 1 else 0

theorem perm {l k : List V} (f : V → Int) (h : l.Perm k) : sum l f = sum k f := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [sum] at *; omega
  | swap => simp [sum]; omega
  | trans _ _ a b => exact a.trans b

theorem translate (l : List V) (g : V → V) (f : V → Int)
    (h : (l.map g).Perm l) : sum l (fun x => f (g x)) = sum l f := by
  simpa [sum,Function.comp_def] using perm f h

theorem cancel (l : List V) (g : V → V) (c : V → Bool)
    (h : (l.map g).Perm l) (switch : ∀ x, c (g x) = !(c x)) :
    sum l (fun x => sign (c x)) = 0 := by
  have a := translate l g (fun x => sign (c x)) h
  have b : sum l (fun x => sign (c (g x))) + sum l (fun x => sign (c x)) = 0 := by
    clear a h
    induction l with
    | nil => rfl
    | cons x xs ih =>
      simp only [sum,List.map_cons,List.sum_cons,switch x] at *
      cases c x <;> simp [sign] at ih ⊢ <;> omega
  simp only at a
  omega

theorem tally (l : List V) (q b : V → Bool) :
    4 * sum l (fun x => bit (!q x && b x)) =
    (l.length : Int) + sum l (fun x => sign (q x)) - sum l (fun x => sign (b x)) -
      sum l (fun x => sign (q x ^^ b x)) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [sum,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,Int.ofNat_one] at *
    cases q x <;> cases b x <;> simp [sign,bit] at ih ⊢ <;> omega

-- A finite enumeration invariant under translations. Only the plus Gauss sum
-- and a witness that the probe is nonzero are needed beyond the frame laws.
theorem neighbours (F : Frame V) (Q : V → Bool) (pol : Mark.Polar F Q)
    (l : List V) (inv : ∀ t, (l.map (fun x => F.add x t)).Perm l)
    (s : Int) (gauss : sum l (fun x => sign (Q x)) = s)
    (z t : V) (hit : F.B z t = true) :
    4 * sum l (fun x => bit (!Q x && F.B z x)) =
       (l.length : Int) + (if Q z then 2*s else 0) := by
  have a := cancel l _ (F.B z) (inv t) (by intro x; rw [F.B_add,hit]; simp)
  have b := translate l _ (fun x => sign (Q x)) (inv z)
  have c := tally l Q (F.B z)
  change sum l (fun x => sign (Q (F.add x z))) = _ at b
  unfold Mark.Polar at pol
  simp only [pol,F.symm _ z] at b
  cases hz : Q z with
  | false =>
    simp only [hz,Bool.xor_false] at b
    simp only [hz, Bool.false_eq_true,if_false]
    omega
  | true =>
    have d : sum l (fun x => sign (Q x ^^ true ^^ F.B z x)) +
        sum l (fun x => sign (Q x ^^ F.B z x)) = 0 := by
      clear a b c gauss inv
      induction l with
      | nil => rfl
      | cons x xs ih =>
        simp only [sum,List.map_cons,List.sum_cons] at *
        cases Q x <;> cases F.B z x <;> simp [sign] at ih ⊢ <;> omega
    simp only [hz] at b
    simp only [hz,if_true]
    omega
#print axioms neighbours
end Counts
