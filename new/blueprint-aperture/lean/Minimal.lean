import Service
namespace Aperture
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 8192

def firstSite (f : Sites) (m : Mask) :=
  if on m 0 then f.a else if on m 1 then f.b else if on m 2 then f.c else f.d

def early (f : Sites) (m : Mask) := read f m 240 48
def again (r : Bool) : V := if r then 48 else 80
def short (f : Sites) (m : Mask) :=
  let r := early f m
  if size m = 2 then B (delta (firstSite f m) (again r)) (if r then 64 else 32)
  else read f m 240 (if r then 64 else 16) ^^ decide (size m = 3)
theorem short_exact : ∀ m : Mask, proper m →
    short E m = false ∧ short U m = true := by decide +kernel

def single (f : Sites) (m : Mask) : Bool :=
  let x := again (early f m)
  touches (firstSite f m) x && decide (window f m x = firstSite f m)
theorem one_retry : ∀ m : Mask, size m = 2 →
    single E m = true ∧ single U m = true := by decide +kernel

def channel (bit enabled : Bool) : V := if enabled then (if bit then 3 else 12) else 0
theorem transmit : ∀ bit enabled : Bool, ∀ i : Fin 4,
    let x : V := if i.val = 0 then 1 else if i.val = 1 then 2 else if i.val = 2 then 4 else 8
    let a := channel bit enabled
    let z := turn a x
    (enabled → q a = true) ∧ B x z = enabled ∧ B 16 (add z x) = (enabled && bit)
      ∧ turn a z = x := by decide +kernel

theorem returned : ∀ bit : Bool, B 32 (if bit then 2 else 8) = bit := by decide

theorem carry : ∀ a b c : Bool,
    let u := a ^^ b
    (u ^^ c).toNat + 2 * (if u then c else a).toNat = a.toNat + b.toNat + c.toNat := by decide

#print axioms short_exact
#print axioms one_retry
#print axioms transmit
#print axioms returned
#print axioms carry

theorem ordered_lead : ∀ m : Mask, 2 ≤ size m →
    B 128 (delta (firstSite E m) 240) = false ∧
    B 128 (delta (firstSite U m) 240) = true := by decide +kernel
#print axioms ordered_lead
end Aperture
