structure Sector where
  ePos : Bool
  mPos : Bool
  eNeg : Bool
  mNeg : Bool
  deriving DecidableEq, Repr

namespace SymTFT

def Sector.vacuum : Sector := ⟨false, false, false, false⟩

def Sector.fuse (a b : Sector) : Sector :=
  ⟨a.ePos != b.ePos, a.mPos != b.mPos, a.eNeg != b.eNeg, a.mNeg != b.mNeg⟩

theorem bne_assoc (a b c : Bool) : ((a != b) != c) = (a != (b != c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bne_self (a : Bool) : (a != a) = false := by cases a <;> rfl
theorem bne_false (a : Bool) : (a != false) = a := by cases a <;> rfl
theorem false_bne (a : Bool) : (false != a) = a := by cases a <;> rfl

theorem Sector.fuse_assoc (a b c : Sector) :
    fuse (fuse a b) c = fuse a (fuse b c) := by
  cases a; cases b; cases c; simp [fuse]

theorem Sector.fuse_self (a : Sector) : fuse a a = vacuum := by
  cases a; simp [fuse, vacuum]

theorem Sector.fuse_vacuum (a : Sector) : fuse a vacuum = a := by
  cases a; simp [fuse, vacuum]

theorem Sector.vacuum_fuse (a : Sector) : fuse vacuum a = a := by
  cases a; simp [fuse, vacuum]

theorem Sector.eq_of_fuse_eq_vacuum (x y : Sector)
    (h : fuse x y = vacuum) : x = y := by
  have h2 := congrArg (fuse x) h
  rw [← fuse_assoc, fuse_self, vacuum_fuse, fuse_vacuum] at h2
  exact h2.symm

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

theorem CapsuleSeal.proj_vacuum (S : CapsuleSeal) :
    S.proj Sector.vacuum = Sector.vacuum := by
  have h := S.linear Sector.vacuum Sector.vacuum
  rw [Sector.fuse_self Sector.vacuum, Sector.fuse_self (S.proj Sector.vacuum)] at h
  exact h

theorem scale_coarsening_iff (S_in S_out : CapsuleSeal) :
    (∀ k, S_in.proj k = Sector.vacuum → S_out.proj k = Sector.vacuum) ↔
    (∀ s, S_out.proj (S_in.proj s) = S_out.proj s) := by
  constructor
  · intro h_ker s
    have h_res : S_in.proj (Sector.fuse s (S_in.proj s)) = Sector.vacuum := by
      rw [S_in.linear, S_in.idem, Sector.fuse_self]
    have h_out := h_ker _ h_res
    rw [S_out.linear] at h_out
    exact (Sector.eq_of_fuse_eq_vacuum _ _ h_out).symm
  · intro h_comp k hk
    rw [← h_comp k, hk, S_out.proj_vacuum]

def netScreenedFlux (S : CapsuleSeal) (ports : List Sector) : Sector :=
  ports.foldr (fun c acc => Sector.fuse (S.proj c) acc) Sector.vacuum

def netRawCharge (ports : List Sector) : Sector :=
  ports.foldr Sector.fuse Sector.vacuum

theorem netScreenedFlux_eq_proj_raw (S : CapsuleSeal) (ports : List Sector) :
    netScreenedFlux S ports = S.proj (netRawCharge ports) := by
  induction ports with
  | nil => simp [netScreenedFlux, netRawCharge, S.proj_vacuum]
  | cons c rest ih =>
    simp only [netScreenedFlux, netRawCharge, List.foldr]
    change Sector.fuse (S.proj c) (netScreenedFlux S rest) = S.proj (Sector.fuse c (netRawCharge rest))
    rw [S.linear, ih]

theorem punctured_gauss_law
    (S_in S_out : CapsuleSeal)
    (h_scale : ∀ k, S_in.proj k = Sector.vacuum → S_out.proj k = Sector.vacuum)
    (ports ports' : List Sector)
    (c_in c_out : Sector)
    (h_in : S_in.proj c_in = Sector.vacuum)
    (h_out : S_out.proj c_out = Sector.vacuum)
    (h_cobord : netRawCharge ports' =
      Sector.fuse (netRawCharge ports) (Sector.fuse c_in c_out)) :
    netScreenedFlux S_out ports' = netScreenedFlux S_out ports := by
  rw [netScreenedFlux_eq_proj_raw, netScreenedFlux_eq_proj_raw, h_cobord]
  rw [S_out.linear, S_out.linear, h_scale c_in h_in, h_out]
  rw [Sector.fuse_vacuum, Sector.fuse_vacuum]

theorem top_down_stokes_jump (S : CapsuleSeal) (p delta : Sector) (rest : List Sector) :
    netScreenedFlux S (Sector.fuse p delta :: rest) =
    Sector.fuse (S.proj delta) (netScreenedFlux S (p :: rest)) := by
  simp only [netScreenedFlux, List.foldr]
  rw [S.linear, Sector.fuse_assoc]
  have h_comm : ∀ x y : Sector, Sector.fuse x y = Sector.fuse y x := by
    intro ⟨a1,b1,c1,d1⟩ ⟨a2,b2,c2,d2⟩
    cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    cases c1 <;> cases c2 <;> cases d1 <;> cases d2 <;> rfl
  rw [← Sector.fuse_assoc, h_comm (S.proj p) (S.proj delta), Sector.fuse_assoc]

def ep : Sector := ⟨true,  false, false, false⟩
def mp : Sector := ⟨false, true,  false, false⟩
def en : Sector := ⟨false, false, true,  false⟩
def mn : Sector := ⟨false, false, false, true⟩

def evalFunctional (b1 b2 b3 b4 : Bool) (s : Sector) : Bool :=
  (s.ePos && b1) != ((s.mPos && b2) != ((s.eNeg && b3) != (s.mNeg && b4)))

def nonCommutingKerPair (b1 b2 b3 b4 : Bool) : Sector × Sector :=
  if !b1 && !b2 then (ep, mp)
  else if !b3 && !b4 then (en, mn)
  else
    let (uPos, wPos) :=
      if !b2 then (ep, mp)
      else if !b1 then (mp, ep)
      else (ep, Sector.fuse ep mp)
    let uNeg := if b3 then en else mn
    (wPos, Sector.fuse uPos uNeg)

theorem nonCommutingKerPair_spec (b1 b2 b3 b4 : Bool) :
    let p := nonCommutingKerPair b1 b2 b3 b4
    evalFunctional b1 b2 b3 b4 p.1 = false ∧
    evalFunctional b1 b2 b3 b4 p.2 = false ∧
    braidsTrivially p.1 p.2 = false := by
  cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> decide

theorem linear_bool_characterization (f : Sector → Bool)
    (h_lin : ∀ a b, f (Sector.fuse a b) = (f a != f b)) (s : Sector) :
    f s = evalFunctional (f ep) (f mp) (f en) (f mn) s := by
  have h_vac : f Sector.vacuum = false := by
    have h0 := h_lin Sector.vacuum Sector.vacuum
    rw [Sector.fuse_self] at h0
    rw [bne_self] at h0; exact h0
  have h_decomp : s = Sector.fuse (if s.ePos then ep else Sector.vacuum)
    (Sector.fuse (if s.mPos then mp else Sector.vacuum)
      (Sector.fuse (if s.eNeg then en else Sector.vacuum)
                   (if s.mNeg then mn else Sector.vacuum))) := by
    cases s with | mk a b c d =>
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
  conv => lhs; rw [h_decomp]
  rw [h_lin, h_lin, h_lin]
  cases s with | mk a b c d =>
  cases a <;> cases b <;> cases c <;> cases d <;>
  simp [evalFunctional, h_vac]

theorem no_sub_lagrangian_seal (S : CapsuleSeal) (f : Sector → Bool)
    (h_lin : ∀ a b, f (Sector.fuse a b) = (f a != f b))
    (h_ker : ∀ s, f s = false → S.proj s = Sector.vacuum) : False := by
  have ⟨ha, hb, hbr⟩ := nonCommutingKerPair_spec (f ep) (f mp) (f en) (f mn)
  let p := nonCommutingKerPair (f ep) (f mp) (f en) (f mn)
  have hfa : f p.1 = false := by rw [linear_bool_characterization f h_lin]; exact ha
  have hfb : f p.2 = false := by rw [linear_bool_characterization f h_lin]; exact hb
  have hbos := S.bosonic p.1 p.2 (h_ker p.1 hfa) (h_ker p.2 hfb)
  rw [hbr] at hbos
  contradiction

end SymTFT
