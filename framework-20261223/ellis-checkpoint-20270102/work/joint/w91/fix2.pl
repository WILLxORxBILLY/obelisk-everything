s/simp \[self, o, oy, xy, yx, sx, sy, add_comm y x\]/simp [self, o, oy, xy, yx, sx, sy, add_comm y x, show (1 + 1 : ZMod 2) = 0 from rfl]/ or die 1;
s/by_contra nk; exact this\.1 ⟨fun h => absurd h no, fun h => absurd h nk⟩/by_contra nk; exact this ⟨fun h => absurd h no, fun h => absurd h nk⟩/ or die 2;
