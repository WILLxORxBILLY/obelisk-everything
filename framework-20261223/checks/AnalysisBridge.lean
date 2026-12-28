import ObeliskV6.Analysis.Information.FormTemperature
import ObeliskV6.Analysis.Information.BoostTemperature
import ObeliskV6.Analysis.Information.HilbertTriangle
import ObeliskV6.Analysis.Information.FormEntropy
import ObeliskV6.Analysis.Information.BlochBall
import ObeliskV6.Analysis.Information.FaithfulOneBit
/-! # The chain's geometry and entropy steps in the existing Analysis layer (v6, Mathlib v4.36.0)
Framework session, Dec 25. Statements and axioms of the existing theorems that prove
chain steps 12 to 17. -/
open ObeliskV6.Analysis.Information
#check @FormTemperature.one_quantity          -- step 17: Hilbert distance = boost rapidity = inverse temperature
#check @BoostTemperature.beta_is_distance     -- step 17
#check @HilbertDisk.hilbert_triangle      -- step 16: the Hilbert distance is a (pseudo)metric
#check @FormEntropy.det_state                 -- step 13: det ρ = (1 − r²)/4, i.e. δ = 4 det ρ
#check @FormEntropy.spectral_function_of_det  -- steps 13–15: every spectral quantity is a function of det
#check @FormEntropy.fisher_binary             -- step 16: the binary Fisher information
#check @FormEntropy.boundary_iff_equal        -- step 15: the cone boundary as an equality of entropies
#check @BlochBall.factor_through_r            -- step 27: the ball reduces to the real slice
#check @FaithfulOneBit.one_bit_faithful       -- step 12: one bit on a faithful state forces PVP = 0
#print axioms FormTemperature.one_quantity
#print axioms FormEntropy.fisher_binary
#print axioms FaithfulOneBit.one_bit_faithful
