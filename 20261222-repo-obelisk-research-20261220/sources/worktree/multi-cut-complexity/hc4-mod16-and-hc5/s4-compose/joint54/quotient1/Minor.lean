import Obelisk
namespace Minor
set_option maxHeartbeats 4000000
def M : List Nat := [0x99000000,0x99000000,0x0,0x0,0x0,0x0,0x99000000,0x99000000,0x6000000,0x6000000,0x1b000000,0x1b000000,0x60000000,0x60000000,0xb1000000,0xb1000000,0x8b000000,0x8b000000,0x6000000,0x6000000,0xb8000000,0xb8000000,0x60000000,0x60000000,0x3ccc3,0xf0f00,0xc0300,0x330cc3,0x30ccc3,0xf0f000,0xc03000,0x33c0c3]
theorem pivot0 : ((M[25]! ^^^ M[26]! ^^^ M[27]!) &&& 0x3f015501) = 0x1 := by decide +kernel
#print axioms pivot0
theorem pivot8 : ((M[26]!) &&& 0x3f015501) = 0x100 := by decide +kernel
#print axioms pivot8
theorem pivot10 : ((M[24]! ^^^ M[25]! ^^^ M[26]! ^^^ M[28]!) &&& 0x3f015501) = 0x400 := by decide +kernel
#print axioms pivot10
theorem pivot12 : ((M[24]! ^^^ M[27]! ^^^ M[29]!) &&& 0x3f015501) = 0x1000 := by decide +kernel
#print axioms pivot12
theorem pivot14 : ((M[24]! ^^^ M[27]!) &&& 0x3f015501) = 0x4000 := by decide +kernel
#print axioms pivot14
theorem pivot16 : ((M[24]! ^^^ M[28]!) &&& 0x3f015501) = 0x10000 := by decide +kernel
#print axioms pivot16
theorem pivot24 : ((M[10]! ^^^ M[12]! ^^^ M[14]! ^^^ M[16]!) &&& 0x3f015501) = 0x1000000 := by decide +kernel
#print axioms pivot24
theorem pivot25 : ((M[0]! ^^^ M[10]!) &&& 0x3f015501) = 0x2000000 := by decide +kernel
#print axioms pivot25
theorem pivot26 : ((M[0]! ^^^ M[8]! ^^^ M[10]!) &&& 0x3f015501) = 0x4000000 := by decide +kernel
#print axioms pivot26
theorem pivot27 : ((M[0]! ^^^ M[12]! ^^^ M[14]!) &&& 0x3f015501) = 0x8000000 := by decide +kernel
#print axioms pivot27
theorem pivot28 : ((M[10]! ^^^ M[16]!) &&& 0x3f015501) = 0x10000000 := by decide +kernel
#print axioms pivot28
theorem pivot29 : ((M[12]!) &&& 0x3f015501) = 0x20000000 := by decide +kernel
#print axioms pivot29
def L : List Nat := [0x81,0x1020000,0x4080000,0x0,0xdbdb17ff,0xa55a2966,0xffffb2ff,0xbdbd8eff,0x7e0000,0x40bd1802,0x20db8100,0xff0020,0xff000002,0xbd401800,0xdb208120,0xe7000000]
theorem dead196 : (L.map (fun x => ((x >>> 3) ^^^ (x >>> 9)) % 2)) = List.replicate 16 0 ∧ (((0xffff2918 : Nat) >>> 3) ^^^ (0xffff2918 >>> 9)) % 2 = 1 := by decide +kernel
#print axioms dead196
end Minor
