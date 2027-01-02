s/have ha : a\.length ≤ j := by simpa using ha\n      have hb : b\.length ≤ j := by simpa using hb/have ha' : a.length ≤ j := by simpa using ha\n      have hb' : b.length ≤ j := by simpa using hb/ or die 1;
s/      · exact left a b ha\n/      · convert left a b ha' using 3\n/ or die 2;
s/      · exact right a b ha\n/      · convert right a b ha' using 3\n/ or die 3;
s/rw \[h, card_product, mul_right_comm\]; exact Nat\.mul_le_mul_right _ \(ih b \(fun h => ne \(by rw \[h\]\)\) j ha hb e\.1\)/have g := Nat.mul_le_mul_right (T μ B (k + j) e.2).card (ih b (fun h => ne (by rw [h])) j ha' hb' e.1)\n        rw [mul_right_comm, ← card_product, ← h] at g; convert g using 3/ or die 4;
s/rw \[h, card_product, mul_assoc\]; exact Nat\.mul_le_mul_left _ \(ih b \(fun h => ne \(by rw \[h\]\)\) j ha hb e\.2\)/have g := Nat.mul_le_mul_left (T μ B (k + j) e.1).card (ih b (fun h => ne (by rw [h])) j ha' hb' e.2)\n        rw [← mul_assoc, ← card_product, ← h] at g; convert g using 3/ or die 5;
