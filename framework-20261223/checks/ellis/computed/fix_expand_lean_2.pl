# Turns Expand.lean (c081b89e) into the next one: perl -0pi fix_expand_lean.pl Expand.lean
# `slows` and `stretched` asked for the law at all times. A closed space that falls back has a first and a last time, so it did not meet that. Now the law near one time is enough.
s{\(t : ℝ\) \(ha : ∀ s, 0 < a s\) \(h1 : ∀ s, HasDerivAt a \(r s\) s\) \(h2 : HasDerivAt r q t\) \(law : ∀ s, a s \* \(1 \+ r s \^ 2\) = A\)}{(t : ℝ) (ha : 0 < a t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (law : ∀ᶠ s in nhds t, a s * (1 + r s ^ 2) = A)};
s{have d := \(h1 t\)\.mul}{have d := h1.mul};
s{0 t := by rw \[show \(fun s => a s \* \(1 \+ r s \^ 2\)\) = fun _ => A from funext law\]; exact hasDerivAt_const t A}{0 t := (hasDerivAt_const t A).congr_of_eventuallyEq law};
s{resolve_left moving\n  have p := ha t\n}{resolve_left moving\n  have p := ha\n};
s{rw \[← law t\]}{rw [← law.self_of_nhds]};
s{\(D b t : ℝ\) \(hl : ∀ s, 0 < l s\) \(hT : ∀ s, HasDerivAt T \(1 / l s\) s\) \(way : ∀ s, T \(R s\) = T s \+ D\)}{(D b t : ℝ) (hl : 0 < l t) (hl2 : 0 < l (R t)) (hT : HasDerivAt T (1 / l t) t) (hT2 : HasDerivAt T (1 / l (R t)) (R t)) (way : ∀ᶠ s in nhds t, T (R s) = T s + D)};
s{have x := \(hT \(R t\)\)\.comp t hR}{have x := hT2.comp t hR};
s{\(1 / l t\) t := by rw \[show T ∘ R = fun s => T s \+ D from funext way\]; exact \(hT t\)\.add_const D}{(1 / l t) t := (hT.add_const D).congr_of_eventuallyEq way};
s{have p := hl \(R t\); have q := hl t}{have p := hl2; have q := hl};
