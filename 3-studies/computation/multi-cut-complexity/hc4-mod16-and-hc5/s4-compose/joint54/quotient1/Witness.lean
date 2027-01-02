import Obelisk
namespace Witness
set_option maxHeartbeats 5000000
def odd (x : Nat) : Bool :=
  let x := x ^^^ (x >>> 32)
  let x := x ^^^ (x >>> 16)
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  (x ^^^ (x >>> 1)) % 2 == 1
theorem mass : (0xffff000f0000ffe : Nat) = 1 ^^^ 0xffffffffffffffff ^^^ (0xf0f0f0f0f0f0f0f0 &&& 0xff00ff00ff00ff00) ^^^ 0xffff0000ffff0000 ^^^ 0xffffffff00000000 := by decide +kernel
#print axioms mass
theorem odd0 : odd (0xa0a000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd0
theorem odd1 : odd (0xa0aaa0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd1
theorem odd2 : odd (0xc0c000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd2
theorem odd3 : odd (0xc0ccc0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd3
theorem odd4 : odd (0xa00a000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd4
theorem odd5 : odd (0xa00aaa0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd5
theorem odd6 : odd (0xc00c000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd6
theorem odd7 : odd (0xc00ccc0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd7
theorem odd8 : odd (0x60000060 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd8
theorem odd9 : odd (0x60000600 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd9
theorem odd10 : odd (0x60606060 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd10
theorem odd11 : odd (0x60606600 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd11
theorem odd12 : odd (0x66006600 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd12
theorem odd13 : odd (0xa06060a0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd13
theorem odd14 : odd (0xa6006a00 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd14
theorem odd15 : odd (0xc0c0c0c0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd15
theorem odd16 : odd (0xc0c0cc00 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd16
theorem odd17 : odd (0xa000a0000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd17
theorem odd18 : odd (0xa00a00000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd18
theorem odd19 : odd (0xc000c0000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd19
theorem odd20 : odd (0x2400240000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd20
theorem odd21 : odd (0x2400420000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd21
theorem odd22 : odd (0x4800480000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd22
theorem odd23 : odd (0x4800840000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd23
theorem odd24 : odd (0x6000006000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd24
theorem odd25 : odd (0x6000006660 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd25
theorem odd26 : odd (0x6000600000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd26
theorem odd27 : odd (0x6600660000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd27
theorem odd28 : odd (0xa0a0a000a0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd28
theorem odd29 : odd (0xa0a0a00a00 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd29
theorem odd30 : odd (0xaa00aa0000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd30
theorem odd31 : odd (0x11002200000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd31
theorem odd32 : odd (0x11004400000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd32
theorem odd33 : odd (0x20e020e0000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd33
theorem odd34 : odd (0x20e04a20aa0 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd34
theorem odd35 : odd (0x24c024c0000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd35
theorem odd36 : odd (0x33003300000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd36
theorem odd37 : odd (0x40204020000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd37
theorem odd38 : odd (0x55005500000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd38
theorem odd39 : odd (0xaa000000000 &&& 0xeab961d145ac2d3) = true := by decide +kernel
#print axioms odd39
end Witness
