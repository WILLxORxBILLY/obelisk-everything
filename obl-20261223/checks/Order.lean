/- Agent-written, 2026-12-29. The price of order (DERIVATION steps 1 to 5; obl/README.md, "The price of order is forced").
Step 5 read the price of putting u before v as u₂·v₁, `change` of the mark of u and the swap of v, and the table said this
reading was not from .obl. Here it is forced. A sign rule is a price β that adds up in each charge, whose two orders differ
exactly by otherness (β(u,v) + β(v,u) = other), and for which the swap and the mark are questions:
- on one pair, β is u₂·v₁ or u₁·v₂ (price_one_pair), and these differ only by the sign of J (relabel_J);
- on any number of wires, every sign rule gives the same questions as .obl's own change (own_forced), and is .obl's `left`
  up to giving each word a sign (rule_is_left); `left` is one (left_is_rule).
.obl's own words compose with exactly this sign (Law.lean, Charges.words). -/
set_option autoImplicit false
set_option linter.deprecated false
set_option linter.unusedSimpArgs false
namespace Order
/-! One pair: a charge is a swap and a mark (Obl.lean's C). Otherness Bc, `left` = u₂·v₁, joining = plus -/
abbrev C := Bool × Bool
def Bc (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
def left (u v : C) : Bool := u.2 && v.1
def right (u v : C) : Bool := u.1 && v.2
def X : C := (true, false)
def Z : C := (false, true)
/-- **On one pair the price of order is forced** (price_one_pair). A price β of putting u before v that adds up in each
charge, whose two orders differ exactly by otherness, and for which the swap and the mark are questions (β X X = β Z Z = 0),
is u₂·v₁ (`left`: `change` of the mark of u and the swap of v) or u₁·v₂ -/
theorem price_one_pair (β : C → C → Bool) (bl : ∀ u v w, β (plus u v) w = (β u w ^^ β v w))
    (br : ∀ u v w, β u (plus v w) = (β u v ^^ β u w)) (anti : ∀ u v, (β u v ^^ β v u) = Bc u v)
    (qX : β X X = false) (qZ : β Z Z = false) : (∀ u v, β u v = left u v) ∨ (∀ u v, β u v = right u v) := by
  -- β is fixed by its four values on X and Z
  have e0 : ∀ v, β (false, false) v = false := by
    intro v; have := bl (false, false) (false, false) v; simp [plus] at this; revert this; cases β (false, false) v <;> simp
  have e0' : ∀ u, β u (false, false) = false := by
    intro u; have := br u (false, false) (false, false); simp [plus] at this; revert this; cases β u (false, false) <;> simp
  have J : ∀ v, β (true, true) v = (β X v ^^ β Z v) := fun v => by have := bl X Z v; simpa [plus, X, Z] using this
  have J' : ∀ u, β u (true, true) = (β u X ^^ β u Z) := fun u => by have := br u X Z; simpa [plus, X, Z] using this
  have form : ∀ u v, β u v = ((u.1 && v.1 && β X X) ^^ (u.1 && v.2 && β X Z) ^^ (u.2 && v.1 && β Z X) ^^ (u.2 && v.2 && β Z Z)) := by
    intro ⟨a, b⟩ ⟨c, d⟩
    cases a <;> cases b <;> cases c <;> cases d <;>
      simp only [e0, e0', J, J'] <;> (try rw [J']) <;> simp [X, Z] <;>
      (try (generalize β (true, false) (true, false) = p; generalize β (true, false) (false, true) = q
            generalize β (false, true) (true, false) = r; generalize β (false, true) (false, true) = s
            revert p q r s; decide))
  have a := anti X Z
  rw [show Bc X Z = true from rfl] at a
  rw [qX, qZ] at form
  cases h : β X Z
  · left; intro u v; rw [form, h]; have : β Z X = true := by rw [h] at a; revert a; cases β Z X <;> simp
    rw [this]; obtain ⟨p, q⟩ := u; obtain ⟨r, t⟩ := v; revert p q r t; decide
  · right; intro u v; rw [form, h]; have : β Z X = false := by rw [h] at a; revert a; cases β Z X <;> simp
    rw [this]; obtain ⟨p, q⟩ := u; obtain ⟨r, t⟩ := v; revert p q r t; decide
/-- **And the two differ only by the sign of J** (relabel_J). u₁·v₂ is u₂·v₁ changed by q(u + v) - q(u) - q(v) with
q(u) = u₁·u₂, which is 1 only on J: changing the sign of the word J turns one into the other -/
theorem relabel_J (u v : C) : right u v = (left u v ^^ ((plus u v).1 && (plus u v).2) ^^ (u.1 && u.2) ^^ (v.1 && v.2)) := by
  obtain ⟨p, q⟩ := u; obtain ⟨r, t⟩ := v; revert p q r t; decide
/-! Any number of wires (Obl.lean's charges: own, BB, and `left` added over the wires) -/
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
def zeroC : Many := fun _ => (false, false)
def own : Nat → Many → Bool
  | 0, _ => false
  | n+1, u => own n u ^^ left (u n) (u n)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ Bc (u n) (v n)
def lf : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => lf n u v ^^ left (u n) (v n)
def supp (n : Nat) (u : Many) : Prop := ∀ i, n ≤ i → u i = (false, false)
/-- The first k wires of u, and its wire k -/
def res (k : Nat) (u : Many) : Many := fun i => if i < k then u i else (false, false)
def top (k : Nat) (u : Many) : Many := fun i => if i = k then u k else (false, false)
theorem res_succ (k : Nat) (u : Many) : res (k + 1) u = padd (res k u) (top k u) := by
  funext i; simp only [res, top, padd, plus]
  by_cases h : i < k
  · rw [if_pos (by omega), if_pos h, if_neg (by omega)]; simp
  · by_cases e : i = k
    · subst e; rw [if_pos (by omega), if_neg h, if_pos rfl]; simp
    · rw [if_neg (by omega), if_neg h, if_neg e]; simp
theorem res_zero (u : Many) : res 0 u = zeroC := by funext i; simp [res, zeroC]
theorem res_full (n : Nat) (u : Many) (h : supp n u) : res n u = u := by
  funext i; simp only [res]; split
  · rfl
  · rw [h i (by omega)]
theorem res_add (k : Nat) (u v : Many) : res k (padd u v) = padd (res k u) (res k v) := by
  funext i; simp only [res, padd, plus]; split <;> simp
theorem top_add (k : Nat) (u v : Many) : top k (padd u v) = padd (top k u) (top k v) := by
  funext i; simp only [top, padd, plus]; split <;> simp
theorem BB_disj : ∀ n (v w : Many), (∀ i, i < n → v i = (false, false) ∨ w i = (false, false)) → BB n v w = false
  | 0, _, _, _ => rfl
  | n+1, v, w, h => by
    simp only [BB, BB_disj n v w (fun i hi => h i (by omega))]
    rcases h n (by omega) with e | e <;> rw [e] <;> simp [Bc]
theorem BB_xz (n k : Nat) (hk : k < n) :
    BB n (fun i => if i = k then (true, false) else (false, false)) (fun i => if i = k then (false, true) else (false, false)) = true := by
  induction n with
  | zero => omega
  | succ m ih =>
    simp only [BB]
    by_cases e : k = m
    · subst e
      rw [BB_disj k _ _ (fun i hi => by rw [if_neg (by omega)]; simp)]
      simp [Bc]
    · rw [ih (by omega)]; simp [Bc, show m ≠ k from fun h => e h.symm]
/-- A sign rule: a price β of putting u before v that adds up in each charge, whose two orders differ exactly by otherness,
and for which the swap and the mark of each wire are questions -/
structure Rule (n : Nat) (β : Many → Many → Bool) : Prop where
  bl : ∀ u v w, β (padd u v) w = (β u w ^^ β v w)
  br : ∀ u v w, β u (padd v w) = (β u v ^^ β u w)
  anti : ∀ u v, (β u v ^^ β v u) = BB n u v
  qx : ∀ k, k < n → β (fun i => if i = k then (true, false) else (false, false)) (fun i => if i = k then (true, false) else (false, false)) = false
  qz : ∀ k, k < n → β (fun i => if i = k then (false, true) else (false, false)) (fun i => if i = k then (false, true) else (false, false)) = false
theorem Rule.zl {n : Nat} {β : Many → Many → Bool} (R : Rule n β) (w : Many) : β zeroC w = false := by
  have := R.bl zeroC zeroC w
  rw [show padd zeroC zeroC = zeroC from funext fun i => by simp [padd, plus, zeroC]] at this
  revert this; cases β zeroC w <;> simp
theorem Rule.zr {n : Nat} {β : Many → Many → Bool} (R : Rule n β) (u : Many) : β u zeroC = false := by
  have := R.br u zeroC zeroC
  rw [show padd zeroC zeroC = zeroC from funext fun i => by simp [padd, plus, zeroC]] at this
  revert this; cases β u zeroC <;> simp
/-- Wire k of u is the swap of wire k, the mark of wire k, both, or nothing -/
theorem top_cases (k : Nat) (u : Many) : top k u = padd (if (u k).1 then (fun i => if i = k then (true, false) else (false, false)) else zeroC)
    (if (u k).2 then (fun i => if i = k then (false, true) else (false, false)) else zeroC) := by
  funext i; simp only [top, padd, plus, zeroC]
  obtain ⟨p, q⟩ := u k
  by_cases h : i = k <;> cases p <;> cases q <;> simp [h, zeroC]
/-- **Every sign rule gives the same questions** (own_forced): β(u, u) is .obl's own change, for every charge -/
theorem own_forced (n : Nat) (β : Many → Many → Bool) (R : Rule n β) (u : Many) (hu : supp n u) : β u u = own n u := by
  have step : ∀ k, k ≤ n → β (res k u) (res k u) = own k u := by
    intro k
    induction k with
    | zero => intro _; rw [res_zero, R.zl]; rfl
    | succ k ih =>
      intro hk
      rw [res_succ, R.bl, R.br, R.br, ih (by omega)]
      have d : (β (res k u) (top k u) ^^ β (top k u) (res k u)) = false := by
        rw [R.anti]; exact BB_disj n _ _ (fun i _ => by
          simp only [res, top]; by_cases h : i < k
          · right; rw [if_neg (by omega)]
          · left; rw [if_neg h])
      have tt : β (top k u) (top k u) = left (u k) (u k) := by
        rw [top_cases]
        have xz := R.anti (fun i => if i = k then (true, false) else (false, false)) (fun i => if i = k then (false, true) else (false, false))
        rw [BB_xz n k (by omega)] at xz
        obtain ⟨p, q⟩ := u k
        have qx := R.qx k (by omega); have qz := R.qz k (by omega)
        cases p <;> cases q <;> simp only [Bool.false_eq_true, ↓reduceIte, R.bl, R.br, R.zl, R.zr, qx, qz, left] <;>
          revert xz <;> generalize β (fun i => if i = k then (true, false) else (false, false))
            (fun i => if i = k then (false, true) else (false, false)) = a <;>
          generalize β (fun i => if i = k then (false, true) else (false, false))
            (fun i => if i = k then (true, false) else (false, false)) = b <;> revert a b <;> decide
      simp only [own]
      revert d; rw [tt]
      generalize β (res k u) (top k u) = a; generalize β (top k u) (res k u) = b
      generalize β (res k u) (res k u) = c; generalize own k u = e; generalize left (u k) (u k) = f
      revert a b e f; decide
  have := step n (Nat.le_refl n); rwa [res_full n u hu] at this
theorem lf_addl : ∀ n a b c, lf n (padd a b) c = (lf n a c ^^ lf n b c)
  | 0, _, _, _ => rfl
  | n+1, a, b, c => by
    simp only [lf, lf_addl n a b c, padd]; generalize lf n a c = x; generalize lf n b c = y
    obtain ⟨p, q⟩ := a n; obtain ⟨r, t⟩ := b n; obtain ⟨u, w⟩ := c n; revert x y p q r t u w; decide
theorem lf_addr : ∀ n a b c, lf n a (padd b c) = (lf n a b ^^ lf n a c)
  | 0, _, _, _ => rfl
  | n+1, a, b, c => by
    simp only [lf, lf_addr n a b c, padd]; generalize lf n a b = x; generalize lf n a c = y
    obtain ⟨p, q⟩ := a n; obtain ⟨r, t⟩ := b n; obtain ⟨u, w⟩ := c n; revert x y p q r t u w; decide
theorem lf_BB : ∀ n u v, (lf n u v ^^ lf n v u) = BB n u v
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [lf, BB, ← lf_BB n u v]; generalize lf n u v = x; generalize lf n v u = y
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; revert x y p q r t; decide
theorem lf_diag (a : C) (ha : (a.1 && a.2) = false) : ∀ n k, lf n (fun i => if i = k then a else (false, false))
    (fun i => if i = k then a else (false, false)) = false
  | 0, _ => rfl
  | n+1, k => by
    simp only [lf, lf_diag a ha n k]; by_cases h : n = k
    · rw [if_pos h]; obtain ⟨p, q⟩ := a; simp only [left]; revert ha; cases p <;> cases q <;> simp
    · rw [if_neg h]; rfl
/-- **Every sign rule is .obl's `left` up to renaming the signs of words** (rule_is_left). For a sign rule β on n wires there
is q with β(u, v) = left(u, v) + q(u + v) + q(u) + q(v): giving each word u the sign (-1)^q(u) turns `left` into β. So the
price of order, read as `change` of the mark of u and the swap of v, is forced -/
theorem rule_is_left (n : Nat) (β : Many → Many → Bool) (R : Rule n β) :
    ∃ q : Many → Bool, ∀ u v, supp n u → supp n v → β u v = (lf n u v ^^ (q (padd u v) ^^ q u ^^ q v)) := by
  obtain ⟨γ, hγ⟩ : ∃ γ : Many → Many → Bool, ∀ u v, γ u v = (β u v ^^ lf n u v) := ⟨_, fun _ _ => rfl⟩
  have gl : ∀ u v w, γ (padd u v) w = (γ u w ^^ γ v w) := fun u v w => by
    simp only [hγ, R.bl, lf_addl]; generalize β u w = a; generalize β v w = b; generalize lf n u w = c
    generalize lf n v w = d; revert a b c d; decide
  have gr : ∀ u v w, γ u (padd v w) = (γ u v ^^ γ u w) := fun u v w => by
    simp only [hγ, R.br, lf_addr]; generalize β u v = a; generalize β u w = b; generalize lf n u v = c
    generalize lf n u w = d; revert a b c d; decide
  have gs : ∀ u v, γ u v = γ v u := fun u v => by
    have h1 := R.anti u v; have h2 := lf_BB n u v; simp only [hγ]
    revert h1 h2; generalize β u v = a; generalize β v u = b; generalize lf n u v = c; generalize lf n v u = d
    generalize BB n u v = e; revert a b c d e; decide
  have g0 : ∀ w, γ zeroC w = false := fun w => by
    have := gl zeroC zeroC w
    rw [show padd zeroC zeroC = zeroC from funext fun i => by simp [padd, plus, zeroC]] at this
    revert this; cases γ zeroC w <;> simp
  have g0' : ∀ u, γ u zeroC = false := fun u => by rw [gs]; exact g0 u
  have gxx : ∀ k, k < n → γ (fun i => if i = k then (true, false) else (false, false))
      (fun i => if i = k then (true, false) else (false, false)) = false := fun k hk => by
    rw [hγ, R.qx k hk, lf_diag (true, false) rfl]; rfl
  have gzz : ∀ k, k < n → γ (fun i => if i = k then (false, true) else (false, false))
      (fun i => if i = k then (false, true) else (false, false)) = false := fun k hk => by
    rw [hγ, R.qz k hk, lf_diag (false, true) rfl]; rfl
  obtain ⟨gxz, hgxz⟩ : ∃ g : Nat → Bool, ∀ k, g k = γ (fun i => if i = k then (true, false) else (false, false))
      (fun i => if i = k then (false, true) else (false, false)) := ⟨_, fun _ => rfl⟩
  obtain ⟨q, q0, qs⟩ : ∃ q : Nat → Many → Bool, (∀ u, q 0 u = false) ∧
      ∀ k u, q (k + 1) u = (q k u ^^ γ (res k u) (top k u) ^^ ((u k).1 && (u k).2 && gxz k)) :=
    ⟨fun m u => Nat.rec false (fun k qk => qk ^^ γ (res k u) (top k u) ^^ ((u k).1 && (u k).2 && gxz k)) m,
      fun _ => rfl, fun _ _ => rfl⟩
  have tt : ∀ k, k < n → ∀ u v, γ (top k u) (top k v) = (((u k).1 && (v k).2 ^^ (u k).2 && (v k).1) && gxz k) := by
    intro k hk u v
    rw [top_cases k u, top_cases k v]
    have sym := gs (fun i => if i = k then (true, false) else (false, false)) (fun i => if i = k then (false, true) else (false, false))
    have gk := hgxz k
    obtain ⟨p, p'⟩ := u k; obtain ⟨r, r'⟩ := v k
    cases p <;> cases p' <;> cases r <;> cases r' <;>
      simp only [Bool.false_eq_true, ↓reduceIte, gl, gr, g0, g0', gxx k hk, gzz k hk, ← sym, ← gk] <;>
      generalize gxz k = g <;> revert g <;> decide
  have main : ∀ k, k ≤ n → ∀ u v, γ (res k u) (res k v) = (q k (padd u v) ^^ q k u ^^ q k v) := by
    intro k
    induction k with
    | zero => intro _ u v; rw [res_zero, res_zero, g0, q0, q0, q0]; rfl
    | succ k ih =>
      intro hk u v
      rw [res_succ, res_succ, gl, gr, gr, ih (by omega), qs, qs, qs, res_add, top_add, gl, gr, gr, tt k (by omega),
        gs (top k u) (res k v)]
      simp only [padd, plus]
      generalize q k (padd u v) = A; generalize q k u = B; generalize q k v = D
      generalize γ (res k u) (top k v) = E; generalize γ (res k v) (top k u) = G
      generalize γ (res k u) (top k u) = H; generalize γ (res k v) (top k v) = I
      obtain ⟨p, p'⟩ := u k; obtain ⟨r, r'⟩ := v k
      generalize gxz k = g
      revert A B D E G H I p p' r r' g; decide
  refine ⟨q n, fun u v hu hv => ?_⟩
  have := main n (Nat.le_refl n) u v
  rw [res_full n u hu, res_full n v hv, hγ] at this
  revert this; generalize β u v = a; generalize lf n u v = b; generalize q n (padd u v) = c; generalize q n u = d
  generalize q n v = e; revert a b c d e; decide
/-- **`left` is a sign rule** (left_is_rule): .obl's own price of order meets all of it -/
theorem left_is_rule (n : Nat) : Rule n (lf n) :=
  ⟨lf_addl n, lf_addr n, lf_BB n, fun k _ => lf_diag (true, false) rfl n k, fun k _ => lf_diag (false, true) rfl n k⟩
end Order


#print axioms Order.price_one_pair
#print axioms Order.relabel_J
#print axioms Order.own_forced
#print axioms Order.rule_is_left
#print axioms Order.left_is_rule
