import JunctionLoop

/-! Simultaneous change of bulk representative, boundary trivializations,
line comparisons and pentagonator. Homogeneous cochains are evaluated on
the same row space throughout. For descent take translation-invariant u. -/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 5000000
variable {X : Type} {w : Co4} {A B C D E : Col X} {l r : Co3} {F : Face X}

def shift (w : Co4) (u : Co3) : Co4 := fun a b c d e => w a b c d e + d3 u a b c d e
def relabel (l u : Co3) : Co3 := fun a b c d => l a b c d + u a b c d
def change (u : Co3) (A B : Col X) (F : Face X) : Face X := fun a b c =>
  F a b c + S12 u (A a) (B a) (A b) (B b) (A c) (B c)
def compare (u : Co3) (A B C : Col X) : Line X := fun a b =>
  -S21 u (A a) (B a) (C a) (A b) (B b) (C b)
def phase (u : Co3) (A B C D : Col X) : Cell X := fun a =>
  S30 u (A a) (B a) (C a) (D a)

theorem gaugeBoundary (u : Co3) (h : boundary A l w) :
    boundary A (relabel l u) (shift w u) := by
  intro a b c d e
  have e₁ := h a b c d e
  simp only [shift,relabel,d3] at *
  omega

theorem gaugeLeaf (u : Co3) (h : ModuleLaw w A B l r F) :
    ModuleLaw (shift w u) A B (relabel l u) (relabel r u) (change u A B F) := by
  intro a b c d
  have e := h a b c d
  have q := gauge1 u (A a) (B a) (A b) (B b) (A c) (B c) (A d) (B d)
  simp only [change,shift,relabel,S13,S03] at *
  omega

theorem gaugeProduct (u : Co3) (w : Co4) (A B C : Col X) (F H : Face X) :
    MapLaw (change u A C (fuse w A B C F H))
      (fuse (shift w u) A B C (change u A B F) (change u B C H)) (compare u A B C) := by
  intro a b c
  have q := gauge2 u (A a) (B a) (C a) (A b) (B b) (C b) (A c) (B c) (C c)
  simp only [change,fuse,compare,shift,S22] at *
  omega

theorem gaugeAssociator (u : Co3) (w : Co4) (A B C D : Col X) :
    CellLaw (plus (alpha w A B C D) (plus (compare u B C D) (compare u A B D)))
      (plus (plus (compare u A B C) (compare u A C D)) (alpha (shift w u) A B C D))
      (phase u A B C D) := by
  intro a b
  have q := gauge3 u (A a) (B a) (C a) (D a) (A b) (B b) (C b) (D b)
  simp only [plus,alpha,phase,compare,shift,S31] at *
  omega

theorem gaugePentagon (u : Co3) (w : Co4) (A B C D E : Col X) (a : X) :
    piCell (shift w u) A B C D E a - piCell w A B C D E a =
    phase u A B C D a + phase u A B D E a + phase u B C D E a -
    phase u A C D E a - phase u A B C E a := by
  have h := gauge4 u (A a) (B a) (C a) (D a) (E a)
  simp only [piCell,phase,shift,S40] at *
  omega

def raw (b : Bool) := piCell C76 (col 3) (col (if b then 2 else 11))
  (col (if b then 5 else 11)) (col 3) lastCol true % 8
def observed (b : Bool) := (MixedSites.site 1 (if b then 2 else 11),
  MixedSites.site 2 (if b then 5 else 11))

theorem noRawDecoder :
    ¬ ∃ decode : {y // ∃ x, observed x = y} → Int,
       ∀ x, decode ⟨observed x,x,rfl⟩ = raw x := by
  intro h
  have q := (Obelisk.recovery_iff_constant_on_fibres observed raw).mp h
  exact (by decide +kernel : raw true ≠ raw false) (q true false (by decide +kernel))

end Junction
#print axioms Junction.gaugeBoundary
#print axioms Junction.gaugeLeaf
#print axioms Junction.gaugeProduct
#print axioms Junction.gaugeAssociator
#print axioms Junction.gaugePentagon
#print axioms Junction.noRawDecoder
