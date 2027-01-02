s/    rw \[z, map_zero, ZMod\.natCast_eq_one_iff_odd\.2 odd \|>\.symm ▸ rfl\] at h\n    exact zero_ne_one \(h\.trans \(ZMod\.natCast_eq_one_iff_odd\.2 odd\)\)\n/    rw [z, map_zero, ZMod.eq_one_iff_odd.2 odd] at h\n    exact zero_ne_one h\n/ or die 1;
s/ZMod\.natCast_eq_one_iff_odd\.1/ZMod.eq_one_iff_odd.1/ or die 2;
s/theorem just_three \(D : Set V\) \(self : ∀ v, B v v = 0\) /theorem just_three (D : Set V) / or die 3;
