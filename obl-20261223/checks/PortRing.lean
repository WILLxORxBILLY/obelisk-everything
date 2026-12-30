/- Agent-written, 2026-12-30. How step 22's port comes from step 29's ends (DERIVATION, "Not done here": "'Port' in step 22
means one answer on many wires. How that comes from the ports of step 29 is not shown."). Step 22's port is one free answer
on n wires (Obl.lean's port: amount 1 where all wires agree): every two wires agree, and X on all wires is forced. Step 29's
ports are ends: wire k has an exterior end (2k here) and an interior end (2k + 1). Here, for any number of wires:
- the dictionary of obl/50-Pairing (the exterior end of wire k is Z on the wires before it and X on it; the interior end the
  same with J on it) keeps otherness (phi_iso), and it is one to one onto words on the wires (phi_psi, psi_phi);
- the ring pairing, each wire's interior end with the next wire's exterior end, reads as one answer on all the wires along X:
  each of its lines is X on two neighbouring wires (line_reads), and the fusion of all ends is Z on every wire (all_reads);
  so a charge is forced by the ring pairing exactly when its word is forced by that port (ring_is_xport);
- each wire's own quarter turn exchanges X and Z on it (turns_swap);
- so a charge is forced by the ring pairing exactly when its word, after every wire's quarter turn, is forced by step 22's
  port (port_from_ring).
So step 22's port is a pairing of step 29's ends around a ring, seen after each wire's own quarter turn. The ring's last line,
the last wire's interior end with the first wire's exterior end, is the fusion of the other lines and of all ends; it reads as
X on the first and last wires with Z on every wire (ring_checks.py). Port22 is written by hand as the charges silent to Z on each
two neighbouring wires and to X on all wires; that these are exactly the charges Obl.lean's port table forces is checked by
number for 2 to 5 wires (ring_checks.py), not proved here. A wire's quarter turn is own to the wire as a word; read on ends it
is a turn by an odd charge on that wire's and the earlier wires' ends. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace PortRing
/-! Ends: wire k has its exterior end 2k and its interior end 2k + 1. A charge on ends is the set of its ends. -/
abbrev E := Nat → Bool
def par : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | k + 1, f => xor (par k f) (f k)
theorem par_xor (P : Nat) (f g : Nat → Bool) : par P (fun i => xor (f i) (g i)) = xor (par P f) (par P g) := by
  induction P with
  | zero => rfl
  | succ k ih => simp only [par, ih]; cases par k f <;> cases par k g <;> cases f k <;> cases g k <;> rfl
theorem par_and (P : Nat) (c : Bool) (f : Nat → Bool) : par P (fun i => c && f i) = (c && par P f) := by
  induction P with
  | zero => cases c <;> rfl
  | succ k ih => simp only [par, ih]; cases c <;> cases par k f <;> cases f k <;> rfl
theorem par_congr (P : Nat) (f g : Nat → Bool) (h : ∀ i, i < P → f i = g i) : par P f = par P g := by
  induction P with
  | zero => rfl
  | succ k ih => simp only [par]; rw [ih (fun i hi => h i (by omega)), h k (by omega)]
theorem par_two (n : Nat) (f : Nat → Bool) : par (2 * (n + 1)) f = xor (par (2 * n) f) (xor (f (2 * n)) (f (2 * n + 1))) := by
  rw [show 2 * (n + 1) = 2 * n + 1 + 1 by omega]; simp only [par]; cases par (2 * n) f <;> cases f (2 * n) <;> cases f (2 * n + 1) <;> rfl
/-- True otherness on 2 n ends: on a and b ends sharing c, other when a b + c is odd -/
def tB (n : Nat) (e f : E) : Bool := xor (par (2 * n) e && par (2 * n) f) (par (2 * n) (fun i => e i && f i))
/-- A charge on wires: on each wire its swap and its mark -/
structure Wc where
  xs : Nat → Bool
  zs : Nat → Bool
/-- Otherness of charges on n wires (Obl.lean's BB) -/
def BBw (n : Nat) (u v : Wc) : Bool := xor (par n (fun k => u.xs k && v.zs k)) (par n (fun k => u.zs k && v.xs k))
/-! The dictionary of obl/50-Pairing: the exterior end of wire k is Z on the wires before k and X on wire k; the interior end
is Z on the wires before k and J (X and Z) on wire k. -/
def aw (e : E) (k : Nat) : Bool := xor (e (2 * k)) (e (2 * k + 1))
def tail (n : Nat) (e : E) (k : Nat) : Bool := par n (fun j => decide (k < j) && aw e j)
def phi (n : Nat) (e : E) : Wc := ⟨aw e, fun k => xor (e (2 * k + 1)) (tail n e k)⟩
theorem tail_succ (n : Nat) (e : E) (k : Nat) : tail (n + 1) e k = xor (tail n e k) (decide (k < n) && aw e n) := rfl
theorem par_false : ∀ n, par n (fun _ => false) = false
  | 0 => rfl
  | n + 1 => by simp only [par, par_false n]; rfl
theorem tail_high (m k : Nat) (e : E) (h : m ≤ k + 1) : tail m e k = false := by
  simp only [tail]; rw [par_congr _ _ (fun _ => false) (fun j hj => by simp; omega)]; exact par_false m
theorem par_aw (n : Nat) (e : E) : par n (aw e) = par (2 * n) e := by
  induction n with
  | zero => rfl
  | succ m ih => rw [par_two, ← ih]; rfl
/-- **The dictionary keeps otherness** (phi_iso), for any number of wires: two charges on ends are other exactly when their
words on wires are -/
theorem phi_iso (n : Nat) (e f : E) : BBw n (phi n e) (phi n f) = tB n e f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [BBw, phi] at ih ⊢
    simp only [par]
    rw [tail_high (n + 1) n f (by omega), tail_high (n + 1) n e (by omega)]
    have h1 : par n (fun k => aw e k && xor (f (2 * k + 1)) (tail (n + 1) f k)) =
        xor (par n (fun k => aw e k && xor (f (2 * k + 1)) (tail n f k))) (aw f n && par n (aw e)) := by
      rw [← par_and, ← par_xor]; apply par_congr; intro k hk
      rw [tail_succ, show decide (k < n) = true by simp [hk]]
      cases aw e k <;> cases f (2 * k + 1) <;> cases tail n f k <;> cases aw f n <;> rfl
    have h2 : par n (fun k => xor (e (2 * k + 1)) (tail (n + 1) e k) && aw f k) =
        xor (par n (fun k => xor (e (2 * k + 1)) (tail n e k) && aw f k)) (aw e n && par n (aw f)) := by
      rw [← par_and, ← par_xor]; apply par_congr; intro k hk
      rw [tail_succ, show decide (k < n) = true by simp [hk]]
      cases aw f k <;> cases e (2 * k + 1) <;> cases tail n e k <;> cases aw e n <;> rfl
    rw [h1, h2, par_aw, par_aw]
    generalize hA : (par n fun k => aw e k && xor (f (2 * k + 1)) (tail n f k)) = A at ih ⊢
    generalize hB : (par n fun k => xor (e (2 * k + 1)) (tail n e k) && aw f k) = B at ih ⊢
    simp only [tB, par_two, aw] at ih ⊢
    revert ih
    generalize par (2 * n) e = S; generalize par (2 * n) f = S'
    generalize par (2 * n) (fun i => e i && f i) = I
    cases A <;> cases B <;> cases S <;> cases S' <;> cases I <;> cases e (2 * n) <;> cases e (2 * n + 1) <;>
      cases f (2 * n) <;> cases f (2 * n + 1) <;> decide
theorem par_point (n k : Nat) (g : Nat → Bool) : par n (fun m => decide (m = k) && g m) = (decide (k < n) && g k) := by
  induction n with
  | zero => simp [par]
  | succ m ih =>
    simp only [par, ih]
    by_cases h1 : k < m
    · have : decide (m = k) = false := by simp; omega
      simp [h1, this, show k < m + 1 by omega]
    · by_cases h2 : k = m
      · subst h2; simp
      · have : decide (m = k) = false := by simp; omega
        simp [this, show ¬ k < m + 1 by omega, h1]
theorem BBw_congr (n : Nat) (u u' v v' : Wc) (hu : ∀ j, j < n → u.xs j = u'.xs j ∧ u.zs j = u'.zs j)
    (hv : ∀ j, j < n → v.xs j = v'.xs j ∧ v.zs j = v'.zs j) : BBw n u v = BBw n u' v' := by
  have a : par n (fun k => u.xs k && v.zs k) = par n (fun k => u'.xs k && v'.zs k) :=
    par_congr _ _ _ (fun k hk => by rw [(hu k hk).1, (hv k hk).2])
  have b : par n (fun k => u.zs k && v.xs k) = par n (fun k => u'.zs k && v'.xs k) :=
    par_congr _ _ _ (fun k hk => by rw [(hu k hk).2, (hv k hk).1])
  simp only [BBw]; rw [a, b]
theorem dec_eq (p q : Prop) [Decidable p] [Decidable q] (h : p ↔ q) : decide p = decide q := by
  by_cases hp : p
  · simp [hp, h.1 hp]
  · simp [hp, (not_congr h).1 hp]
/-! The ring pairing: the interior end of each wire with the exterior end of the next. -/
def line (k : Nat) : E := fun i => decide (i = 2 * k + 1) || decide (i = 2 * k + 2)
def allEnds (n : Nat) : E := fun i => decide (i < 2 * n)
def XX (k : Nat) : Wc := ⟨fun j => decide (j = k) || decide (j = k + 1), fun _ => false⟩
def ZZ (k : Nat) : Wc := ⟨fun _ => false, fun j => decide (j = k) || decide (j = k + 1)⟩
def Zall : Wc := ⟨fun _ => false, fun _ => true⟩
def Xall : Wc := ⟨fun _ => true, fun _ => false⟩
theorem line_at (k i : Nat) : line k i = (decide (i = 2 * k + 1) || decide (i = 2 * k + 2)) := rfl
theorem aw_line (k j : Nat) : aw (line k) j = xor (decide (j = k)) (decide (j = k + 1)) := by
  simp only [aw, line_at]
  rw [dec_eq (2 * j = 2 * k + 1) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩, dec_eq (2 * j = 2 * k + 2) (j = k + 1) (by constructor <;> intro h0 <;> omega),
    dec_eq (2 * j + 1 = 2 * k + 1) (j = k) (by constructor <;> intro h0 <;> omega), dec_eq (2 * j + 1 = 2 * k + 2) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩]
  cases decide (j = k) <;> cases decide (j = k + 1) <;> rfl
/-- **A line between neighbouring wires reads as X on both** (line_reads) -/
theorem line_reads (n k : Nat) (hk : k + 1 < n) (j : Nat) (hj : j < n) :
    (phi n (line k)).xs j = (XX k).xs j ∧ (phi n (line k)).zs j = (XX k).zs j := by
  refine ⟨?_, ?_⟩
  · simp only [phi, XX, aw_line]
    by_cases h : j = k
    · rw [dec_eq (j = k) True ⟨fun _ => trivial, fun _ => by omega⟩, dec_eq (j = k + 1) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩]; rfl
    · rw [dec_eq (j = k) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩]; cases decide (j = k + 1) <;> rfl
  have pt : ∀ m, (decide (j < m) && xor (decide (m = k)) (decide (m = k + 1))) =
      xor (decide (m = k) && decide (j < k)) (decide (m = k + 1) && decide (j < k + 1)) := fun m => by
    by_cases h1 : m = k
    · subst h1; simp [show ¬ m = m + 1 by omega]
    · by_cases h2 : m = k + 1
      · subst h2; simp [h1]
      · simp [h1, h2]
  have tl : tail n (line k) j = xor (decide (j < k)) (decide (j < k + 1)) := by
    simp only [tail, aw_line]
    rw [par_congr _ _ _ (fun m _ => pt m), par_xor, par_point, par_point,
      show decide (k < n) = true from by simp; omega, show decide (k + 1 < n) = true from by simp; omega]
    simp
  have l1 : line k (2 * j + 1) = decide (j = k) := by
    rw [line_at, dec_eq (2 * j + 1 = 2 * k + 1) (j = k) (by constructor <;> intro h0 <;> omega), dec_eq (2 * j + 1 = 2 * k + 2) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩]; simp
  simp only [phi, XX, l1, tl]
  by_cases h1 : j < k
  · rw [dec_eq (j = k) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩, dec_eq (j < k) True ⟨fun _ => trivial, fun _ => by omega⟩, dec_eq (j < k + 1) True ⟨fun _ => trivial, fun _ => by omega⟩]; rfl
  · by_cases h2 : j = k
    · rw [dec_eq (j = k) True ⟨fun _ => trivial, fun _ => by omega⟩, dec_eq (j < k) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩, dec_eq (j < k + 1) True ⟨fun _ => trivial, fun _ => by omega⟩]; rfl
    · rw [dec_eq (j = k) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩, dec_eq (j < k) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩, dec_eq (j < k + 1) False ⟨fun h0 => by omega, fun h0 => h0.elim⟩]; rfl
/-- **The fusion of all ends reads as Z on every wire** (all_reads) -/
theorem all_reads (n j : Nat) (hj : j < n) : (phi n (allEnds n)).xs j = Zall.xs j ∧ (phi n (allEnds n)).zs j = Zall.zs j := by
  have aw0 : ∀ m, m < n → aw (allEnds n) m = false := fun m hm => by
    simp only [aw, allEnds]; simp [show 2 * m < 2 * n by omega, show 2 * m + 1 < 2 * n by omega]
  refine ⟨aw0 j hj, ?_⟩
  simp only [phi, Zall, tail]
  rw [par_congr _ _ (fun _ => false) (fun m hm => by rw [aw0 m hm]; simp), par_false]
  simp [allEnds]; omega
/-- The state forced by the ring pairing: the charges silent to its lines between neighbours and to the fusion of all ends
(the last line of the ring is their fusion) -/
def RingState (n : Nat) (e : E) : Prop := (∀ k, k + 1 < n → tB n e (line k) = false) ∧ tB n e (allEnds n) = false
/-- One answer on all wires, read along X: every two neighbours agree on X, and Z on all wires is forced -/
def XPort (n : Nat) (u : Wc) : Prop := (∀ k, k + 1 < n → BBw n u (XX k) = false) ∧ BBw n u Zall = false
/-- **Step 22's port** (Obl.lean's port: amount 1 where all wires agree): every two neighbours agree, and X on all wires is
forced -/
def Port22 (n : Nat) (u : Wc) : Prop := (∀ k, k + 1 < n → BBw n u (ZZ k) = false) ∧ BBw n u Xall = false
/-- **The ring pairing reads as one answer on all wires** (ring_is_xport) -/
theorem ring_is_xport (n : Nat) (e : E) : RingState n e ↔ XPort n (phi n e) := by
  have r1 : ∀ k, k + 1 < n → tB n e (line k) = BBw n (phi n e) (XX k) := fun k hk => by
    rw [← phi_iso]; exact BBw_congr n _ _ _ _ (fun j _ => ⟨rfl, rfl⟩) (fun j hj => line_reads n k hk j hj)
  have r2 : tB n e (allEnds n) = BBw n (phi n e) Zall := by
    rw [← phi_iso]; exact BBw_congr n _ _ _ _ (fun j _ => ⟨rfl, rfl⟩) (fun j hj => all_reads n j hj)
  simp only [RingState, XPort, r2]
  constructor
  · intro ⟨h1, h2⟩; exact ⟨fun k hk => by rw [← r1 k hk]; exact h1 k hk, h2⟩
  · intro ⟨h1, h2⟩; exact ⟨fun k hk => by rw [r1 k hk]; exact h1 k hk, h2⟩
/-! Each wire's own quarter turn exchanges its X and Z. -/
def Jw (k : Nat) : Wc := ⟨fun j => decide (j = k), fun j => decide (j = k)⟩
def addw (u v : Wc) : Wc := ⟨fun j => xor (u.xs j) (v.xs j), fun j => xor (u.zs j) (v.zs j)⟩
/-- Wire k's quarter turn: the turn by J on wire k -/
def qturn (n k : Nat) (u : Wc) : Wc := if BBw n (Jw k) u then addw u (Jw k) else u
def swapUpTo (m : Nat) (u : Wc) : Wc := ⟨fun j => if j < m then u.zs j else u.xs j, fun j => if j < m then u.xs j else u.zs j⟩
/-- The quarter turns of wires 0, 1, ..., m - 1 -/
def turns (n : Nat) : Nat → Wc → Wc
  | 0, u => u
  | m + 1, u => qturn n m (turns n m u)
theorem wc_ext (u v : Wc) (h1 : u.xs = v.xs) (h2 : u.zs = v.zs) : u = v := by cases u; cases v; simp_all
/-- **The quarter turns of the wires exchange X and Z on each** (turns_swap) -/
theorem turns_swap (n : Nat) : ∀ m, m ≤ n → ∀ u, turns n m u = swapUpTo m u
  | 0, _, u => by apply wc_ext <;> funext j <;> simp [turns, swapUpTo]
  | m + 1, hm, u => by
    simp only [turns]; rw [turns_swap n m (by omega) u]
    have hb : BBw n (Jw m) (swapUpTo m u) = xor (u.xs m) (u.zs m) := by
      simp only [BBw, Jw, swapUpTo]; rw [par_point, par_point]
      simp only [show decide (m < n) = true from by simp; omega, Bool.true_and, Nat.lt_irrefl, ite_false]
      cases u.xs m <;> cases u.zs m <;> rfl
    simp only [qturn, hb]
    apply wc_ext <;> funext j <;> by_cases h : j = m
    · subst h; cases hx : u.xs j <;> cases hz : u.zs j <;> simp [addw, Jw, swapUpTo, hx, hz]
    · have e1 : (j < m + 1) = (j < m) := by apply propext; omega
      cases u.xs m <;> cases u.zs m <;> simp [addw, Jw, swapUpTo, h, e1]
    · subst h; cases hx : u.xs j <;> cases hz : u.zs j <;> simp [addw, Jw, swapUpTo, hx, hz]
    · have e1 : (j < m + 1) = (j < m) := by apply propext; omega
      cases u.xs m <;> cases u.zs m <;> simp [addw, Jw, swapUpTo, h, e1]
/-- **Step 22's port comes from step 29's ends** (port_from_ring): a charge is forced by the ring pairing exactly when its word
on wires, after the quarter turn of every wire, is forced by the port of step 22 -/
theorem port_from_ring (n : Nat) (e : E) : RingState n e ↔ Port22 n (turns n n (phi n e)) := by
  rw [ring_is_xport, turns_swap n n (Nat.le_refl n)]
  have sw : ∀ v w : Wc, BBw n (swapUpTo n v) ⟨w.zs, w.xs⟩ = BBw n v w := fun v w => by
    rw [BBw_congr n (swapUpTo n v) ⟨v.zs, v.xs⟩ ⟨w.zs, w.xs⟩ ⟨w.zs, w.xs⟩
      (fun j hj => by simp [swapUpTo, hj]) (fun j _ => ⟨rfl, rfl⟩)]
    simp only [BBw]; cases par n (fun k => v.xs k && w.zs k) <;> cases par n (fun k => v.zs k && w.xs k) <;> rfl
  simp only [XPort, Port22]
  have e1 : ∀ k, BBw n (swapUpTo n (phi n e)) (ZZ k) = BBw n (phi n e) (XX k) := fun k => sw _ (XX k)
  have e2 : BBw n (swapUpTo n (phi n e)) Xall = BBw n (phi n e) Zall := sw _ Zall
  simp only [e1, e2]
/-- The dictionary back: from a word on wires, the charge on ends that it reads as -/
def yv (n : Nat) (u : Wc) (k : Nat) : Bool := xor (u.zs k) (par n (fun j => decide (k < j) && u.xs j))
def psi (n : Nat) (u : Wc) : E := fun i =>
  if i < 2 * n then (if i % 2 = 1 then yv n u (i / 2) else xor (u.xs (i / 2)) (yv n u (i / 2))) else false
/-- **The dictionary is one to one** (phi_psi, psi_phi): every word on n wires is read from exactly one charge on the 2 n ends -/
theorem phi_psi (n : Nat) (u : Wc) (j : Nat) (hj : j < n) : (phi n (psi n u)).xs j = u.xs j ∧ (phi n (psi n u)).zs j = u.zs j := by
  have ev : ∀ m, m < n → psi n u (2 * m) = xor (u.xs m) (yv n u m) := fun m hm => by
    have a1 : 2 * m < 2 * n := by omega
    have a2 : (2 * m) % 2 = 0 := by omega
    have a3 : 2 * m / 2 = m := by omega
    simp [psi, a1, a2, a3]
  have od : ∀ m, m < n → psi n u (2 * m + 1) = yv n u m := fun m hm => by
    have a1 : 2 * m + 1 < 2 * n := by omega
    have a2 : (2 * m + 1) % 2 = 1 := by omega
    have a3 : (2 * m + 1) / 2 = m := by omega
    simp [psi, a1, a2, a3]
  have awp : ∀ m, m < n → aw (psi n u) m = u.xs m := fun m hm => by
    simp only [aw, ev m hm, od m hm]; cases u.xs m <;> cases yv n u m <;> rfl
  refine ⟨awp j hj, ?_⟩
  simp only [phi, tail, od j hj]
  rw [par_congr _ _ (fun m => decide (j < m) && u.xs m) (fun m hm => by rw [awp m hm])]
  simp only [yv]; cases u.zs j <;> cases par n (fun m => decide (j < m) && u.xs m) <;> rfl
theorem psi_phi (n : Nat) (e : E) (i : Nat) (hi : i < 2 * n) : psi n (phi n e) i = e i := by
  have hk : i / 2 < n := by omega
  have yk : yv n (phi n e) (i / 2) = e (2 * (i / 2) + 1) := by
    simp only [yv, phi, tail]; cases e (2 * (i / 2) + 1) <;> cases par n (fun j => decide (i / 2 < j) && aw e j) <;> rfl
  simp only [psi, hi, ite_true, yk]
  by_cases h : i % 2 = 1
  · simp only [h, ite_true]; congr 1; omega
  · simp only [h, ite_false, phi, aw]
    rw [show 2 * (i / 2) = i by omega]; cases e i <;> cases e (i + 1) <;> simp
end PortRing
#print axioms PortRing.phi_iso
#print axioms PortRing.phi_psi
#print axioms PortRing.psi_phi
#print axioms PortRing.line_reads
#print axioms PortRing.all_reads
#print axioms PortRing.ring_is_xport
#print axioms PortRing.turns_swap
#print axioms PortRing.port_from_ring
