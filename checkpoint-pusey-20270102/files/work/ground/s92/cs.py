p='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/CountsAndSign.lean'; s=open(p,encoding='utf8').read()
i=s.index("  -- a = b(y, x) - b(x, y)\n"); 
s=s[:i]+'''  have hS : b y x - b x y = m x + m y - m z := by rw [m1]; abel
  have hS' : b x y - b y x = m y + m x - m z := sub_eq_iff_eq_add'.mpr m2
  have a2 : (b y x - b x y) + (b y x - b x y) = 0 := by
    have : b y x - b x y = b x y - b y x := by rw [hS, hS']; abel
    calc (b y x - b x y) + (b y x - b x y) = (b x y - b y x) + (b y x - b x y) := by rw [← this]
      _ = 0 := by abel
  have zy : b z y = b y z + (b y x - b x y) := by rw [n2, n1]; abel
  have xz : b x z = b z x + (b y x - b x y) := by rw [n4, n3, n2, n1]; abel
  have hzx : b z x = b x y + n y + n y := by rw [n3, n1]; abel
  have hyz : b y z = b x y + (n y - m z + m x) + (n y - m z + m x) := by
    have e : b y z + (m y + m z - m x) = b z x + (m x + m y - m z) := by rw [← m3, xz, hS]
    have e2 : b y z = b z x + (m x + m y - m z) - (m y + m z - m x) := eq_sub_of_add_eq e
    rw [e2, hzx]; abel
  refine ⟨fun | .x => b x y + n y | .y => b x y + (n y - m z + m x) | .z => b x y + n y + n y - m z + m x, b y x - b x y, a2, ?_⟩
  intro p r o
  cases p <;> cases r <;> first | exact absurd rfl o | skip
  · show b x y = _ + (0 : A); simp only [third]; abel
  · show b x z = _ + (b y x - b x y); rw [xz, hzx]; simp only [third]; abel
  · show b y x = _ + (b y x - b x y); simp only [third]; abel
  · show b y z = _ + (0 : A); rw [hyz]; simp only [third]; abel
  · show b z x = _ + (0 : A); rw [hzx]; simp only [third]; abel
  · show b z y = _ + (b y x - b x y); rw [zy, hyz]; simp only [third]; abel
theorem bit_xor (e f : Bool) (a : A) (h : a + a = 0) : bit (xor e f) a = bit e a + bit f a := by
  cases e <;> cases f <;> simp [bit, h]
/-- **4. All that it can say.** Such a reading, in any commutative group: how often x went in, how often y went in, the sign, and a name for each meaning. Nothing else of how a
thing was made: not the order beyond the sign, not the depth, not the brackets. -/
theorem all_it_says (X₀ Y₀ : A) (b : M → M → A) (h : Same nx b) (k : Same sw b) :
    ∃ (X Y a : A) (c : M → A), a + a = 0 ∧ ∀ d, Made d → say X₀ Y₀ b d = nX d • X + nY d • Y + bit (rd d) a - c (mean d) := by
  obtain ⟨c, a, a2, hb⟩ := rule_is b h k
  refine ⟨X₀ + c x, Y₀ + c y, a, c, a2, fun d m => ?_⟩
  induction m with
  | x => show X₀ = (1 : ℕ) • (X₀ + c x) + (0 : ℕ) • (Y₀ + c y) + 0 - c x; rw [one_nsmul, zero_nsmul]; abel
  | y => show Y₀ = (0 : ℕ) • (X₀ + c x) + (1 : ℕ) • (Y₀ + c y) + 0 - c y; rw [one_nsmul, zero_nsmul]; abel
  | fire u v _ _ o iu iv =>
    show say X₀ Y₀ b u + say X₀ Y₀ b v + b (mean u) (mean v) = (nX u + nX v) • (X₀ + c x) + (nY u + nY v) • (Y₀ + c y) +
      bit (xor (xor (rd u) (rd v)) (sign (mean u) (mean v))) a - c (third (mean u) (mean v))
    rw [iu, iv, hb _ _ o, bit_xor _ _ a a2, bit_xor _ _ a a2, add_nsmul, add_nsmul]; abel
/-- the sign meets the one line of step 124 -/
theorem sign_drops (s t c : Th) (st : mean s ≠ mean t) (sc : mean s ≠ mean c) (tc : mean t ≠ mean c) :
    mean (.made (.made s c) (.made t c)) = mean (.made s t) ∧ rd (.made (.made s c) (.made t c)) = rd (.made s t) := by
  refine ⟨?_, ?_⟩
  · show third (third _ _) (third _ _) = third _ _
    revert st sc tc; cases mean s <;> cases mean t <;> cases mean c <;> decide
  · show xor (xor (xor (xor (rd s) (rd c)) (sign (mean s) (mean c))) (xor (xor (rd t) (rd c)) (sign (mean t) (mean c)))) (sign (third (mean s) (mean c)) (third (mean t) (mean c))) =
      xor (xor (rd s) (rd t)) (sign (mean s) (mean t))
    revert st sc tc; cases mean s <;> cases mean t <;> cases mean c <;> cases rd s <;> cases rd t <;> cases rd c <;> decide
/-- **5. What the one line rules out is counting beyond twos, and nothing else.** For a reading as in 4: a third that goes into both makers drops out, always, exactly when what x adds
and what y adds are nothing if added twice. -/
theorem line_is_by_twos (X Y a : A) (c : M → A) (W : Th → A) (hW : ∀ d, Made d → W d = nX d • X + nY d • Y + bit (rd d) a - c (mean d)) :
    (∀ s t c, Made s → Made t → Made c → mean s ≠ mean t → mean s ≠ mean c → mean t ≠ mean c → W (.made (.made s c) (.made t c)) = W (.made s t)) ↔
      X + X = 0 ∧ Y + Y = 0 := by
  have diff : ∀ s t c, Made s → Made t → Made c → mean s ≠ mean t → mean s ≠ mean c → mean t ≠ mean c →
      W (.made (.made s c) (.made t c)) = W (.made s t) + (nX c • (X + X) + nY c • (Y + Y)) := fun s t e ms mt me st sc tc => by
    have o : mean (.made s e) ≠ mean (.made t e) := by
      show third _ _ ≠ third _ _; revert st sc tc; cases mean s <;> cases mean t <;> cases mean e <;> decide
    rw [hW _ (.fire _ _ (.fire _ _ ms me sc) (.fire _ _ mt me tc) o), hW _ (.fire _ _ ms mt st), (sign_drops s t e st sc tc).1, (sign_drops s t e st sc tc).2]
    show (nX s + nX e + (nX t + nX e)) • X + (nY s + nY e + (nY t + nY e)) • Y + _ - _ = (nX s + nX t) • X + (nY s + nY t) • Y + _ - _ + _
    simp only [add_nsmul, nsmul_add]; abel
  constructor
  · intro h
    have xy : Made (.made .x .y) := .fire _ _ .x .y (by decide)
    have h1 := h .y (.made .x .y) .x .y xy .x (by decide) (by decide) (by decide)
    have h2 := h .x (.made .x .y) .y .x xy .y (by decide) (by decide) (by decide)
    rw [diff .y (.made .x .y) .x .y xy .x (by decide) (by decide) (by decide)] at h1
    rw [diff .x (.made .x .y) .y .x xy .y (by decide) (by decide) (by decide)] at h2
    have k1 := add_right_eq_self.mp h1
    have k2 := add_right_eq_self.mp h2
    constructor
    · simpa [nX, nY] using k1
    · simpa [nX, nY] using k2
  · rintro ⟨h1, h2⟩ s t e ms mt me st sc tc
    rw [diff s t e ms mt me st sc tc, h1, h2]; simp
end CountsAndSign
#print axioms CountsAndSign.order_is_two
#print axioms CountsAndSign.one_for_all
#print axioms CountsAndSign.rule_is
#print axioms CountsAndSign.all_it_says
#print axioms CountsAndSign.line_is_by_twos
'''
open(p,'w',encoding='utf8').write(s)
