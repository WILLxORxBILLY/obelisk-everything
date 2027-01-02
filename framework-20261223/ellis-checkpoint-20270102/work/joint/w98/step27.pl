s{end Corner\n}{/-- **12. Step 27, with the kept thing in place of the 1.** X, Y, Z are the three words of one cell, and the made things are i X, i Y, i Z, each of square -1, as is i, the kept one. Then t i + x iX + y iY + z iZ has the determinant -(t² - x² - y² - z²): one against three. (Asked by the Lincoln session.) -/
theorem kept_in_place_of_one (t x y z : ℂ) : Matrix.det (t • (Complex.I • (1 : Matrix (Fin 2) (Fin 2) ℂ)) + x • (Complex.I • !![0, 1; 1, 0]) + y • (Complex.I • !![0, -Complex.I; Complex.I, 0]) + z • (Complex.I • !![1, 0; 0, -1])) = -(t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2) := by
  rw [Matrix.det_fin_two]; simp [Matrix.one_apply]
  linear_combination (t ^ 2 - x ^ 2 - z ^ 2 + y ^ 2 * Complex.I ^ 2) * Complex.I_sq
end Corner
} or die 1;
$_ .= "#print axioms Corner.kept_in_place_of_one\n";
