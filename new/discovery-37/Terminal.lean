import Std.Tactic.BVDecide
namespace Obelisk37
-- One selected axis among all the places capable of separating this pair.
def singleton (w : BitVec 64) : Bool := (w != 0) && ((w &&& (w - 1)) == 0)

def survives0 (panel : BitVec 64) : Bool :=
  singleton (panel &&& 0x0804402001084080) &&
  singleton (panel &&& 0x0000088000000240) &&
  singleton (panel &&& 0x0880000001400000) &&
  singleton (panel &&& 0x1001028010020840) &&
  singleton (panel &&& 0x1001400201100840) &&
  singleton (panel &&& 0x0420028002800840) &&
  singleton (panel &&& 0x0210042008400210) &&
  singleton (panel &&& 0x4002200108400210) &&
  singleton (panel &&& 0x0180084004200180) &&
  singleton (panel &&& 0x0180042008400180) &&
  singleton (panel &&& 0x0810022002400410) &&
  singleton (panel &&& 0x8001022010080140) &&
  singleton (panel &&& 0x8001100204100140) &&
  singleton (panel &&& 0x0120022002400140) &&
  singleton (panel &&& 0x2002100202400140) &&
  singleton (panel &&& 0x0140400108104002) &&
  singleton (panel &&& 0x0000024000000810) &&
  singleton (panel &&& 0x0140000008100000) &&
  singleton (panel &&& 0x4001100408100120) &&
  singleton (panel &&& 0x0140024002200120) &&
  singleton (panel &&& 0x2004100402200120)
theorem impossible0 (panel : BitVec 64) : survives0 panel = false := by
  unfold survives0 singleton
  bv_decide
#print axioms impossible0

def survives1 (panel : BitVec 64) : Bool :=
  singleton (panel &&& 0x0081008118001800) &&
  singleton (panel &&& 0x0402108008044080) &&
  singleton (panel &&& 0x0880088004800480) &&
  singleton (panel &&& 0x1001028010020840) &&
  singleton (panel &&& 0x2008000000000840) &&
  singleton (panel &&& 0x1001000000000840) &&
  singleton (panel &&& 0x2008400202800840) &&
  singleton (panel &&& 0x0210100804202004) &&
  singleton (panel &&& 0x0210042008400210) &&
  singleton (panel &&& 0x4002200108400210) &&
  singleton (panel &&& 0x0810100204104004) &&
  singleton (panel &&& 0x0810100202401008) &&
  singleton (panel &&& 0x8001022080040410) &&
  singleton (panel &&& 0x0810081004100410) &&
  singleton (panel &&& 0x0810022002400410) &&
  singleton (panel &&& 0x2002800102400410) &&
  singleton (panel &&& 0x0000100202400000) &&
  singleton (panel &&& 0x0000400102200000) &&
  singleton (panel &&& 0x4001024080020810) &&
  singleton (panel &&& 0x0410041008100810) &&
  singleton (panel &&& 0x4001400108100810) &&
  singleton (panel &&& 0x0410024002200810)
theorem impossible1 (panel : BitVec 64) : survives1 panel = false := by
  unfold survives1 singleton
  bv_decide
#print axioms impossible1

end Obelisk37
