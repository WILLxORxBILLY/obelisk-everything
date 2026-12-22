structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

def Sector.vacuum : Sector := ⟨false, false, false, false⟩

def Sector.fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

theorem bne_assoc (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bne_four (a b c d : Bool) : ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem Sector.fuse_assoc (a b c : Sector) :
    fuse (fuse a b) c = fuse a (fuse b c) := by
  cases a; cases b; cases c; simp [fuse, bne_assoc]

def braidsTrivially (a b : Sector) : Bool :=
  let pPos := (a.ePos && b.mPos) != (a.mPos && b.ePos)
  let pNeg := (a.eNeg && b.mNeg) != (a.mNeg && b.eNeg)
  !(pPos != pNeg)

structure CapsuleSeal where
  proj    : Sector → Sector
  linear  : ∀ a b, proj (Sector.fuse a b) = Sector.fuse (proj a) (proj b)
  idem    : ∀ a, proj (proj a) = proj a
  bosonic : ∀ a b, proj a = Sector.vacuum → proj b = Sector.vacuum →
              braidsTrivially a b = true

def diagonalMarkovSeal : CapsuleSeal where
  proj s  := ⟨s.ePos != s.eNeg, s.mPos, false, s.mNeg⟩
  linear  := by
    intro ⟨e1, m1, n1, k1⟩ ⟨e2, m2, n2, k2⟩
    simp [Sector.fuse, bne_four]
  idem    := by
    intro ⟨e, m, n, k⟩; cases e <;> cases n <;> rfl
  bosonic := by
    intro ⟨e1, m1, n1, k1⟩ ⟨e2, m2, n2, k2⟩ ha hb
    injection ha with _ hm1 _ hk1
    injection hb with _ hm2 _ hk2
    subst hm1 hk1 hm2 hk2
    simp [braidsTrivially]

theorem seal_gauss_law (S : CapsuleSeal) (c1 c2 rest : Sector) :
    S.proj (Sector.fuse (S.proj (Sector.fuse c1 c2)) rest) =
    S.proj (Sector.fuse c1 (Sector.fuse c2 rest)) := by
  rw [S.linear, S.idem, ← S.linear, Sector.fuse_assoc]
