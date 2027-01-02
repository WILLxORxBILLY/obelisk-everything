# Turns Empty.lean (67dfdb67) into the next one: perl -0pi fix_empty_lean.pl Empty.lean
# `speeds_up` and `from_the_start` asked for the law at all times. Most closed spaces have a first time, so they did not meet that. Now near one time, or on a stretch of time, is enough.
s{\(ha : ∀ s, 0 < a s\) \(h1 : ∀ s, HasDerivAt a \(r s\) s\) \(h2 : HasDerivAt r q t\) \(law : ∀ s, r s \^ 2 \+ 1}{(ha : 0 < a t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (law : ∀ᶠ s in nhds t, r s ^ 2 + 1};
s{have p := ha t\n  have d :}{have p := ha\n  have d :};
s{\.div \(h1 t\) p\.ne'\)\.add \(\(\(h1 t\)\.pow 2\)}{.div h1 p.ne').add ((h1.pow 2)};
s{  rw \[show \(fun s => r s \^ 2 \+ 1\) = fun s => A / a s \+ B \* a s \^ 2 from funext law\] at d\n  have u := d\.unique e}{  have u := d.unique (e.congr_of_eventuallyEq law)};
s{theorem from_the_start \(a r q : ℝ → ℝ\) \(A : ℝ\) \(ha : ∀ s, 0 < a s\) \(h1 : ∀ s, HasDerivAt a \(r s\) s\) \(h2 : ∀ s, HasDerivAt r \(q s\) s\) \(rule : ∀ s, }{theorem from_the_start (a r q : ℝ → ℝ) (A X Y : ℝ) (ha : ∀ s ∈ Set.Ioo X Y, 0 < a s) (h1 : ∀ s ∈ Set.Ioo X Y, HasDerivAt a (r s) s) (h2 : ∀ s ∈ Set.Ioo X Y, HasDerivAt r (q s) s) (rule : ∀ s ∈ Set.Ioo X Y, };
s{∃ B, ∀ s, r s \^ 2}{∃ B, ∀ s ∈ Set.Ioo X Y, r s ^ 2};
s{have z : ∀ s, HasDerivAt}{have z : ∀ s ∈ Set.Ioo X Y, HasDerivAt};
s{intro s; have p := \(ha s\)\.ne'\n    have := \(\(\(\(h2 s\)(.*?)\(h1 s\) p\)\)\.div \(\(h1 s\)}{intro s hs; have p := (ha s hs).ne'\n    have := ((((h2 s hs)$1(h1 s hs) p)).div ((h1 s hs)};
s{linarith \[rule s\]}{linarith [rule s hs]};
s{  have c := is_const_of_deriv_eq_zero \(fun s => \(z s\)\.differentiableAt\) \(fun s => \(z s\)\.deriv\)\n  refine ⟨\(1 \+ r 0 \^ 2 - A / a 0\) / a 0 \^ 2, fun s => \?_⟩\n  have h := c s 0; simp only at h\n  have p := \(ha s\)\.ne'}{  rcases (Set.Ioo X Y).eq_empty_or_nonempty with no | ⟨o, ho⟩
  · exact ⟨0, fun s hs => absurd hs (by rw [no]; exact Set.not_mem_empty s)⟩
  have key : ∀ h ∈ Set.Ioo X Y, ∀ k ∈ Set.Ioo X Y, h ≤ k → (1 + r k ^ 2 - A / a k) / a k ^ 2 = (1 + r h ^ 2 - A / a h) / a h ^ 2 := fun h hh k hk le =>
    constant_of_has_deriv_right_zero (f := fun s => (1 + r s ^ 2 - A / a s) / a s ^ 2) (fun x hx => (z x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (z x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩
  refine ⟨(1 + r o ^ 2 - A / a o) / a o ^ 2, fun s hs => ?_⟩
  have h : (1 + r s ^ 2 - A / a s) / a s ^ 2 = (1 + r o ^ 2 - A / a o) / a o ^ 2 := by
    rcases le_total s o with le | le
    · exact (key s hs o ho le).symm
    · exact key o ho s hs le
  have p := (ha s hs).ne'};
