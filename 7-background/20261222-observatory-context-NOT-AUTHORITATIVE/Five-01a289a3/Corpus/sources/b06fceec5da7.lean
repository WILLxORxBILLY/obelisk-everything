import Third
namespace Directions
namespace Positive
set_option maxHeartbeats 3000000
abbrev Bits := Bool × Bool × Bool × Bool × Bool × Bool
def polar (x y : Bits) : Bool :=
  let (a,b,c,d,e,f) := x
  let (g,h,i,j,k,l) := y
  (a && h) ^^ (b && g) ^^ (c && j) ^^ (d && i) ^^ (e && l) ^^ (f && k)
def normBit (x : Bits) : Bool :=
  let (a,b,c,d,e,f) := x
  (a && b) ^^ (c && d) ^^ (e && f)
def old (x y : Bits) : Bool := normBit y ^^ polar x y
def sixReads (x : Bits) : Bits :=
  (old x (true,false,false,false,false,false),
   old x (false,true,false,false,false,false),
   old x (false,false,true,false,false,false),
   old x (false,false,false,true,false,false),
   old x (false,false,false,false,true,false),
   old x (false,false,false,false,false,true))
abbrev Origin := {x : Bits // normBit x = false}

theorem origin_count : Fintype.card Origin = 36 := by decide +kernel
theorem origin_six :
    ∃ d : {y // ∃ i : Origin, sixReads i.val = y} → Origin,
      ∀ i : Origin, d ⟨sixReads i.val,i,rfl⟩ = id i := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun i : Origin => sixReads i.val) id]
  intro i j h
  have inv : ∀ x, sixReads (sixReads x) = x := by decide +kernel
  exact Subtype.ext ((inv i.val).symm.trans ((congrArg sixReads h).trans (inv j.val)))

theorem origin_five (q : Origin → Fin 32) :
    ¬ ∃ d : {y // ∃ i, q i = y} → Origin, ∀ i, d ⟨q i,i,rfl⟩ = id i := by
  rw [Obelisk.recovery_iff_constant_on_fibres q id]
  intro h
  have k := Fintype.card_le_of_injective q (fun _ _ e => h _ _ e)
  rw [origin_count,Fintype.card_fin] at k
  omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms origin_count
#print axioms origin_six
#print axioms origin_five
end Positive
end Directions
