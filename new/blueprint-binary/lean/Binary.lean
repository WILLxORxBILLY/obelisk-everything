import Init

/-!
Rows are incoming fibres from a fixed visible block list. An absent input
has no successor. A policy only selects a row for comparison. No control
action is added. Counts, dual prices and rationals use natural arithmetic.
-/
namespace Binary
variable {S T : Type}

def sum (ss : List S) (f : S → Nat) : Nat :=
  match ss with
  | [] => 0
  | s::tail => f s + sum tail f

theorem plus (ss : List S) (f g : S → Nat) :
    sum ss (fun s => f s + g s) = sum ss f + sum ss g := by
  induction ss with
  | nil => rfl
  | cons s l ih => simp only [sum,ih]; omega

theorem scale (ss : List S) (k : Nat) (f : S → Nat) :
    sum ss (fun s => k * f s) = k * sum ss f := by
  induction ss with
  | nil => exact (Nat.mul_zero _).symm
  | cons s l ih => simp only [sum,ih,Nat.mul_add]

theorem const (ss : List S) (k : Nat) :
    sum ss (fun _ => k) = ss.length * k := by
  induction ss with
  | nil => simp [sum]
  | cons s l ih => simp only [sum,ih,List.length_cons,Nat.succ_mul]; omega

theorem swap (ss : List S) (tt : List T) (f : S → T → Nat) :
    sum ss (fun s => sum tt (f s)) = sum tt (fun t => sum ss (fun s => f s t)) := by
  induction ss with
  | nil => simp [sum,const]
  | cons s l ih =>
    simp only [sum,ih]
    exact (plus tt (f s) (fun t => sum l (fun s => f s t))).symm

theorem mono (ss : List S) {f g : S → Nat} (h : ∀ s ∈ ss, f s ≤ g s) :
    sum ss f ≤ sum ss g := by
  induction ss with
  | nil => exact Nat.le_refl _
  | cons s l ih =>
    exact Nat.add_le_add (h s (by simp)) (ih fun t ht => h t (by simp [ht]))

theorem congr (ss : List S) {f g : S → Nat} (h : ∀ s ∈ ss, f s = g s) :
    sum ss f = sum ss g :=
  Nat.le_antisymm (mono ss fun s hs => Nat.le_of_eq (h s hs))
                  (mono ss fun s hs => Nat.le_of_eq (h s hs).symm)

theorem tight (ss : List S) {f g : S → Nat} (h : ∀ s ∈ ss, f s ≤ g s)
    (back : sum ss g ≤ sum ss f) : ∀ s ∈ ss, f s = g s := by
  induction ss with
  | nil => simp
  | cons s l ih =>
    have tail : ∀ t ∈ l, f t ≤ g t := fun t ht => h t (by simp [ht])
    have a := h s (by simp)
    have b := mono l tail
    simp only [sum] at back
    intro t ht
    rcases List.mem_cons.mp ht with rfl|ht
    · omega
    · exact ih tail (by omega) t ht

section Conservation
variable [DecidableEq S]

def hits (step : Bool → S → Option S) (pick : S → Bool)
    (t s : S) (a : Bool) : Nat :=
  if step a s = some t ∧ pick t = a then 1 else 0

def load (ss : List S) (step : Bool → S → Option S)
    (pick : S → Bool) (c : S → Nat) (t : S) : Nat :=
  sum ss (fun s => if step (pick t) s = some t then c s else 0)

theorem one_port (ss : List S) (step : Bool → S → Option S)
    (pick : S → Bool) (s : S) (a : Bool) (unique : ss.Nodup) :
    sum ss (fun t => hits step pick t s a) ≤ 1 ∧
    (sum ss (fun t => hits step pick t s a) = 1 ↔
       ∃ t ∈ ss, step a s = some t ∧ pick t = a) := by
  induction ss with
  | nil => simp [sum]
  | cons t l ih =>
    obtain ⟨absent,u⟩ := List.nodup_cons.mp unique
    obtain ⟨bound,equiv⟩ := ih u
    by_cases h : step a s = some t ∧ pick t = a
    · have zero : sum l (fun t => hits step pick t s a) = 0 := by
        have bad : ¬ ∃ y ∈ l, step a s = some y ∧ pick y = a := by
          rintro ⟨y,hy,p,_⟩
          have e := Option.some.inj (p.symm.trans h.1)
          exact absent (e ▸ hy)
        have := mt equiv.mp bad
        omega
      have one : hits step pick t s a = 1 := by simp [hits,h]
      simp only [sum,zero,one]
      exact ⟨Nat.le_refl _,iff_of_true trivial ⟨t,by simp,h⟩⟩
    · have z : hits step pick t s a = 0 := by simp [hits,h]
      simp only [sum,z,Nat.zero_add]
      exact ⟨bound,by simp [equiv,h]⟩

/-- In a partial binary controller each source uses at most two slots,
and equality holds precisely when both are internal and selected. -/
theorem slots (ss : List S) (step : Bool → S → Option S)
    (pick : S → Bool) (s : S) (unique : ss.Nodup) :
    let n := sum ss (fun t => if step (pick t) s = some t then 1 else 0)
    n ≤ 2 ∧ (n = 2 ↔ ∀ a, ∃ t ∈ ss, step a s = some t ∧ pick t = a) := by
  have rewrite : (fun t => if step (pick t) s = some t then 1 else 0) =
      (fun t => hits step pick t s false + hits step pick t s true) := by
    funext t
    cases h : pick t <;> simp [hits,h]
  dsimp only
  rw [rewrite,plus]
  have a := one_port ss step pick s false unique
  have b := one_port ss step pick s true unique
  refine ⟨by omega,?_,?_⟩
  · intro tot i
    cases i
    · exact a.2.mp (by omega)
    · exact b.2.mp (by omega)
  · intro ports
    rw [a.2.mpr (ports false),b.2.mpr (ports true)]

theorem mulIf (k : Nat) (p : Prop) [Decidable p] :
    k * (if p then 1 else 0) = if p then k else 0 := by
  by_cases h : p <;> simp [h]

theorem pressure (ss : List S) (step : Bool → S → Option S)
    (pick : S → Bool) (c : S → Nat) (unique : ss.Nodup) :
    sum ss (load ss step pick c) ≤ 2 * sum ss c := by
  unfold load
  rw [swap ss ss (fun t s => if step (pick t) s = some t then c s else 0),← scale]
  apply mono
  intro s _
  have a := Nat.mul_le_mul_left (c s) (slots ss step pick s unique).1
  rw [← scale,Nat.mul_comm (c s) 2] at a
  simpa [mulIf] using a

/-- If all internal slots are selected, every feasible selected row
must be an equality. Extra incoming capacity on ANY selected row is zero.
No assumption on rows for unselected inputs is needed. -/
theorem conservation (ss : List S) (step : Bool → S → Option S)
    (pick : S → Bool) (c extra : S → Nat) (unique : ss.Nodup)
    (both : ∀ s ∈ ss, ∀ a, ∃ t ∈ ss, step a s = some t ∧ pick t = a)
    (fit : ∀ t ∈ ss, load ss step pick c t + extra t ≤ 2 * c t) :
    ∀ t ∈ ss, load ss step pick c t = 2 * c t ∧ extra t = 0 := by
  have eq : sum ss (load ss step pick c) = sum ss (fun t => 2 * c t) := by
    unfold load
    rw [swap ss ss (fun t s => if step (pick t) s = some t then c s else 0)]
    apply congr
    intro s hs
    have a := congrArg (fun n => c s * n) ((slots ss step pick s unique).2.mpr (both s hs))
    rw [← scale,Nat.mul_comm (c s) 2] at a
    simpa [mulIf] using a
  have weak : ∀ t ∈ ss, load ss step pick c t ≤ 2 * c t :=
    fun t ht => Nat.le_trans (Nat.le_add_right _ _) (fit t ht)
  intro t ht
  have e := tight ss weak (Nat.le_of_eq eq.symm) t ht
  have a := fit t ht
  omega
end Conservation

#print axioms one_port
#print axioms slots
#print axioms pressure
#print axioms conservation
end Binary

namespace Binary.Round
variable {S I : Type}

def up (x D : Nat) : Nat := (x + D - 1)/D

theorem covers {x y D : Nat} (pos : 0 < D) : up x D ≤ y ↔ x ≤ D*y := by
  unfold up
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul pos, Nat.succ_mul,
    Nat.mul_comm y D]
  omega

theorem upper {x D : Nat} : D * up x D ≤ x + (D-1) := by
  unfold up
  have := Nat.mod_add_div (x+D-1) D
  omega

theorem lower {x D : Nat} (pos : 0 < D) : x ≤ D * up x D :=
  (covers pos).mp (Nat.le_refl _)

/-- Scale the rational proposal C/D by k, then round each entry upward. -/
def lift (C : S → Nat) (D k : Nat) (s : S) := up (k * C s) D

theorem positive {C : S → Nat} {D k : Nat} (s : S)
    (pd : 0 < D) (pk : 0 < k) (h : 0 < C s) : 0 < lift C D k s := by
  have h1 := lower (x := k*C s) pd
  have h2 := Nat.mul_pos pk h
  unfold lift
  cases e : up (k*C s) D with
  | zero => rw [e,Nat.mul_zero] at h1; omega
  | succ j => exact Nat.zero_lt_succ _

theorem cost (ss : List S) (C : S → Nat) (D k : Nat) :
    D * sum ss (lift C D k) ≤ k * sum ss C + ss.length * (D-1) := by
  rw [← scale,← scale ss k C,← const,← plus]
  exact mono ss fun _ _ => upper

/-- This sufficient test uses a full D-1 rounding allowance per source.
Every legal incoming source must be counted, including zero-weight cases. -/
theorem slack (src : List S) (dst : S) (C : S → Nat) (D k R : Nat)
    (pd : 0 < D)
    (gap : k * sum src C + src.length * (D-1) ≤ k * (R * C dst)) :
    sum src (lift C D k) ≤ R * lift C D k dst := by
  apply Nat.le_of_mul_le_mul_left _ pd
  calc
    D * sum src (lift C D k) ≤ k * sum src C + src.length * (D-1) := cost src C D k
    _ ≤ k * (R * C dst) := gap
    _ = R * (k * C dst) := by simp only [← Nat.mul_assoc,Nat.mul_comm k R]
    _ ≤ R * (D * lift C D k dst) := Nat.mul_le_mul_left _ (lower pd)
    _ = D * (R * lift C D k dst) := by rw [← Nat.mul_assoc,Nat.mul_comm R D,Nat.mul_assoc]

/-- If each rational row has slack delta/D, a single scale covering the
worst fan-in times D-1 divided by delta suffices. -/
theorem uniform_slack (src : List S) (dst : S) (C : S → Nat) (D k R delta : Nat)
    (pd : 0 < D) (gap : sum src C + delta ≤ R * C dst)
    (large : src.length * (D-1) ≤ k * delta) :
    sum src (lift C D k) ≤ R * lift C D k dst := by
  apply slack src dst C D k R pd
  exact Nat.le_trans (Nat.add_le_add_left large _)
    (by rw [← Nat.mul_add]; exact Nat.mul_le_mul_left k gap)

def dot (ss : List S) (f g : S → Nat) := sum ss fun s => f s * g s

def weighted (rows : List I) (M : I → S → Nat) (y : I → Nat) (s : S) :=
  sum rows fun i => y i * M i s

theorem exchange (ss : List S) (rows : List I) (M : I → S → Nat)
    (y : I → Nat) (c : S → Nat) :
    dot ss (weighted rows M y) c = dot rows y (fun i => dot ss (M i) c) := by
  unfold dot weighted
  rw [show (fun s => sum rows (fun i => y i * M i s) * c s) =
      (fun s => sum rows (fun i => y i * (M i s * c s))) from by
    funext s
    simp only [Nat.mul_comm _ (c s),← scale, Nat.mul_left_comm]]
  rw [swap ss rows (fun s i => y i * (M i s * c s))]
  simp only [scale]

/-- Weak duality in integer coordinates. L is source incidence, U is
R times target incidence. p_s is the price of the lower bound c_s >= 1.
The denominator of the dual prices is D. -/
theorem dual_lower (ss : List S) (rows : List I) (L U : I → S → Nat)
    (y : I → Nat) (p c : S → Nat) (D : Nat)
    (dual : ∀ s ∈ ss, p s + weighted rows U y s ≤ D + weighted rows L y s)
    (pos : ∀ s ∈ ss, 0 < c s)
    (fit : ∀ i ∈ rows, dot ss (L i) c ≤ dot ss (U i) c) :
    sum ss p ≤ D * sum ss c := by
  have bounds : ∀ s ∈ ss, p s + weighted rows U y s * c s ≤
      D * c s + weighted rows L y s * c s := by
    intro s hs
    have h := Nat.mul_le_mul_right (c s) (dual s hs)
    rw [Nat.add_mul,Nat.add_mul] at h
    have a := Nat.mul_le_mul_left (p s) (show 1 ≤ c s from pos s hs)
    rw [Nat.mul_one] at a
    omega
  have summed := mono ss bounds
  rw [plus,plus,scale] at summed
  have charges : dot ss (weighted rows L y) c ≤ dot ss (weighted rows U y) c := by
    rw [exchange,exchange]
    exact mono rows fun i hi => Nat.mul_le_mul_left (y i) (fit i hi)
  unfold dot at charges
  omega

def bits (x : Nat) := if x ≤ 1 then 0 else (x-1).log2 + 1

theorem bits_iff {x n : Nat} : bits x ≤ n ↔ x ≤ 2^n := by
  by_cases h : x ≤ 1
  · have h1 := Nat.pow_pos (n := n) (by decide : 0 < 2)
    simp only [bits,h,↓reduceIte]
    omega
  · simp only [bits,h,↓reduceIte, Nat.add_one_le_iff]
    rw [Nat.log2_lt (by omega : x-1 ≠ 0)]
    omega

/-- A budget b needs only the rounded integer lower bound on states.
It also accepts thresholds between powers of two. -/
theorem bit_certificate {N D candidate optimum b : Nat}
    (pd : 0 < D) (lb : N ≤ D * optimum)
    (fits : candidate ≤ 2^(bits (up N D) + b)) :
    bits candidate ≤ bits optimum + b := by
  have ge : up N D ≤ optimum := (covers pd).mpr lb
  have monoBits : bits (up N D) ≤ bits optimum :=
    bits_iff.mpr (Nat.le_trans ge (bits_iff.mp (Nat.le_refl _)))
  exact Nat.le_trans (bits_iff.mpr fits) (Nat.add_le_add_right monoBits b)

#print axioms positive
#print axioms cost
#print axioms slack
#print axioms uniform_slack
#print axioms dual_lower
#print axioms bits_iff
#print axioms bit_certificate
end Binary.Round

namespace Binary.Round

/-- Which next argument makes the rounded height jump? -/
theorem up_succ {x m : Nat} (hm : 0 < m) : up (x+1) m = x/m + 1 := by
  unfold up
  rw [show x+1+m-1 = x+m from by omega,Nat.add_div_right _ hm]

theorem up_eq {x m : Nat} (hm : 0 < m) :
    up x m = if x % m = 0 then x/m else x/m+1 := by
  have dec := Nat.mod_add_div x m
  have cov := lower (x := x) hm
  by_cases h : x % m = 0
  · simp only [h,↓reduceIte]
    exact Nat.le_antisymm ((covers hm).mpr (by omega))
      (Nat.le_of_mul_le_mul_left (by omega) hm)
  · simp only [h,↓reduceIte]
    have lt := Nat.mod_lt x hm
    apply Nat.le_antisymm
    · apply (covers hm).mpr
      rw [Nat.mul_succ]
      omega
    · have more : m * (x/m) < m * up x m := by omega
      exact Nat.lt_of_mul_lt_mul_left more

/-- The difference is encoded as an exact sum, so it cannot hide
a negative correction by truncation. Arbitrary x includes x=Y+h. -/
theorem increment {x m : Nat} (hm : 0 < m) :
    m * up (x+1) m = m * up x m + (if x % m = 0 then m else 0) := by
  rw [up_succ hm,up_eq hm]
  by_cases h : x % m = 0 <;> simp [h,Nat.mul_succ]

theorem residue_jump {Y h m : Nat} (hm : 0 < m) :
    m * up (Y+h+1) m - m * up (Y+h) m =
       (if (Y+h) % m = 0 then m else 0) := by
  rw [increment hm,Nat.add_sub_cancel_left]

/-- Recursive sum of the first n terms of a window. -/
def window (m y : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => window m y n + up (y+n) m

theorem shift (m y n : Nat) :
    window m (y+1) n + up y m = window m y n + up (y+n) m := by
  induction n with
  | zero => simp [window]
  | succ n ih =>
    simp only [window]
    rw [show y+1+n = y+(n+1) from by omega]
    omega

theorem start_window {m n : Nat} (hm : 0 < m) (hn : n ≤ m) :
    window m 0 n = n - 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [window,Nat.zero_add,ih (by omega)]
    by_cases h : n = 0
    · have small := (covers (x:=n) (y:=0) hm).mpr (by rw [Nat.mul_zero]; omega)
      omega
    · have lo := lower (x:=n) hm
      have hi := (covers (x:=n) (y:=1) hm).mpr (by rw [Nat.mul_one]; omega)
      cases e : up n m with
      | zero => rw [e,Nat.mul_zero] at lo; omega
      | succ j => omega

theorem cycle_window {m : Nat} (hm : 0 < m) (Y : Nat) :
    window m Y m = Y + m - 1 := by
  induction Y with
  | zero => simpa using start_window hm (Nat.le_refl _)
  | succ y ih =>
    have pulse : up (y+m) m = up y m + 1 := by
      unfold up
      rw [show y+m+m-1 = y+m-1+m from by omega,Nat.add_div_right _ hm]
    have h := shift m y m
    omega

def weightedWindow (m y : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => weightedWindow m y n + m * up (y+n) m

theorem full_window {m : Nat} (hm : 0 < m) (Y : Nat) :
    weightedWindow m Y m = m * (Y+m-1) := by
  have expand : ∀ n, weightedWindow m Y n = m * window m Y n := by
    intro n
    induction n with
    | zero => simp [window,weightedWindow]
    | succ n ih => simp only [window,weightedWindow,ih,Nat.mul_add]
  rw [expand,cycle_window hm]

#print axioms increment
#print axioms residue_jump
#print axioms full_window
end Binary.Round

namespace Binary.Round

/-- If the rounded primal costs at most a factor F times a certified dual
value, its live index has at most bits F extra bits. The same denominator
must be used for the two scaled costs. -/
theorem factor_certificate {N D candidate optimum F : Nat}
    (pd : 0 < D) (lb : N ≤ D * optimum)
    (budget : D * candidate ≤ F * N) :
    bits candidate ≤ bits F + bits optimum := by
  apply bits_iff.mpr
  rw [Nat.pow_add]
  have cmp : candidate ≤ F * optimum := by
    apply Nat.le_of_mul_le_mul_left _ pd
    rw [Nat.mul_left_comm]
    exact Nat.le_trans budget (Nat.mul_le_mul_left F lb)
  exact Nat.le_trans cmp (Nat.mul_le_mul
    (bits_iff.mp (Nat.le_refl _)) (bits_iff.mp (Nat.le_refl _)))

/-- Binary splitting and two-port sums. -/
theorem split (x : Nat) :
    up x 2 + x/2 = x ∧ up x 2 + up (x+1) 2 = x+1 := by
  unfold up
  omega

#print axioms factor_certificate
#print axioms split
end Binary.Round
