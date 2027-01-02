import Packing

namespace Hidden
open Packing CommonOnly FirstVisit
open scoped MatrixOrder ComplexOrder
set_option autoImplicit false

theorem suffix (u v : W) (h : label u=label v) (w : W) :
    label (u++w)=label (v++w) := by
  induction w using List.reverseRecOn with
  | nil => simpa using h
  | append_singleton w b ih =>
    rw [← List.append_assoc,← List.append_assoc,moves,moves,ih]

theorem sources (s : Native.Seed) :
    Paired.ExactPair (PairedDevice.observed s) A BAB ∧
    (∀ w : W, (C (A++w),PairedDevice.observed s (A++w))=
      (C (BAB++w),PairedDevice.observed s (BAB++w))) := by
  refine ⟨(PairedDevice.complete s).2.1,fun w => ?_⟩
  have k := congrArg Packing.code (suffix A BAB (by decide +kernel) w)
  rw [(observable s _).1,(observable s _).1] at k
  exact Prod.ext (Fin.ext (Prod.mk.inj k).1) (Prod.mk.inj k).2

theorem sector {d : ℕ} (t : Run d) (n : ℕ) (i : J) (p : ℝ)
    (h : ∀ w : W, w.length≤n → label w=i → p ≤ Monitor.mass (t.post w)) :
    (slots n i : ℝ)*p ≤ Monitor.mass (t.cap i) :=
  Packing.all t p n i weight (fun _ _ a => Monitor.trMono a) h

end Hidden
#print axioms Hidden.suffix
#print axioms Hidden.sources
#print axioms Hidden.sector
