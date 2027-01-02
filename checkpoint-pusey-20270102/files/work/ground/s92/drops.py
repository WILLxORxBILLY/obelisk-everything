C='/home/user/obelisk-everything/framework-20261223/checks/'; T='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'
s=open(C+'OneOpposite.lean',encoding='utf8').read(); assert 'DropsOut' not in s
a="end Reading\n/-! ## The demand is met in every frame: by the sign -/"; assert s.count(a)==1
new='''/-! ## The demand in one line (CHAIN step 124) -/
/-- **A third that goes into both makers drops out.** For s, t and c each other to the other two: [[s, c], [t, c]] and [[c, s], [c, t]] are read as [s, t]. -/
structure DropsOut (R : Reading) : Prop where
  second : ∀ s t c, R.ot s t = true → R.ot s c = true → R.ot t c = true → R.op (R.op s c) (R.op t c) = R.op s t
  first : ∀ s t c, R.ot s t = true → R.ot s c = true → R.ot t c = true → R.op (R.op c s) (R.op c t) = R.op s t
theorem flip {s t : R.S} (o : R.ot s t = true) : R.ot t s = true := by rw [ot_symm]; exact o
/-- what is made of a and b is other to a and to b -/
theorem oL {a b : R.S} (o : R.ot a b = true) : R.ot (R.op a b) a = true := by rw [ot_op o, ot_self, flip o]; rfl
theorem oR {a b : R.S} (o : R.ot a b = true) : R.ot (R.op a b) b = true := by rw [ot_op o, ot_self, o]; rfl
namespace DropsOut
variable (h : R.DropsOut) {a b : R.S} (o : R.ot a b = true)
include h o
theorem f1 : R.op (R.op a b) (R.op (R.op a b) b) = R.op a (R.op a b) := h.second a (R.op a b) b (flip (oL o)) o (oR o)
theorem f2 : R.op (R.op a (R.op a b)) (R.op a b) = R.op (R.op a b) b := h.first (R.op a b) b a (oR o) (oL o) (flip o)
theorem f3 : R.op (R.op (R.op a b) b) (R.op a b) = R.op (R.op a b) a := h.second (R.op a b) a b (oL o) (oR o) o
theorem f4 : R.op (R.op a b) (R.op a (R.op a b)) = R.op b (R.op a b) := h.first b (R.op a b) a (flip (oR o)) (flip o) (oL o)
theorem uv : R.op (R.op a (R.op a b)) (R.op (R.op a b) b) = R.op b a := by
  have k := f2 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, f4 h o] at k
  rw [← k]; exact h.second b a (R.op a b) (flip o) (flip (oR o)) (flip (oL o))
theorem vu : R.op (R.op (R.op a b) b) (R.op a (R.op a b)) = R.op a b := by
  have k := f4 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, f4 h o] at k
  rw [← k]; exact h.second a b (R.op a b) o (flip (oL o)) (flip (oR o))
omit h in
theorem ouz : R.ot (R.op a (R.op a b)) (R.op a b) = true := oR (flip (oL o))
theorem wu : R.op (R.op b a) (R.op a (R.op a b)) = R.op (R.op a b) b := by
  have k := f3 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, uv h o, f2 h o] at k; exact k
theorem vw : R.op (R.op (R.op a b) b) (R.op b a) = R.op a (R.op a b) := by
  have k := f4 h (ouz o)
  rw [f2 h o, uv h o, f1 h o] at k; exact k
theorem wv : R.op (R.op b a) (R.op (R.op a b) b) = R.op (R.op (R.op a b) b) (R.op a b) := by
  have k := f2 h (ouz o)
  rw [f2 h o, uv h o] at k; exact k
/-- [a, [a, b]] = [[b, a], a] -/
theorem neg : R.op a (R.op a b) = R.op (R.op b a) a := by
  have o' := flip o
  have t : R.op (R.op (R.op b a) a) a = R.op a b := by
    have k := f2 h (oR o'); rw [f1 h o', uv h o'] at k; exact k.symm
  have va : R.ot (R.op (R.op b a) a) a = true := oR (oR o')
  have vz : R.ot (R.op (R.op b a) a) (R.op a b) = true := by rw [ot_op (oR o'), ot_op o', ot_op' o, ot_op' o, ot_self, ot_self, o, o']; rfl
  rw [← h.first a (R.op a b) (R.op (R.op b a) a) (flip (oL o)) (flip va) (flip vz), t, vw h o', wu h o']
/-- [[b, a], b] = [b, [a, b]] -/
theorem slides : R.op (R.op b a) b = R.op b (R.op a b) := by
  have o' := flip o
  rw [← f3 h o', ← neg h o, ← f4 h o]
  have k := wv h o'; rw [← neg h o] at k; exact k.symm
/-- [[a, b], [[a, b], a]] = [[a, b], b] -/
theorem wP : R.op (R.op a b) (R.op (R.op a b) a) = R.op (R.op a b) b := by
  have o2 : R.ot (R.op (R.op a b) b) (R.op a (R.op a b)) = true := by rw [ot_op (oR o), ot_op o, ot_op' (flip (oL o)), ot_op' (flip (oL o)), ot_self, oL o, oR o, o]; rfl
  have k := f4 h o2
  rw [vu h o, f3 h o, f2 h o] at k; exact k
/-- [b, [a, b]] fired with b is [a, b] -/
theorem Pb : R.op (R.op b (R.op a b)) b = R.op a b := by
  have o' := flip o
  have k := f2 h (oL o')
  rw [wP h o', ← neg h o, slides h o] at k
  rw [← k]; exact h.second a b (R.op a b) o (flip (oL o)) (flip (oR o))
/-- [b, [a, b]] fires like a -/
theorem like (r : R.S) (n : R.ot r a = true) : R.op r (R.op b (R.op a b)) = R.op r a ∧ R.op (R.op b (R.op a b)) r = R.op a r := by
  have o' := flip o
  have oP : ∀ c, R.ot (R.op b (R.op a b)) c = R.ot a c := ot_round o
  have near : ∀ r, R.ot r a = true → R.ot r b = true → R.op r (R.op b (R.op a b)) = R.op r a ∧ R.op (R.op b (R.op a b)) r = R.op a r := fun r n e => by
    have Pr : R.ot (R.op b (R.op a b)) r = true := by rw [oP]; exact flip n
    have PB : R.ot (R.op b (R.op a b)) b = true := by rw [oP]; exact o
    constructor
    · rw [← h.second r (R.op b (R.op a b)) b (flip Pr) e PB, Pb h o, h.second r a b n e o]
    · rw [← h.second (R.op b (R.op a b)) r b Pr PB e, Pb h o, h.second a r b (flip n) o e]
  cases e : R.ot r b with
  | true => exact near r n e
  | false =>
    have rz : R.ot r (R.op a b) = true := by rw [ot_op' o, ot_symm a r, ot_symm b r, n, e]; rfl
    have az := flip (oL o)
    have Pr : R.ot (R.op b (R.op a b)) r = true := by rw [oP]; exact flip n
    have PZ : R.ot (R.op b (R.op a b)) (R.op a b) = true := by rw [oP]; exact az
    have k := (near (R.op a b) (oL o) (oR o)).2
    constructor
    · rw [← h.second r (R.op b (R.op a b)) (R.op a b) (flip Pr) rz PZ, k, h.second r a (R.op a b) n rz az]
    · rw [← h.second (R.op b (R.op a b)) r (R.op a b) Pr PZ rz, k, h.second a r (R.op a b) (flip n) az rz]
end DropsOut
/-- the case "c silent to the first maker", from the one line -/
theorem DropsOut.sil1 (h : R.DropsOut) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op s (R.op t c) = R.op (R.op s t) c := by
  have b' := flip b
  have k := h.second s (R.op t c) t (by rw [ot_op' b, flip o, ot_symm c s, a]; rfl) o (oL b)
  rw [← k, DropsOut.slides h b']
  exact (DropsOut.like h b' (R.op s t) (by rw [ot_op o, a, b]; rfl)).1
/-- two makers of one side, silent to each other: [[t, s], c] = [s, [c, t]] -/
theorem DropsOut.over (h : R.DropsOut) {s t c : R.S} (o : R.ot t s = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op (R.op t s) c = R.op s (R.op c t) := by
  have b' := flip b
  rw [← (DropsOut.like h b' (R.op t s) (by rw [ot_op o, a, b]; rfl)).1]
  exact h.first s (R.op c t) t (by rw [ot_op' b', ot_symm c s, a, o]; rfl) (flip o) (oR b')
/-- the case "c silent to the second maker" -/
theorem DropsOut.sil2 (h : R.DropsOut) {t s c : R.S} (o : R.ot t s = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op (R.op t s) c = R.op (R.op t c) s := by
  have o' := flip o
  have b' := flip b
  have a' : R.ot c s = false := by rw [ot_symm]; exact a
  have ts : R.ot (R.op s t) s = true := oL o'
  have cst : R.ot c (R.op s t) = true := by rw [ot_op' o', a, b]; rfl
  have m1 : R.ot (R.op c (R.op s t)) s = true := by rw [ot_op cst, a', ts]; rfl
  have w : R.ot (R.op t c) s = true := by rw [ot_op b, o, a']; rfl
  have sw : R.ot s (R.op t c) = true := flip w
  rw [DropsOut.over h o a b]
  -- [c, t] = [c, [s, [t, s]]] = [c, [[s, t], s]] = [[c, [s, t]], s]
  rw [← (DropsOut.like h o c b').1, ← DropsOut.slides h o, DropsOut.sil1 h cst a' ts, DropsOut.sil1 h (flip m1) (ot_self s) m1]
  -- [c, [s, t]] = [[t, c], [t, [s, t]]] = [[t, c], s]
  have e : R.op c (R.op s t) = R.op (R.op t c) s := by
    rw [← h.first c (R.op s t) t cst b' (oR o')]; exact (DropsOut.like h o' (R.op t c) w).1
  rw [e]; exact (DropsOut.like h w s sw).2
/-- **8. The one line is the whole demand,** in every frame. -/
theorem drops_out_is_enough (h : R.DropsOut) : R.Carries := by
  constructor
  · intro c s t o
    unfold turn; rw [ot_op o]
    cases a : R.ot s c <;> cases b : R.ot t c
    · rfl
    · exact (DropsOut.sil1 h o a b).symm
    · exact DropsOut.sil2 h o b a
    · exact (h.second s t c o a b).symm
  · intro c s t o
    unfold turnFirst; rw [ot_op o]
    cases a : R.ot s c <;> cases b : R.ot t c
    · rfl
    · show R.op c (R.op s t) = R.op s (R.op c t)
      have o' := flip o
      have a' : R.ot c s = false := by rw [ot_symm]; exact a
      rw [← DropsOut.over h (s := s) (t := t) (c := c) o' a b, DropsOut.sil2 h o' a b, DropsOut.over h (s := c) (t := t) (c := s) b a' o']
    · exact DropsOut.sil1 h (flip a) (by rw [ot_symm]; exact b) o
    · exact (h.first s t c o a b).symm
/-- and the other way round -/
theorem carries_drops_out (h : R.Carries) : R.DropsOut := ⟨fun _ _ _ o a b => both h o a b, fun _ _ _ o a b => both' h o a b⟩
'''
s=s.replace(a,new+a)
b="#print axioms OneOpposite.Reading.four_times\n"; assert s.count(b)==1; s=s.replace(b,b+"#print axioms OneOpposite.Reading.drops_out_is_enough\n#print axioms OneOpposite.Reading.carries_drops_out\n")
open(T+'One5.lean','w',encoding='utf8').write(s)
