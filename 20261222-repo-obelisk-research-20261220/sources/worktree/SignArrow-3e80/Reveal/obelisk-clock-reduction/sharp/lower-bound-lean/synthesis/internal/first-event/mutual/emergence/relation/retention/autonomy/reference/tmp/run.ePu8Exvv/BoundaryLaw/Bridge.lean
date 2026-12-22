namespace FrameTest
open Native Obelisk.One Domino Incidence Interleave
noncomputable section

-- Simultaneous disjoint and exhaustive WHOLE cells for the marked two-generator sector.
def partitions (P Q : Domain) := ∀ z i : ℤ, P i ↔ ¬Q (-1-2*z-i)
theorem unique (P Q : Domain) (l : P 0) (r : Q 0) :
    partitions P Q ↔ P = evenCells ∧ Q = evenCells := by
  constructor
  · intro p
    have m (i : ℤ) (e : i%2 ≠ 0) : ¬Q i := by
      have k := (p ((-1-i)/2) 0).mp l
      rwa [show -1-2*((-1-i)/2)-0=i by omega] at k
    have E : P = evenCells := by
      funext i;apply propext
      constructor
      · intro g;unfold evenCells;by_contra j
        have k := (p ((-1-i)/2) i).mp g
        rw [show -1-2*((-1-i)/2)-i=0 by omega] at k
        exact k r
      · intro g;unfold evenCells at g
        exact (p 0 i).mpr (m _ (by omega))
    refine ⟨E,?_⟩
    funext i;apply propext
    constructor
    · intro g;unfold evenCells;by_contra j;exact m i j g
    · intro j;unfold evenCells at j
      have k := p 0 (-1-i)
      rw [E,show -1-2*0-(-1-i)=i by omega] at k
      by_contra u
      have t := k.mpr u;unfold evenCells at t;omega
  · rintro ⟨rfl,rfl⟩;exact Interleave.rival.2.2.1

-- No shared origins or labels are needed for this interleave when A and B are supplied.
def parity (x y : Site) := x.1%2=y.1%2
theorem switch (b : Bool) (x y : Site) : parity (pair b x) y ↔
    if b then parity x y else ¬parity x y := by
  rcases x with ⟨i,c⟩
  cases b <;> cases c <;> simp [parity,pair] <;> omega
theorem reach (x : Site) (D : Site → Prop) (h : D x)
    (k : ∀ b y, D y → D (pair b y)) : ∀ y, D y := by
  have j := (Defect.closed (P:=fun i => D (i+x.1,false))
    (by simpa using (show D (x.1,false) from by
      rcases x with ⟨i,c⟩;cases c;exact h;exact k true _ h))).mp
  have t : ∀ i : ℤ, D (i+x.1,false) := by
    apply j
    rintro ⟨i,c⟩ e b
    change D (i+x.1,false) at e
    cases b
    · cases c
      · have s := k true _ (k false _ e)
        simpa [pair,sub_add_eq_add_sub] using s
      · have s := k false _ (k true _ e)
        simpa [pair,add_right_comm i 1 x.1] using s
    · exact e
  rintro ⟨i,c⟩
  have g := t (i-x.1);rw [sub_add_cancel] at g
  cases c;exact g;exact k true _ g
theorem intrinsic (f : Site → Site) (h : ∀ b x, f (pair b x) = pair b (f x)) (x y : Site) :
    parity (f x) (f y) ↔ parity x y := by
  refine reach y (fun z => parity (f z) (f y) ↔ parity z y) (by simp [parity]) ?_ x
  intro b z p;rw [h,switch,switch,p]

theorem actualExclusion (x : Site) (D : Site → Site → Prop)
    {H : Op Site} (h : Axiom H) (m : Room Site) (d : support H D) (a : distinct D) :
    Gate.internal (D leftRoot) ∧ exclusive D ∧
    (∀ x y, D x y ↔ x=y) ∧ D x ≠ parity x := by
  have t := atom h m d a
  refine ⟨⟨d.1 _,fun y e => ?_⟩,separate h m d a,t,?_⟩
  · rw [← (t _ _).mp e];exact Gate.Walk.start (d.1 _)
  · intro g
    have u : D x (pair true x) := by rw [g];exact (switch true x x).mpr (by simp [parity])
    exact perfect _ _ ((t _ _).mp u).symm
end
end FrameTest
