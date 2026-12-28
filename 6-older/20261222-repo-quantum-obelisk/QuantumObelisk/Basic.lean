import DifferentialGeometry.Geometry.Comparison.BonnetMyers.Diameter

/-!
Smoke test for the DifferentialGeometry dependency: a module whose import
closure is small enough (383 modules) to build locally.
-/

def hello := "world"

-- Kernel-level audit: should list only propext, Classical.choice, Quot.sound.
#print axioms DifferentialGeometry.Geometry.Riemannian.BonnetMyers.bonnet_myers_diameter_of_ricci_bound
