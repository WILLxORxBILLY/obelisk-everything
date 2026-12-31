import Std
set_option maxHeartbeats 0
set_option maxRecDepth 65536
namespace Joint19
def allRows : Nat := (1 <<< 512) - 1
def spin (w k : Nat) := (w >>> k) ||| ((w <<< (512-k)) &&& allRows)
def split (cells : List Nat) (a : Nat) : List Nat :=
  cells.flatMap fun c => [c &&& a, c &&& (allRows ^^^ a)].filter (· != 0)
def covers (p q : List Nat) : Bool :=
  (p.foldl split [allRows]).all fun c => q.all fun a => (c &&& a == 0) || (c &&& a == c)
-- 0,1 forced; 2 free; 3 infeasible.
def force (a b y : Nat) : Nat :=
  let c := if b == 1 then a else allRows ^^^ a
  if c == 0 then 3 else if c &&& y == 0 then 0 else if c &&& y == c then 1 else 2

def tape : Nat := 0xfe54f65cf05af15bf1ab01a37623366309dc899cc9a510450c590fbaefa6f3a40154095c0f5a0e5b0eabfea38923c963f6dc769c36a5ef45f359f0ba10a60ca4
def tap0 : Nat := spin tape 0
def tap1 : Nat := spin tape 4
def tap2 : Nat := spin tape 2
def tap3 : Nat := spin tape 8
def tap4 : Nat := spin tape 6
def tap5 : Nat := spin tape 10
theorem registered : [tap0, tap1, tap2, tap3, tap4, tap5] = [0xfe54f65cf05af15bf1ab01a37623366309dc899cc9a510450c590fbaefa6f3a40154095c0f5a0e5b0eabfea38923c963f6dc769c36a5ef45f359f0ba10a60ca4, 0x4fe54f65cf05af15bf1ab01a37623366309dc899cc9a510450c590fbaefa6f3a40154095c0f5a0e5b0eabfea38923c963f6dc769c36a5ef45f359f0ba10a60ca, 0x3f953d973c16bc56fc6ac068dd88cd98c277226732694411431643eebbe9bce90055025703d68396c3aaffa8e248f258fdb71da70da97bd17cd67c2e84298329, 0xa4fe54f65cf05af15bf1ab01a37623366309dc899cc9a510450c590fbaefa6f3a40154095c0f5a0e5b0eabfea38923c963f6dc769c36a5ef45f359f0ba10a60c, 0x93f953d973c16bc56fc6ac068dd88cd98c277226732694411431643eebbe9bce90055025703d68396c3aaffa8e248f258fdb71da70da97bd17cd67c2e8429832, 0x293f953d973c16bc56fc6ac068dd88cd98c277226732694411431643eebbe9bce90055025703d68396c3aaffa8e248f258fdb71da70da97bd17cd67c2e842983] := by decide +kernel
#print axioms registered
def lifted0h : Nat := (tap0 ^^^ tap1 ^^^ tap2 ^^^ tap3 ^^^ 0)
def lifted0c2 : Nat := (tap2 ^^^ lifted0h)
def lifted0c3 : Nat := (tap3 ^^^ lifted0h)
def lifted0c7 : Nat := (0 ^^^ lifted0h)
def lifted1h : Nat := (tap1 ^^^ tap4 ^^^ 0)
def lifted1c1 : Nat := (tap1 ^^^ lifted1h)
def lifted1c3 : Nat := (lifted0c3 ^^^ lifted1h)
def lifted1c4 : Nat := (tap4 ^^^ lifted1h)
def lifted1c9 : Nat := (0 ^^^ lifted1h)
def lifted2h : Nat := (tap0 ^^^ tap5 ^^^ 0)
def lifted2c0 : Nat := (tap0 ^^^ lifted2h)
def lifted2c3 : Nat := (lifted1c3 ^^^ lifted2h)
def lifted2c5 : Nat := (tap5 ^^^ lifted2h)
def lifted2c9 : Nat := (lifted1c9 ^^^ lifted2h)
def lifted3h : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ 0 ^^^ lifted0c7 ^^^ 0)
def lifted3c2 : Nat := (lifted0c2 ^^^ lifted3h)
def lifted3c6 : Nat := (0 ^^^ lifted3h)
def lifted3c7 : Nat := (lifted0c7 ^^^ lifted3h)
def lifted3c9 : Nat := (lifted2c9 ^^^ lifted3h)
def lifted4h : Nat := (lifted2c3 ^^^ lifted3c7 ^^^ 0 ^^^ lifted3c9)
def lifted4c2 : Nat := (lifted3c2 ^^^ lifted4h)
def lifted4c4 : Nat := (lifted1c4 ^^^ lifted4h)
def lifted4c5 : Nat := (lifted2c5 ^^^ lifted4h)
def lifted4c6 : Nat := (lifted3c6 ^^^ lifted4h)
def lifted4c8 : Nat := (0 ^^^ lifted4h)
def lifted4c9 : Nat := (lifted3c9 ^^^ lifted4h)
theorem graph : [lifted2c0, lifted1c1, lifted4c2, lifted2c3, lifted4c4, lifted4c5, lifted4c6, lifted3c7, lifted4c8, lifted4c9] = [(tap5), (tap4), (tap3), (tap2 ^^^ tap4 ^^^ tap5), (tap1 ^^^ tap3), (tap0 ^^^ tap3), (tap0 ^^^ tap1), (tap2), (tap3), (tap4 ^^^ tap5)] := by decide +kernel
#print axioms graph
def poolsh14 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ lifted4c4)
def poolsh13 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ lifted4c5)
def poolsh11 : Nat := (lifted4c2 ^^^ lifted4c4 ^^^ lifted4c5)
def poolsh7 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ lifted4c4 ^^^ lifted4c5)
def poolsh16 : Nat := (lifted1c1)
def poolsh32 : Nat := (lifted2c0)
def nestedsh13 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ lifted4c5)
def nestedsh11 : Nat := (lifted4c2 ^^^ lifted4c4 ^^^ lifted4c5)
def nestedsh7 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ lifted4c4 ^^^ lifted4c5)
def cl64h : Nat := (lifted3c7)
def cl64c6 : Nat := (lifted4c6 ^^^ cl64h)
def cl128h : Nat := (lifted4c6)
def cl128c7 : Nat := (lifted3c7 ^^^ cl128h)
def cl448h : Nat := (lifted4c6 ^^^ lifted3c7 ^^^ lifted4c9)
def cl448c6 : Nat := (lifted4c6 ^^^ cl448h)
def cl448c7 : Nat := (lifted3c7 ^^^ cl448h)
def cl448c8 : Nat := (lifted4c8 ^^^ cl448h)
def cl704h : Nat := (lifted4c6 ^^^ lifted3c7 ^^^ lifted4c8)
def cl704c6 : Nat := (lifted4c6 ^^^ cl704h)
def cl704c7 : Nat := (lifted3c7 ^^^ cl704h)
def cl704c9 : Nat := (lifted4c9 ^^^ cl704h)
def cl960h : Nat := (lifted4c6 ^^^ lifted3c7 ^^^ lifted4c8 ^^^ lifted4c9)
def cl960c6 : Nat := (lifted4c6 ^^^ cl960h)
def cl960c7 : Nat := (lifted3c7 ^^^ cl960h)
def cl960c8 : Nat := (lifted4c8 ^^^ cl960h)
def cl960c9 : Nat := (lifted4c9 ^^^ cl960h)
def pr0 : Nat := (lifted2c0 ^^^ lifted2c0 ^^^ lifted2c0 ^^^ lifted2c0 ^^^ lifted2c0)
def pr1 : Nat := (lifted1c1 ^^^ lifted1c1 ^^^ lifted1c1 ^^^ lifted1c1 ^^^ lifted1c1)
def pr2 : Nat := (lifted4c2 ^^^ lifted4c2 ^^^ lifted4c2 ^^^ lifted4c2 ^^^ lifted4c2)
def pr3 : Nat := (lifted2c3 ^^^ lifted2c3 ^^^ lifted2c3 ^^^ lifted2c3 ^^^ lifted2c3)
def pr4 : Nat := (lifted4c4 ^^^ lifted4c4 ^^^ lifted4c4 ^^^ lifted4c4 ^^^ lifted4c4)
def pr5 : Nat := (lifted4c5 ^^^ lifted4c5 ^^^ lifted4c5 ^^^ lifted4c5 ^^^ lifted4c5)
def pr6 : Nat := (cl64c6 ^^^ lifted4c6 ^^^ cl448c6 ^^^ cl704c6 ^^^ cl960c6)
def pr7 : Nat := (lifted3c7 ^^^ cl128c7 ^^^ cl448c7 ^^^ cl704c7 ^^^ cl960c7)
def pr8 : Nat := (lifted4c8 ^^^ lifted4c8 ^^^ cl448c8 ^^^ lifted4c8 ^^^ cl960c8)
def pr9 : Nat := (lifted4c9 ^^^ lifted4c9 ^^^ lifted4c9 ^^^ cl704c9 ^^^ cl960c9)
def more0h : Nat := (pr0 ^^^ pr1 ^^^ pr2 ^^^ pr3 ^^^ pr6)
def more0c2 : Nat := (pr2 ^^^ more0h)
def more0c3 : Nat := (pr3 ^^^ more0h)
def more0c7 : Nat := (pr7 ^^^ more0h)
def more1h : Nat := (pr1 ^^^ pr4 ^^^ pr8)
def more1c1 : Nat := (pr1 ^^^ more1h)
def more1c3 : Nat := (more0c3 ^^^ more1h)
def more1c4 : Nat := (pr4 ^^^ more1h)
def more1c9 : Nat := (pr9 ^^^ more1h)
def more2h : Nat := (pr0 ^^^ pr5 ^^^ pr8)
def more2c0 : Nat := (pr0 ^^^ more2h)
def more2c3 : Nat := (more1c3 ^^^ more2h)
def more2c5 : Nat := (pr5 ^^^ more2h)
def more2c9 : Nat := (more1c9 ^^^ more2h)
def more3h : Nat := (more2c0 ^^^ more1c1 ^^^ more2c3 ^^^ pr6 ^^^ more0c7 ^^^ pr8)
def more3c2 : Nat := (more0c2 ^^^ more3h)
def more3c6 : Nat := (pr6 ^^^ more3h)
def more3c7 : Nat := (more0c7 ^^^ more3h)
def more3c9 : Nat := (more2c9 ^^^ more3h)
def more4h : Nat := (more2c3 ^^^ more3c7 ^^^ pr8 ^^^ more3c9)
def more4c2 : Nat := (more3c2 ^^^ more4h)
def more4c4 : Nat := (more1c4 ^^^ more4h)
def more4c5 : Nat := (more2c5 ^^^ more4h)
def more4c6 : Nat := (more3c6 ^^^ more4h)
def more4c8 : Nat := (pr8 ^^^ more4h)
def more4c9 : Nat := (more3c9 ^^^ more4h)
def back0h : Nat := (more2c3 ^^^ more3c7 ^^^ more4c8 ^^^ more4c9)
def back0c2 : Nat := (more4c2 ^^^ back0h)
def back0c4 : Nat := (more4c4 ^^^ back0h)
def back0c5 : Nat := (more4c5 ^^^ back0h)
def back0c6 : Nat := (more4c6 ^^^ back0h)
def back0c8 : Nat := (more4c8 ^^^ back0h)
def back0c9 : Nat := (more4c9 ^^^ back0h)
def back1h : Nat := (more2c0 ^^^ more1c1 ^^^ more2c3 ^^^ back0c6 ^^^ more3c7 ^^^ back0c8)
def back1c2 : Nat := (back0c2 ^^^ back1h)
def back1c6 : Nat := (back0c6 ^^^ back1h)
def back1c7 : Nat := (more3c7 ^^^ back1h)
def back1c9 : Nat := (back0c9 ^^^ back1h)
def back2h : Nat := (more2c0 ^^^ back0c5 ^^^ back0c8)
def back2c0 : Nat := (more2c0 ^^^ back2h)
def back2c3 : Nat := (more2c3 ^^^ back2h)
def back2c5 : Nat := (back0c5 ^^^ back2h)
def back2c9 : Nat := (back1c9 ^^^ back2h)
def back3h : Nat := (more1c1 ^^^ back0c4 ^^^ back0c8)
def back3c1 : Nat := (more1c1 ^^^ back3h)
def back3c3 : Nat := (back2c3 ^^^ back3h)
def back3c4 : Nat := (back0c4 ^^^ back3h)
def back3c9 : Nat := (back2c9 ^^^ back3h)
def back4h : Nat := (back2c0 ^^^ back3c1 ^^^ back1c2 ^^^ back3c3 ^^^ back1c6)
def back4c2 : Nat := (back1c2 ^^^ back4h)
def back4c3 : Nat := (back3c3 ^^^ back4h)
def back4c7 : Nat := (back1c7 ^^^ back4h)
def undo0h : Nat := (lifted2c3 ^^^ lifted3c7 ^^^ lifted4c8 ^^^ lifted4c9)
def undo0c2 : Nat := (lifted4c2 ^^^ undo0h)
def undo0c4 : Nat := (lifted4c4 ^^^ undo0h)
def undo0c5 : Nat := (lifted4c5 ^^^ undo0h)
def undo0c6 : Nat := (lifted4c6 ^^^ undo0h)
def undo0c8 : Nat := (lifted4c8 ^^^ undo0h)
def undo0c9 : Nat := (lifted4c9 ^^^ undo0h)
def undo1h : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ undo0c6 ^^^ lifted3c7 ^^^ undo0c8)
def undo1c2 : Nat := (undo0c2 ^^^ undo1h)
def undo1c6 : Nat := (undo0c6 ^^^ undo1h)
def undo1c7 : Nat := (lifted3c7 ^^^ undo1h)
def undo1c9 : Nat := (undo0c9 ^^^ undo1h)
def undo2h : Nat := (lifted2c0 ^^^ undo0c5 ^^^ undo0c8)
def undo2c0 : Nat := (lifted2c0 ^^^ undo2h)
def undo2c3 : Nat := (lifted2c3 ^^^ undo2h)
def undo2c5 : Nat := (undo0c5 ^^^ undo2h)
def undo2c9 : Nat := (undo1c9 ^^^ undo2h)
def undo3h : Nat := (lifted1c1 ^^^ undo0c4 ^^^ undo0c8)
def undo3c1 : Nat := (lifted1c1 ^^^ undo3h)
def undo3c3 : Nat := (undo2c3 ^^^ undo3h)
def undo3c4 : Nat := (undo0c4 ^^^ undo3h)
def undo3c9 : Nat := (undo2c9 ^^^ undo3h)
def undo4h : Nat := (undo2c0 ^^^ undo3c1 ^^^ undo1c2 ^^^ undo3c3 ^^^ undo1c6)
def undo4c2 : Nat := (undo1c2 ^^^ undo4h)
def undo4c3 : Nat := (undo3c3 ^^^ undo4h)
def undo4c7 : Nat := (undo1c7 ^^^ undo4h)
def miss0h : Nat := (pr3 ^^^ pr7 ^^^ pr8 ^^^ pr9)
def miss0c2 : Nat := (pr2 ^^^ miss0h)
def miss0c4 : Nat := (pr4 ^^^ miss0h)
def miss0c5 : Nat := (pr5 ^^^ miss0h)
def miss0c6 : Nat := (pr6 ^^^ miss0h)
def miss0c8 : Nat := (pr8 ^^^ miss0h)
def miss0c9 : Nat := (pr9 ^^^ miss0h)
def miss1h : Nat := (pr0 ^^^ pr1 ^^^ pr3 ^^^ miss0c6 ^^^ pr7 ^^^ miss0c8)
def miss1c2 : Nat := (miss0c2 ^^^ miss1h)
def miss1c6 : Nat := (miss0c6 ^^^ miss1h)
def miss1c7 : Nat := (pr7 ^^^ miss1h)
def miss1c9 : Nat := (miss0c9 ^^^ miss1h)
def miss2h : Nat := (pr0 ^^^ miss0c5 ^^^ miss0c8)
def miss2c0 : Nat := (pr0 ^^^ miss2h)
def miss2c3 : Nat := (pr3 ^^^ miss2h)
def miss2c5 : Nat := (miss0c5 ^^^ miss2h)
def miss2c9 : Nat := (miss1c9 ^^^ miss2h)
def miss3h : Nat := (pr1 ^^^ miss0c4 ^^^ miss0c8)
def miss3c1 : Nat := (pr1 ^^^ miss3h)
def miss3c3 : Nat := (miss2c3 ^^^ miss3h)
def miss3c4 : Nat := (miss0c4 ^^^ miss3h)
def miss3c9 : Nat := (miss2c9 ^^^ miss3h)
def miss4h : Nat := (miss2c0 ^^^ miss3c1 ^^^ miss1c2 ^^^ miss3c3 ^^^ miss1c6)
def miss4c2 : Nat := (miss1c2 ^^^ miss4h)
def miss4c3 : Nat := (miss3c3 ^^^ miss4h)
def miss4c7 : Nat := (miss1c7 ^^^ miss4h)
theorem actualInverse : [undo2c0, undo3c1, undo4c2, undo4c3, undo3c4, undo2c5, undo1c6, undo4c7, undo0c8, undo3c9] = [tap0, tap1, tap2, tap3, tap4, tap5, 0, 0, 0, 0] := by decide +kernel
#print axioms actualInverse
theorem reusedInverse : [back2c0, back3c1, back4c2, back4c3, back3c4, back2c5, back1c6, back4c7, back0c8, back3c9] = [pr0, pr1, pr2, pr3, pr4, pr5, pr6, pr7, pr8, pr9] := by decide +kernel
#print axioms reusedInverse
theorem erasureIsDifferent : [miss2c0, miss3c1, miss4c2, miss4c3, miss3c4, miss2c5, miss1c6, miss4c7, miss0c8, miss3c9] ≠ [tap0, tap1, tap2, tap3, tap4, tap5, 0, 0, 0, 0] := by decide +kernel
#print axioms erasureIsDifferent
def w_one : Nat := (allRows ^^^ 0)
def w_zero : Nat := (w_one ^^^ w_one)
def w_xbit0 : Nat := (tap0)
def w_xbit1 : Nat := (tap1)
def w_xbit2 : Nat := (tap2)
def w_xbit3 : Nat := (tap3)
def w_xbit4 : Nat := (tap4)
def w_xbit5 : Nat := (tap5)
def w_lift0 : Nat := (lifted2c0)
def w_lift1 : Nat := (lifted1c1)
def w_lift2 : Nat := (lifted4c2)
def w_lift3 : Nat := (lifted2c3)
def w_lift4 : Nat := (lifted4c4)
def w_lift5 : Nat := (lifted4c5)
def w_lift6 : Nat := (lifted4c6)
def w_lift7 : Nat := (lifted3c7)
def w_lift8 : Nat := (lifted4c8)
def w_lift9 : Nat := (lifted4c9)
def w_mask : Nat := (tap0 ^^^ tap1 ^^^ tap4 ^^^ tap5)
def w_liveMask : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted4c4 ^^^ lifted4c5)
def w_hit0 : Nat := (tap0 ^^^ tap1 ^^^ tap2 ^^^ tap3 ^^^ 0)
def w_hit1 : Nat := (tap1 ^^^ tap4 ^^^ 0)
def w_hit2 : Nat := (tap0 ^^^ tap5 ^^^ 0)
def w_hit3 : Nat := (lifted2c0 ^^^ lifted1c1 ^^^ lifted2c3 ^^^ 0 ^^^ lifted0c7 ^^^ 0)
def w_hit4 : Nat := (lifted2c3 ^^^ lifted3c7 ^^^ 0 ^^^ lifted3c9)
theorem claim0 : force w_one 1 (w_mask ^^^ w_liveMask) = 0 := by decide +kernel
#print axioms claim0
theorem claim1 : force w_one 1 (w_mask ^^^ (w_lift6 ^^^ w_lift9)) = 0 := by decide +kernel
#print axioms claim1
theorem claim2 : covers [w_hit0, w_hit1, w_hit2, w_hit3, w_hit4] [w_mask] = true := by decide +kernel
#print axioms claim2
theorem claim3 : covers [w_hit0, w_hit1, w_hit2, w_hit3, w_hit4] [w_xbit0, w_xbit1, w_xbit2, w_xbit3, w_xbit4, w_xbit5] = false := by decide +kernel
#print axioms claim3
def w_pooled0 : Nat := ((poolsh13 ^^^ poolsh11 ^^^ poolsh7))
def w_pooled1 : Nat := ((poolsh14 ^^^ poolsh11 ^^^ poolsh7))
def w_pooled2 : Nat := ((poolsh14 ^^^ poolsh13 ^^^ poolsh7))
def w_pooled3 : Nat := ((poolsh14 ^^^ poolsh13 ^^^ poolsh11))
def w_pooled4 : Nat := ((poolsh16))
def w_pooled5 : Nat := ((poolsh32))
def w_residentAnswer : Nat := ((nestedsh11 ^^^ nestedsh7))
theorem claim4 : force w_one 1 (w_pooled0 ^^^ w_xbit0) = 0 := by decide +kernel
#print axioms claim4
theorem claim5 : force w_one 1 (w_pooled1 ^^^ w_xbit1) = 0 := by decide +kernel
#print axioms claim5
theorem claim6 : force w_one 1 (w_pooled2 ^^^ w_xbit2) = 0 := by decide +kernel
#print axioms claim6
theorem claim7 : force w_one 1 (w_pooled3 ^^^ w_xbit3) = 0 := by decide +kernel
#print axioms claim7
theorem claim8 : force w_one 1 (w_pooled4 ^^^ w_xbit4) = 0 := by decide +kernel
#print axioms claim8
theorem claim9 : force w_one 1 (w_pooled5 ^^^ w_xbit5) = 0 := by decide +kernel
#print axioms claim9
theorem claim10 : covers [w_xbit0, w_xbit1, w_xbit2, w_xbit3, w_xbit4, w_xbit5] [w_residentAnswer] = true := by decide +kernel
#print axioms claim10
def w_projected0 : Nat := (pr0)
def w_projected1 : Nat := (pr1)
def w_projected2 : Nat := (pr2)
def w_projected3 : Nat := (pr3)
def w_projected4 : Nat := (pr4)
def w_projected5 : Nat := (pr5)
def w_projected6 : Nat := (pr6)
def w_projected7 : Nat := (pr7)
def w_projected8 : Nat := (pr8)
def w_projected9 : Nat := (pr9)
theorem claim11 : force w_one 1 (w_projected0 ^^^ w_lift0) = 0 := by decide +kernel
#print axioms claim11
theorem claim12 : force w_one 1 (w_projected1 ^^^ w_lift1) = 0 := by decide +kernel
#print axioms claim12
theorem claim13 : force w_one 1 (w_projected2 ^^^ w_lift2) = 0 := by decide +kernel
#print axioms claim13
theorem claim14 : force w_one 1 (w_projected3 ^^^ w_lift3) = 0 := by decide +kernel
#print axioms claim14
theorem claim15 : force w_one 1 (w_projected4 ^^^ w_lift4) = 0 := by decide +kernel
#print axioms claim15
theorem claim16 : force w_one 1 (w_projected5 ^^^ w_lift5) = 0 := by decide +kernel
#print axioms claim16
theorem claim17 : force w_one 1 (w_projected6 ^^^ w_zero) = 0 := by decide +kernel
#print axioms claim17
theorem claim18 : force w_one 1 (w_projected7 ^^^ w_zero) = 0 := by decide +kernel
#print axioms claim18
theorem claim19 : force w_one 1 (w_projected8 ^^^ w_zero) = 0 := by decide +kernel
#print axioms claim19
theorem claim20 : force w_one 1 (w_projected9 ^^^ w_zero) = 0 := by decide +kernel
#print axioms claim20
def w_deep0 : Nat := (more2c0)
def w_deep1 : Nat := (more1c1)
def w_deep2 : Nat := (more4c2)
def w_deep3 : Nat := (more2c3)
def w_deep4 : Nat := (more4c4)
def w_deep5 : Nat := (more4c5)
def w_deep6 : Nat := (more4c6)
def w_deep7 : Nat := (more3c7)
def w_deep8 : Nat := (more4c8)
def w_deep9 : Nat := (more4c9)
def w_deepMask : Nat := (more2c0 ^^^ more1c1 ^^^ more4c4 ^^^ more4c5)
theorem claim21 : force w_one 1 (w_mask ^^^ w_deepMask) = 0 := by decide +kernel
#print axioms claim21
def w_firstOkread0 : Nat := (undo2c0)
def w_firstOkread1 : Nat := (undo3c1)
def w_firstOkread2 : Nat := (undo4c2)
def w_firstOkread3 : Nat := (undo4c3)
def w_firstOkread4 : Nat := (undo3c4)
def w_firstOkread5 : Nat := (undo2c5)
def w_firstOkread6 : Nat := (undo1c6)
def w_firstOkread7 : Nat := (undo4c7)
def w_firstOkread8 : Nat := (undo0c8)
def w_firstOkread9 : Nat := (undo3c9)
def w_firstOk : Nat := ((((w_one ^^^ (w_firstOkread0 ^^^ w_xbit0)) &&& (w_one ^^^ (w_firstOkread1 ^^^ w_xbit1))) &&& ((w_one ^^^ (w_firstOkread2 ^^^ w_xbit2)) &&& ((w_one ^^^ (w_firstOkread3 ^^^ w_xbit3)) &&& (w_one ^^^ (w_firstOkread4 ^^^ w_xbit4))))) &&& (((w_one ^^^ (w_firstOkread5 ^^^ w_xbit5)) &&& (w_one ^^^ (w_firstOkread6 ^^^ w_zero))) &&& ((w_one ^^^ (w_firstOkread7 ^^^ w_zero)) &&& ((w_one ^^^ (w_firstOkread8 ^^^ w_zero)) &&& (w_one ^^^ (w_firstOkread9 ^^^ w_zero))))))
def w_secondOkread0 : Nat := (back2c0)
def w_secondOkread1 : Nat := (back3c1)
def w_secondOkread2 : Nat := (back4c2)
def w_secondOkread3 : Nat := (back4c3)
def w_secondOkread4 : Nat := (back3c4)
def w_secondOkread5 : Nat := (back2c5)
def w_secondOkread6 : Nat := (back1c6)
def w_secondOkread7 : Nat := (back4c7)
def w_secondOkread8 : Nat := (back0c8)
def w_secondOkread9 : Nat := (back3c9)
def w_secondOk : Nat := ((((w_one ^^^ (w_secondOkread0 ^^^ w_projected0)) &&& (w_one ^^^ (w_secondOkread1 ^^^ w_projected1))) &&& ((w_one ^^^ (w_secondOkread2 ^^^ w_projected2)) &&& ((w_one ^^^ (w_secondOkread3 ^^^ w_projected3)) &&& (w_one ^^^ (w_secondOkread4 ^^^ w_projected4))))) &&& (((w_one ^^^ (w_secondOkread5 ^^^ w_projected5)) &&& (w_one ^^^ (w_secondOkread6 ^^^ w_projected6))) &&& ((w_one ^^^ (w_secondOkread7 ^^^ w_projected7)) &&& ((w_one ^^^ (w_secondOkread8 ^^^ w_projected8)) &&& (w_one ^^^ (w_secondOkread9 ^^^ w_projected9))))))
def w_verified : Nat := (w_firstOk &&& w_secondOk)
theorem claim22 : force w_one 1 (w_verified ^^^ w_one) = 0 := by decide +kernel
#print axioms claim22
def w_acceptedread0 : Nat := (miss2c0)
def w_acceptedread1 : Nat := (miss3c1)
def w_acceptedread2 : Nat := (miss4c2)
def w_acceptedread3 : Nat := (miss4c3)
def w_acceptedread4 : Nat := (miss3c4)
def w_acceptedread5 : Nat := (miss2c5)
def w_acceptedread6 : Nat := (miss1c6)
def w_acceptedread7 : Nat := (miss4c7)
def w_acceptedread8 : Nat := (miss0c8)
def w_acceptedread9 : Nat := (miss3c9)
def w_accepted : Nat := ((((w_one ^^^ (w_acceptedread0 ^^^ w_xbit0)) &&& (w_one ^^^ (w_acceptedread1 ^^^ w_xbit1))) &&& ((w_one ^^^ (w_acceptedread2 ^^^ w_xbit2)) &&& ((w_one ^^^ (w_acceptedread3 ^^^ w_xbit3)) &&& (w_one ^^^ (w_acceptedread4 ^^^ w_xbit4))))) &&& (((w_one ^^^ (w_acceptedread5 ^^^ w_xbit5)) &&& (w_one ^^^ (w_acceptedread6 ^^^ w_zero))) &&& ((w_one ^^^ (w_acceptedread7 ^^^ w_zero)) &&& ((w_one ^^^ (w_acceptedread8 ^^^ w_zero)) &&& (w_one ^^^ (w_acceptedread9 ^^^ w_zero))))))
def w_dark : Nat := (w_accepted &&& w_zero)
theorem claim23 : force w_one 1 (w_dark ^^^ w_zero) = 0 := by decide +kernel
#print axioms claim23
theorem claim24 : force w_accepted 1 w_mask = 0 := by decide +kernel
#print axioms claim24
theorem claim25 : force w_accepted 0 w_mask = 2 := by decide +kernel
#print axioms claim25
theorem claim26 : covers [w_dark] [w_accepted] = false := by decide +kernel
#print axioms claim26
def w_carryA : Nat := (w_hit0 ^^^ ((w_hit0 ^^^ w_hit1) &&& (w_hit0 ^^^ w_hit2)))
def w_carryB : Nat := ((w_hit0 ^^^ (w_hit1 ^^^ w_hit2)) ^^^ (((w_hit0 ^^^ (w_hit1 ^^^ w_hit2)) ^^^ w_hit3) &&& ((w_hit0 ^^^ (w_hit1 ^^^ w_hit2)) ^^^ w_hit4)))
def w_low : Nat := ((w_hit0 ^^^ (w_hit1 ^^^ w_hit2)) ^^^ (w_hit3 ^^^ w_hit4))
def w_mid : Nat := (w_carryB ^^^ w_carryA)
def w_high : Nat := (w_carryB &&& w_carryA)
theorem claim27 : force w_one 1 (w_low ^^^ ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit3 ^^^ (w_xbit4 ^^^ w_xbit5)))) = 0 := by decide +kernel
#print axioms claim27
theorem claim28 : covers [w_hit0, w_hit1, w_hit2, w_hit3, w_hit4] [w_low, w_mid, w_high] = true := by decide +kernel
#print axioms claim28
theorem claim29 : covers [w_low, w_mid, w_high] [w_hit0, w_hit1, w_hit2, w_hit3, w_hit4] = false := by decide +kernel
#print axioms claim29
def w_at9g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_one)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_one))))
def w_at9g1 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_one))) &&& ((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ w_at9g0)))
def w_at9g2 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_xbit5 ^^^ w_at9g0))))
def w_at9g3 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) &&& ((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit4 ^^^ (w_one ^^^ w_at9g2))))
def w_at9g4 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ (w_at9g1 ^^^ w_at9g2)))) &&& ((w_xbit3 ^^^ (w_xbit4 ^^^ w_one)) ^^^ (w_at9g1 ^^^ (w_at9g2 ^^^ w_at9g3))))
def w_at9g5 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5))) &&& (w_xbit3 ^^^ (w_at9g2 ^^^ w_at9g4)))
def w_at9g6 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ (w_xbit3 ^^^ w_xbit4))) ^^^ ((w_one ^^^ w_at9g0) ^^^ (w_at9g1 ^^^ (w_at9g2 ^^^ w_at9g3)))) &&& (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ ((w_at9g0 ^^^ w_at9g2) ^^^ (w_at9g4 ^^^ w_at9g5))))
def w_at9b0 : Nat := ((w_xbit0 ^^^ (w_xbit4 ^^^ w_one)) ^^^ ((w_at9g1 ^^^ w_at9g2) ^^^ (w_at9g4 ^^^ w_at9g6)))
def w_at9b1 : Nat := ((w_xbit0 ^^^ (w_xbit4 ^^^ w_at9g2)) ^^^ (w_at9g3 ^^^ (w_at9g4 ^^^ w_at9g6)))
def w_key : Nat := (((w_xbit0 ^^^ (w_xbit2 ^^^ w_at9g0)) ^^^ ((w_at9g2 ^^^ w_at9g4) ^^^ (w_at9g5 ^^^ w_at9g6))) ^^^ (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) &&& (((w_xbit1 ^^^ (w_xbit4 ^^^ w_xbit5)) ^^^ ((w_at9g0 ^^^ w_at9g2) ^^^ (w_at9g3 ^^^ w_at9g5))) ^^^ (w_xbit2 &&& ((w_xbit0 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ (w_at9g1 ^^^ w_at9g2)))))))
theorem claim30 : covers [w_at9b0, w_at9b1, w_lift6, w_lift7, w_lift8, w_lift9] [w_xbit0, w_xbit1, w_xbit2, w_xbit3, w_xbit4, w_xbit5] = false := by decide +kernel
#print axioms claim30
theorem claim31 : covers [w_at9b0, w_at9b1, w_lift6, w_lift7, w_lift8, w_lift9, w_key] [w_xbit0, w_xbit1, w_xbit2, w_xbit3, w_xbit4, w_xbit5] = true := by decide +kernel
#print axioms claim31
theorem claim32 : covers [w_at9b0, w_at9b1] [w_mask] = false := by decide +kernel
#print axioms claim32
def w_occupied : Nat := (w_at9b0 ^^^ w_at9b1)
def w_served : Nat := (w_verified &&& w_occupied)
def w_reply : Nat := (w_served &&& w_at9b1)
def w_refused : Nat := (w_served ^^^ w_one)
def w_transitionA : Nat := (w_reply ^^^ w_zero)
def w_transitionB : Nat := (w_served ^^^ w_reply)
theorem claim33 : covers [w_served, w_reply] [w_at9b0, w_at9b1] = true := by decide +kernel
#print axioms claim33
theorem claim34 : covers [w_at9b0, w_at9b1] [w_served] = true := by decide +kernel
#print axioms claim34
theorem claim35 : force w_served 0 w_mask = 2 := by decide +kernel
#print axioms claim35
theorem claim36 : force w_served 1 w_mask = 2 := by decide +kernel
#print axioms claim36
theorem claim37 : force w_served 0 w_reply = 0 := by decide +kernel
#print axioms claim37
theorem claim38 : force w_verified 0 w_reply = 3 := by decide +kernel
#print axioms claim38
def w_decode5 : Nat := (w_lift8 &&& w_lift6)
def w_decode6 : Nat := (w_lift8 &&& w_lift7)
def w_decode7 : Nat := (w_decode6 &&& w_lift6)
def w_decode10 : Nat := (w_lift9 &&& w_lift7)
def w_decode12 : Nat := (w_lift9 &&& w_lift8)
def w_decode18 : Nat := ((w_served ^^^ w_reply) &&& w_lift7)
def w_decode19 : Nat := (w_decode18 &&& w_lift6)
def w_decode20 : Nat := ((w_served ^^^ w_reply) &&& w_lift8)
def w_decode24 : Nat := ((w_served ^^^ w_reply) &&& w_lift9)
def w_decode26 : Nat := (w_decode24 &&& w_lift7)
def w_decode28 : Nat := (w_decode24 &&& w_lift8)
def w_decode34 : Nat := (w_reply &&& w_lift7)
def w_decode36 : Nat := (w_reply &&& w_lift8)
def w_decode37 : Nat := (w_decode36 &&& w_lift6)
def w_decode38 : Nat := (w_decode36 &&& w_lift7)
def w_decode40 : Nat := (w_reply &&& w_lift9)
def w_decode65 : Nat := (w_key &&& w_lift6)
def w_decode66 : Nat := (w_key &&& w_lift7)
def w_decode68 : Nat := (w_key &&& w_lift8)
def w_decode69 : Nat := (w_decode68 &&& w_lift6)
def w_decode70 : Nat := (w_decode68 &&& w_lift7)
def w_decode72 : Nat := (w_key &&& w_lift9)
def w_decode76 : Nat := (w_decode72 &&& w_lift8)
def w_decode77 : Nat := (w_decode76 &&& w_lift6)
def w_decode80 : Nat := (w_key &&& (w_served ^^^ w_reply))
def w_decode82 : Nat := (w_decode80 &&& w_lift7)
def w_decode84 : Nat := (w_decode80 &&& w_lift8)
def w_decode86 : Nat := (w_decode84 &&& w_lift7)
def w_decode96 : Nat := (w_key &&& w_reply)
def w_decode98 : Nat := (w_decode96 &&& w_lift7)
def w_decode100 : Nat := (w_decode96 &&& w_lift8)
def w_decode102 : Nat := (w_decode100 &&& w_lift7)
def w_missing0 : Nat := ((((w_lift6 ^^^ (w_decode5 ^^^ w_decode7)) ^^^ ((w_lift9 ^^^ w_decode10) ^^^ (w_decode12 ^^^ (w_served ^^^ w_reply)))) ^^^ (((w_decode19 ^^^ w_decode20) ^^^ (w_decode24 ^^^ w_decode26)) ^^^ ((w_decode28 ^^^ w_decode34) ^^^ (w_decode37 ^^^ w_decode38)))) ^^^ ((((w_decode40 ^^^ w_key) ^^^ (w_decode65 ^^^ w_decode66)) ^^^ ((w_decode69 ^^^ w_decode70) ^^^ (w_decode76 ^^^ w_decode77))) ^^^ (((w_decode80 ^^^ w_decode82) ^^^ (w_decode84 ^^^ w_decode86)) ^^^ ((w_decode96 ^^^ w_decode98) ^^^ (w_decode100 ^^^ w_decode102)))))
def w_decode3 : Nat := (w_lift7 &&& w_lift6)
def w_decode11 : Nat := (w_decode10 &&& w_lift6)
def w_decode14 : Nat := (w_decode12 &&& w_lift7)
def w_decode21 : Nat := (w_decode20 &&& w_lift6)
def w_decode25 : Nat := (w_decode24 &&& w_lift6)
def w_decode67 : Nat := (w_decode66 &&& w_lift6)
def w_decode74 : Nat := (w_decode72 &&& w_lift7)
def w_decode75 : Nat := (w_decode74 &&& w_lift6)
def w_missing1 : Nat := ((((w_lift7 ^^^ (w_decode3 ^^^ w_decode6)) ^^^ ((w_lift9 ^^^ w_decode11) ^^^ (w_decode14 ^^^ w_decode19))) ^^^ (((w_decode20 ^^^ w_decode21) ^^^ (w_decode24 ^^^ w_decode25)) ^^^ ((w_decode28 ^^^ w_reply) ^^^ (w_decode38 ^^^ w_decode40)))) ^^^ (((w_key ^^^ (w_decode67 ^^^ w_decode68)) ^^^ ((w_decode70 ^^^ w_decode72) ^^^ (w_decode74 ^^^ w_decode75))) ^^^ (((w_decode80 ^^^ w_decode82) ^^^ (w_decode84 ^^^ w_decode86)) ^^^ ((w_decode96 ^^^ w_decode98) ^^^ (w_decode100 ^^^ w_decode102)))))
def w_recovered0 : Nat := (w_missing0 ^^^ w_zero)
theorem claim39 : force w_one 1 (w_recovered0 ^^^ w_xbit0) = 0 := by decide +kernel
#print axioms claim39
def w_recovered1 : Nat := ((w_missing0 ^^^ w_lift6) ^^^ w_zero)
theorem claim40 : force w_one 1 (w_recovered1 ^^^ w_xbit1) = 0 := by decide +kernel
#print axioms claim40
def w_recovered2 : Nat := (w_lift7 ^^^ w_zero)
theorem claim41 : force w_one 1 (w_recovered2 ^^^ w_xbit2) = 0 := by decide +kernel
#print axioms claim41
def w_recovered3 : Nat := (w_lift8 ^^^ w_zero)
theorem claim42 : force w_one 1 (w_recovered3 ^^^ w_xbit3) = 0 := by decide +kernel
#print axioms claim42
def w_recovered4 : Nat := (w_missing1 ^^^ w_zero)
theorem claim43 : force w_one 1 (w_recovered4 ^^^ w_xbit4) = 0 := by decide +kernel
#print axioms claim43
def w_recovered5 : Nat := ((w_missing1 ^^^ w_lift9) ^^^ w_zero)
theorem claim44 : force w_one 1 (w_recovered5 ^^^ w_xbit5) = 0 := by decide +kernel
#print axioms claim44
def w_nextX0 : Nat := w_recovered5
def w_nextX1 : Nat := w_recovered4
def w_nextX2 : Nat := w_recovered3
def w_nextX3 : Nat := (w_recovered2 ^^^ (w_recovered4 ^^^ w_recovered5))
def w_nextX4 : Nat := (w_recovered1 ^^^ w_recovered3)
def w_nextX5 : Nat := (w_recovered0 ^^^ w_recovered3)
def w_nextTag0 : Nat := (w_lift9 ^^^ w_zero)
def w_nextTag1 : Nat := (w_lift8 ^^^ w_zero)
def w_nextTag2 : Nat := ((w_lift7 ^^^ w_lift9) ^^^ w_zero)
def w_nextTag3 : Nat := (w_lift6 ^^^ w_zero)
def w_hintGate : Nat := ((w_lift7 ^^^ (w_lift8 ^^^ w_lift9)) &&& w_reply)
def w_nextKey : Nat := (w_key ^^^ (w_lift7 ^^^ ((w_lift9 ^^^ w_reply) &&& (w_lift8 ^^^ w_hintGate))))
theorem claim45 : covers [w_lift6, w_lift7, w_lift8, w_lift9, w_key] [w_nextKey] = false := by decide +kernel
#print axioms claim45
theorem claim46 : covers [w_lift6, w_lift7, w_lift8, w_lift9, w_key, w_served] [w_nextKey] = false := by decide +kernel
#print axioms claim46
theorem claim47 : covers [w_lift6, w_lift7, w_lift8, w_lift9, w_key, w_reply] [w_nextTag0, w_nextTag1, w_nextTag2, w_nextTag3, w_nextKey] = true := by decide +kernel
#print axioms claim47
theorem claim48 : covers [w_transitionA, w_transitionB, w_nextTag0, w_nextTag1, w_nextTag2, w_nextTag3, w_nextKey] [w_projected0, w_projected1, w_projected2, w_projected3, w_projected4, w_projected5] = true := by decide +kernel
#print axioms claim48
theorem claim49 : force w_one 1 (w_nextTag0 ^^^ w_deep6) = 0 := by decide +kernel
#print axioms claim49
theorem claim50 : force w_one 1 (w_nextTag1 ^^^ w_deep7) = 0 := by decide +kernel
#print axioms claim50
theorem claim51 : force w_one 1 (w_nextTag2 ^^^ w_deep8) = 0 := by decide +kernel
#print axioms claim51
theorem claim52 : force w_one 1 (w_nextTag3 ^^^ w_deep9) = 0 := by decide +kernel
#print axioms claim52
theorem claim53 : force w_one 1 (w_nextX0 ^^^ w_projected0) = 0 := by decide +kernel
#print axioms claim53
theorem claim54 : force w_one 1 (w_nextX1 ^^^ w_projected1) = 0 := by decide +kernel
#print axioms claim54
theorem claim55 : force w_one 1 (w_nextX2 ^^^ w_projected2) = 0 := by decide +kernel
#print axioms claim55
theorem claim56 : force w_one 1 (w_nextX3 ^^^ w_projected3) = 0 := by decide +kernel
#print axioms claim56
theorem claim57 : force w_one 1 (w_nextX4 ^^^ w_projected4) = 0 := by decide +kernel
#print axioms claim57
theorem claim58 : force w_one 1 (w_nextX5 ^^^ w_projected5) = 0 := by decide +kernel
#print axioms claim58
theorem claim59 : covers [w_hit0, w_hit1, w_hit2, w_hit3, w_hit4] [w_at9b0, w_at9b1] = false := by decide +kernel
#print axioms claim59
def w_at1g0 : Nat := ((w_xbit0 ^^^ w_xbit1) &&& (w_xbit2 ^^^ w_xbit5))
def w_at1g1 : Nat := ((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) &&& (w_xbit4 ^^^ w_xbit5))
def w_at1g2 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) &&& (w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at1g3 : Nat := ((((w_xbit1 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ ((w_one ^^^ w_at1g0) ^^^ (w_at1g1 ^^^ w_at1g2))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_at1g2)))
def w_at1g4 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_at1g0 ^^^ w_at1g1))) &&& (w_xbit3 ^^^ (w_at1g0 ^^^ w_at1g3)))
def w_at1g5 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_one) ^^^ (w_at1g0 ^^^ (w_at1g1 ^^^ w_at1g2)))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_at1g1 ^^^ (w_at1g3 ^^^ w_at1g4))))
def w_at1b0 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_at1g0) ^^^ (w_at1g1 ^^^ w_at1g2)))
def w_at1b1 : Nat := w_at1g5
def w_then1g0 : Nat := ((w_projected0 ^^^ w_projected1) &&& (w_projected2 ^^^ w_projected5))
def w_then1g1 : Nat := ((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) &&& (w_projected4 ^^^ w_projected5))
def w_then1g2 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) &&& (w_projected2 ^^^ (w_projected4 ^^^ w_projected5)))
def w_then1g3 : Nat := ((((w_projected1 ^^^ w_projected2) ^^^ (w_projected3 ^^^ w_projected4)) ^^^ ((w_one ^^^ w_then1g0) ^^^ (w_then1g1 ^^^ w_then1g2))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_then1g2)))
def w_then1g4 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_then1g0 ^^^ w_then1g1))) &&& (w_projected3 ^^^ (w_then1g0 ^^^ w_then1g3)))
def w_then1g5 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_one) ^^^ (w_then1g0 ^^^ (w_then1g1 ^^^ w_then1g2)))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_then1g1 ^^^ (w_then1g3 ^^^ w_then1g4))))
def w_then1b0 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_then1g0) ^^^ (w_then1g1 ^^^ w_then1g2)))
def w_then1b1 : Nat := w_then1g5
theorem claim60 : force w_one 1 (w_at1b0 ^^^ w_then1b0) = 0 := by decide +kernel
#print axioms claim60
theorem claim61 : force w_one 1 (w_at1b1 ^^^ w_then1b1) = 0 := by decide +kernel
#print axioms claim61
theorem claim62 : covers [w_at1b0, w_at1b1] [w_then1b0, w_then1b1] = true := by decide +kernel
#print axioms claim62
theorem claim63 : covers [w_at1b0, w_at1b1] [w_mask] = false := by decide +kernel
#print axioms claim63
def w_at2g0 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit5)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit3 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_one))))
def w_at2g1 : Nat := (((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit4 ^^^ w_at2g0)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ w_one)))
def w_at2g2 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_at2g0 ^^^ w_at2g1)) &&& (w_xbit0 ^^^ w_xbit1))
def w_at2g3 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_at2g0) ^^^ (w_at2g1 ^^^ w_at2g2))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit4 ^^^ w_one) ^^^ (w_at2g1 ^^^ w_at2g2))))
def w_at2g4 : Nat := ((((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ w_one)) ^^^ ((w_at2g0 ^^^ w_at2g1) ^^^ (w_at2g2 ^^^ w_at2g3))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_xbit4 ^^^ w_xbit5))))
def w_at2b0 : Nat := ((w_xbit0 ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ ((w_at2g0 ^^^ w_at2g1) ^^^ (w_at2g3 ^^^ w_at2g4)))
def w_then2g0 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected5)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected3 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_one))))
def w_then2g1 : Nat := (((w_projected0 ^^^ w_projected2) ^^^ (w_projected4 ^^^ w_then2g0)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ w_one)))
def w_then2g2 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_then2g0 ^^^ w_then2g1)) &&& (w_projected0 ^^^ w_projected1))
def w_then2g3 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_then2g0) ^^^ (w_then2g1 ^^^ w_then2g2))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected4 ^^^ w_one) ^^^ (w_then2g1 ^^^ w_then2g2))))
def w_then2g4 : Nat := ((((w_projected1 ^^^ w_projected3) ^^^ (w_projected5 ^^^ w_one)) ^^^ ((w_then2g0 ^^^ w_then2g1) ^^^ (w_then2g2 ^^^ w_then2g3))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_projected4 ^^^ w_projected5))))
def w_then2b0 : Nat := ((w_projected0 ^^^ (w_projected3 ^^^ w_projected5)) ^^^ ((w_then2g0 ^^^ w_then2g1) ^^^ (w_then2g3 ^^^ w_then2g4)))
theorem claim64 : force w_one 1 (w_at2b0 ^^^ w_then2b0) = 0 := by decide +kernel
#print axioms claim64
theorem claim65 : covers [w_at2b0] [w_then2b0] = true := by decide +kernel
#print axioms claim65
theorem claim66 : covers [w_at2b0] [w_mask] = false := by decide +kernel
#print axioms claim66
def w_at3g0 : Nat := ((w_xbit1 ^^^ (w_xbit5 ^^^ w_one)) &&& ((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ w_xbit5)))
def w_at3g1 : Nat := (((w_xbit0 ^^^ w_xbit3) ^^^ (w_xbit4 ^^^ (w_one ^^^ w_at3g0))) &&& ((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ w_at3g0)))
def w_at3g2 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ w_at3g1))) &&& ((w_xbit1 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ (w_one ^^^ w_at3g1))))
def w_at3g3 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit5 ^^^ w_one) ^^^ (w_at3g0 ^^^ w_at3g2))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_at3g0 ^^^ w_at3g1))))
def w_at3g4 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ (w_at3g1 ^^^ (w_at3g2 ^^^ w_at3g3))) &&& ((w_xbit2 ^^^ (w_one ^^^ w_at3g0)) ^^^ (w_at3g1 ^^^ (w_at3g2 ^^^ w_at3g3))))
def w_at3b0 : Nat := ((w_xbit0 ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ ((w_one ^^^ w_at3g2) ^^^ (w_at3g3 ^^^ w_at3g4)))
def w_then3g0 : Nat := ((w_projected1 ^^^ (w_projected5 ^^^ w_one)) &&& ((w_projected0 ^^^ w_projected2) ^^^ (w_projected3 ^^^ w_projected5)))
def w_then3g1 : Nat := (((w_projected0 ^^^ w_projected3) ^^^ (w_projected4 ^^^ (w_one ^^^ w_then3g0))) &&& ((w_projected1 ^^^ w_projected3) ^^^ (w_projected5 ^^^ w_then3g0)))
def w_then3g2 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ w_then3g1))) &&& ((w_projected1 ^^^ w_projected2) ^^^ (w_projected3 ^^^ (w_one ^^^ w_then3g1))))
def w_then3g3 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected5 ^^^ w_one) ^^^ (w_then3g0 ^^^ w_then3g2))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_then3g0 ^^^ w_then3g1))))
def w_then3g4 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected4)) ^^^ (w_then3g1 ^^^ (w_then3g2 ^^^ w_then3g3))) &&& ((w_projected2 ^^^ (w_one ^^^ w_then3g0)) ^^^ (w_then3g1 ^^^ (w_then3g2 ^^^ w_then3g3))))
def w_then3b0 : Nat := ((w_projected0 ^^^ (w_projected3 ^^^ w_projected4)) ^^^ ((w_one ^^^ w_then3g2) ^^^ (w_then3g3 ^^^ w_then3g4)))
theorem claim67 : force w_one 1 (w_at3b0 ^^^ w_then3b0) = 0 := by decide +kernel
#print axioms claim67
theorem claim68 : covers [w_at3b0] [w_then3b0] = true := by decide +kernel
#print axioms claim68
theorem claim69 : covers [w_at3b0] [w_mask] = false := by decide +kernel
#print axioms claim69
def w_at4g0 : Nat := ((w_xbit0 ^^^ w_xbit1) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit3 ^^^ (w_xbit5 ^^^ w_one))))
def w_at4g1 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit4 ^^^ (w_one ^^^ w_at4g0))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_one)))
def w_at4g2 : Nat := (((w_xbit1 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_at4g1)) &&& (w_xbit1 ^^^ (w_one ^^^ w_at4g1)))
def w_at4g3 : Nat := ((w_xbit1 ^^^ (w_one ^^^ w_at4g2)) &&& ((w_xbit0 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ (w_one ^^^ (w_at4g1 ^^^ w_at4g2))))
def w_at4g4 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at4g3))) &&& (((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_at4g1) ^^^ (w_at4g2 ^^^ w_at4g3))))
def w_at4b0 : Nat := ((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ (w_at4g0 ^^^ w_at4g4)))
def w_then4g0 : Nat := ((w_projected0 ^^^ w_projected1) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected3 ^^^ (w_projected5 ^^^ w_one))))
def w_then4g1 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected4 ^^^ (w_one ^^^ w_then4g0))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_one)))
def w_then4g2 : Nat := (((w_projected1 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_then4g1)) &&& (w_projected1 ^^^ (w_one ^^^ w_then4g1)))
def w_then4g3 : Nat := ((w_projected1 ^^^ (w_one ^^^ w_then4g2)) &&& ((w_projected0 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ (w_one ^^^ (w_then4g1 ^^^ w_then4g2))))
def w_then4g4 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then4g3))) &&& (((w_projected0 ^^^ w_projected2) ^^^ (w_projected3 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_then4g1) ^^^ (w_then4g2 ^^^ w_then4g3))))
def w_then4b0 : Nat := ((w_projected0 ^^^ w_projected2) ^^^ (w_projected3 ^^^ (w_then4g0 ^^^ w_then4g4)))
theorem claim70 : force w_one 1 (w_at4b0 ^^^ w_then4b0) = 0 := by decide +kernel
#print axioms claim70
theorem claim71 : covers [w_at4b0] [w_then4b0] = true := by decide +kernel
#print axioms claim71
theorem claim72 : covers [w_at4b0] [w_mask] = false := by decide +kernel
#print axioms claim72
def w_at5g0 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) &&& (w_xbit2 ^^^ (w_xbit5 ^^^ w_one)))
def w_at5g1 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit5 ^^^ (w_one ^^^ w_at5g0))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at5g0))))
def w_at5g2 : Nat := (((w_xbit1 ^^^ w_xbit4) ^^^ (w_one ^^^ (w_at5g0 ^^^ w_at5g1))) &&& ((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at5g0))))
def w_at5g3 : Nat := (((w_xbit4 ^^^ w_one) ^^^ (w_at5g0 ^^^ w_at5g2)) &&& ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) ^^^ (w_at5g0 ^^^ (w_at5g1 ^^^ w_at5g2))))
def w_at5g4 : Nat := (((w_xbit3 ^^^ (w_xbit4 ^^^ w_xbit5)) ^^^ (w_at5g1 ^^^ (w_at5g2 ^^^ w_at5g3))) &&& (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_one) ^^^ (w_at5g1 ^^^ (w_at5g2 ^^^ w_at5g3)))))
def w_at5b0 : Nat := ((w_xbit3 ^^^ (w_xbit4 ^^^ w_xbit5)) ^^^ (w_at5g2 ^^^ (w_at5g3 ^^^ w_at5g4)))
def w_then5g0 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) &&& (w_projected2 ^^^ (w_projected5 ^^^ w_one)))
def w_then5g1 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected5 ^^^ (w_one ^^^ w_then5g0))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then5g0))))
def w_then5g2 : Nat := (((w_projected1 ^^^ w_projected4) ^^^ (w_one ^^^ (w_then5g0 ^^^ w_then5g1))) &&& ((w_projected1 ^^^ w_projected3) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then5g0))))
def w_then5g3 : Nat := (((w_projected4 ^^^ w_one) ^^^ (w_then5g0 ^^^ w_then5g2)) &&& ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) ^^^ (w_then5g0 ^^^ (w_then5g1 ^^^ w_then5g2))))
def w_then5g4 : Nat := (((w_projected3 ^^^ (w_projected4 ^^^ w_projected5)) ^^^ (w_then5g1 ^^^ (w_then5g2 ^^^ w_then5g3))) &&& (((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_one) ^^^ (w_then5g1 ^^^ (w_then5g2 ^^^ w_then5g3)))))
def w_then5b0 : Nat := ((w_projected3 ^^^ (w_projected4 ^^^ w_projected5)) ^^^ (w_then5g2 ^^^ (w_then5g3 ^^^ w_then5g4)))
theorem claim73 : force w_one 1 (w_at5b0 ^^^ w_then5b0) = 0 := by decide +kernel
#print axioms claim73
theorem claim74 : covers [w_at5b0] [w_then5b0] = true := by decide +kernel
#print axioms claim74
theorem claim75 : covers [w_at5b0] [w_mask] = false := by decide +kernel
#print axioms claim75
def w_at6g0 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit3 ^^^ (w_xbit4 ^^^ w_one))) &&& ((w_xbit2 ^^^ w_xbit3) ^^^ (w_xbit4 ^^^ w_one)))
def w_at6g1 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_at6g0)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ w_at6g0))))
def w_at6g2 : Nat := (((w_xbit0 ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ (w_xbit5 ^^^ (w_at6g0 ^^^ w_at6g1))) &&& ((w_xbit2 ^^^ w_xbit3) ^^^ (w_one ^^^ (w_at6g0 ^^^ w_at6g1))))
def w_at6g3 : Nat := (((w_xbit3 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_at6g2)) &&& ((w_xbit0 ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ (w_xbit5 ^^^ (w_one ^^^ w_at6g2))))
def w_at6g4 : Nat := (((w_xbit2 ^^^ w_xbit3) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at6g3))) &&& ((w_xbit2 ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ (w_xbit5 ^^^ (w_at6g0 ^^^ w_at6g1))))
def w_at6b0 : Nat := ((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ (w_at6g1 ^^^ (w_at6g2 ^^^ w_at6g4)))
def w_then6g0 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected3 ^^^ (w_projected4 ^^^ w_one))) &&& ((w_projected2 ^^^ w_projected3) ^^^ (w_projected4 ^^^ w_one)))
def w_then6g1 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_then6g0)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ w_then6g0))))
def w_then6g2 : Nat := (((w_projected0 ^^^ (w_projected3 ^^^ w_projected4)) ^^^ (w_projected5 ^^^ (w_then6g0 ^^^ w_then6g1))) &&& ((w_projected2 ^^^ w_projected3) ^^^ (w_one ^^^ (w_then6g0 ^^^ w_then6g1))))
def w_then6g3 : Nat := (((w_projected3 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_then6g2)) &&& ((w_projected0 ^^^ (w_projected2 ^^^ w_projected4)) ^^^ (w_projected5 ^^^ (w_one ^^^ w_then6g2))))
def w_then6g4 : Nat := (((w_projected2 ^^^ w_projected3) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then6g3))) &&& ((w_projected2 ^^^ (w_projected3 ^^^ w_projected4)) ^^^ (w_projected5 ^^^ (w_then6g0 ^^^ w_then6g1))))
def w_then6b0 : Nat := ((w_projected1 ^^^ (w_projected2 ^^^ w_projected4)) ^^^ (w_then6g1 ^^^ (w_then6g2 ^^^ w_then6g4)))
theorem claim76 : force w_one 1 (w_at6b0 ^^^ w_then6b0) = 0 := by decide +kernel
#print axioms claim76
theorem claim77 : covers [w_at6b0] [w_then6b0] = true := by decide +kernel
#print axioms claim77
theorem claim78 : covers [w_at6b0] [w_mask] = false := by decide +kernel
#print axioms claim78
def w_at7g0 : Nat := (((w_xbit2 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_one)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_one)))
def w_at7g1 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ (w_xbit3 ^^^ w_at7g0))) &&& ((w_xbit0 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ w_at7g0)))
def w_at7g2 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit5 ^^^ (w_one ^^^ w_at7g1))) &&& w_at7g1)
def w_at7g3 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit4)) ^^^ ((w_one ^^^ w_at7g0) ^^^ (w_at7g1 ^^^ w_at7g2))) &&& ((w_xbit1 ^^^ w_xbit2) ^^^ (w_xbit5 ^^^ w_at7g0)))
def w_at7g4 : Nat := (((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit4 ^^^ w_at7g3)) &&& (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ (w_at7g0 ^^^ w_at7g3)))))
def w_at7b0 : Nat := ((w_xbit1 ^^^ (w_xbit4 ^^^ w_one)) ^^^ (w_at7g0 ^^^ (w_at7g1 ^^^ w_at7g4)))
def w_then7g0 : Nat := (((w_projected2 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_one)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_one)))
def w_then7g1 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ (w_projected3 ^^^ w_then7g0))) &&& ((w_projected0 ^^^ w_projected3) ^^^ (w_projected5 ^^^ w_then7g0)))
def w_then7g2 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected5 ^^^ (w_one ^^^ w_then7g1))) &&& w_then7g1)
def w_then7g3 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected4)) ^^^ ((w_one ^^^ w_then7g0) ^^^ (w_then7g1 ^^^ w_then7g2))) &&& ((w_projected1 ^^^ w_projected2) ^^^ (w_projected5 ^^^ w_then7g0)))
def w_then7g4 : Nat := (((w_projected1 ^^^ w_projected3) ^^^ (w_projected4 ^^^ w_then7g3)) &&& (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ (w_then7g0 ^^^ w_then7g3)))))
def w_then7b0 : Nat := ((w_projected1 ^^^ (w_projected4 ^^^ w_one)) ^^^ (w_then7g0 ^^^ (w_then7g1 ^^^ w_then7g4)))
theorem claim79 : force w_one 1 (w_at7b0 ^^^ w_then7b0) = 0 := by decide +kernel
#print axioms claim79
theorem claim80 : covers [w_at7b0] [w_then7b0] = true := by decide +kernel
#print axioms claim80
theorem claim81 : covers [w_at7b0] [w_mask] = false := by decide +kernel
#print axioms claim81
def w_at8g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_one)) &&& ((w_xbit3 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_one)))
def w_at8g1 : Nat := ((w_xbit0 ^^^ (w_xbit2 ^^^ w_xbit3)) &&& w_at8g0)
def w_at8g2 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_one)) &&& (w_xbit4 ^^^ (w_xbit5 ^^^ w_one)))
def w_at8g3 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_xbit4 ^^^ w_at8g0))) &&& w_at8g2)
def w_at8b0 : Nat := (w_one ^^^ (w_at8g1 ^^^ w_at8g3))
def w_then8g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_one)) &&& ((w_projected3 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_one)))
def w_then8g1 : Nat := ((w_projected0 ^^^ (w_projected2 ^^^ w_projected3)) &&& w_then8g0)
def w_then8g2 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_one)) &&& (w_projected4 ^^^ (w_projected5 ^^^ w_one)))
def w_then8g3 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_projected4 ^^^ w_then8g0))) &&& w_then8g2)
def w_then8b0 : Nat := (w_one ^^^ (w_then8g1 ^^^ w_then8g3))
theorem claim82 : force w_one 1 (w_at8b0 ^^^ w_then8b0) = 0 := by decide +kernel
#print axioms claim82
theorem claim83 : covers [w_at8b0] [w_then8b0] = true := by decide +kernel
#print axioms claim83
theorem claim84 : covers [w_at8b0] [w_mask] = false := by decide +kernel
#print axioms claim84
def w_then9g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_one)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_one))))
def w_then9g1 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_one))) &&& ((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ w_then9g0)))
def w_then9g2 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_projected5 ^^^ w_then9g0))))
def w_then9g3 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) &&& ((w_projected0 ^^^ w_projected2) ^^^ (w_projected4 ^^^ (w_one ^^^ w_then9g2))))
def w_then9g4 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ (w_then9g1 ^^^ w_then9g2)))) &&& ((w_projected3 ^^^ (w_projected4 ^^^ w_one)) ^^^ (w_then9g1 ^^^ (w_then9g2 ^^^ w_then9g3))))
def w_then9g5 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ (w_projected4 ^^^ w_projected5))) &&& (w_projected3 ^^^ (w_then9g2 ^^^ w_then9g4)))
def w_then9g6 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ (w_projected3 ^^^ w_projected4))) ^^^ ((w_one ^^^ w_then9g0) ^^^ (w_then9g1 ^^^ (w_then9g2 ^^^ w_then9g3)))) &&& (((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ w_projected5)) ^^^ ((w_then9g0 ^^^ w_then9g2) ^^^ (w_then9g4 ^^^ w_then9g5))))
def w_then9b0 : Nat := ((w_projected0 ^^^ (w_projected4 ^^^ w_one)) ^^^ ((w_then9g1 ^^^ w_then9g2) ^^^ (w_then9g4 ^^^ w_then9g6)))
def w_then9b1 : Nat := ((w_projected0 ^^^ (w_projected4 ^^^ w_then9g2)) ^^^ (w_then9g3 ^^^ (w_then9g4 ^^^ w_then9g6)))
theorem claim85 : force w_one 1 (w_at9b1 ^^^ w_then9b0) = 0 := by decide +kernel
#print axioms claim85
theorem claim86 : force w_one 1 (w_at9b0 ^^^ w_then9b1) = 0 := by decide +kernel
#print axioms claim86
theorem claim87 : covers [w_at9b0, w_at9b1] [w_then9b0, w_then9b1] = true := by decide +kernel
#print axioms claim87
theorem claim88 : covers [w_at9b0, w_at9b1] [w_mask] = false := by decide +kernel
#print axioms claim88
def w_at10g0 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ w_one)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_one))))
def w_at10g1 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ w_xbit5)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_one ^^^ w_at10g0)))
def w_at10g2 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_one))) &&& ((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at10g0))))
def w_at10g3 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_one)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_xbit5 ^^^ w_at10g2))))
def w_at10g4 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at10g0))) &&& (w_xbit1 ^^^ (w_xbit3 ^^^ w_at10g1)))
def w_at10g5 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_one) ^^^ (w_at10g1 ^^^ w_at10g3))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit4)) ^^^ (w_at10g1 ^^^ (w_at10g2 ^^^ w_at10g4))))
def w_at10b0 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) ^^^ (w_at10g1 ^^^ (w_at10g3 ^^^ w_at10g5)))
def w_at10b1 : Nat := (w_xbit4 ^^^ (w_xbit5 ^^^ w_at10g5))
def w_then10g0 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_one)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_one))))
def w_then10g1 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ w_projected5)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_one ^^^ w_then10g0)))
def w_then10g2 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_one))) &&& ((w_projected0 ^^^ w_projected2) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then10g0))))
def w_then10g3 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_one)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_projected5 ^^^ w_then10g2))))
def w_then10g4 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then10g0))) &&& (w_projected1 ^^^ (w_projected3 ^^^ w_then10g1)))
def w_then10g5 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_one) ^^^ (w_then10g1 ^^^ w_then10g3))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected4)) ^^^ (w_then10g1 ^^^ (w_then10g2 ^^^ w_then10g4))))
def w_then10b0 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) ^^^ (w_then10g1 ^^^ (w_then10g3 ^^^ w_then10g5)))
def w_then10b1 : Nat := (w_projected4 ^^^ (w_projected5 ^^^ w_then10g5))
theorem claim89 : force w_one 1 (w_at10b1 ^^^ w_then10b0) = 0 := by decide +kernel
#print axioms claim89
theorem claim90 : force w_one 1 (w_at10b0 ^^^ w_then10b1) = 0 := by decide +kernel
#print axioms claim90
theorem claim91 : covers [w_at10b0, w_at10b1] [w_then10b0, w_then10b1] = true := by decide +kernel
#print axioms claim91
theorem claim92 : covers [w_at10b0, w_at10b1] [w_mask] = false := by decide +kernel
#print axioms claim92
def w_at11g0 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_one))) &&& (w_xbit0 ^^^ (w_xbit2 ^^^ w_xbit3)))
def w_at11g1 : Nat := (((w_xbit3 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ w_at11g0)) &&& (w_xbit0 ^^^ (w_xbit1 ^^^ w_one)))
def w_at11g2 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_one ^^^ w_at11g1))) &&& ((w_xbit2 ^^^ w_xbit4) ^^^ (w_one ^^^ (w_at11g0 ^^^ w_at11g1))))
def w_at11g3 : Nat := (((w_xbit1 ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_at11g0) ^^^ (w_at11g1 ^^^ w_at11g2))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit4 ^^^ (w_at11g0 ^^^ w_at11g2))))
def w_at11g4 : Nat := ((w_at11g0 ^^^ (w_at11g1 ^^^ w_at11g3)) &&& ((w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5)) ^^^ (w_one ^^^ (w_at11g0 ^^^ w_at11g3))))
def w_at11b0 : Nat := ((w_one ^^^ w_at11g0) ^^^ (w_at11g1 ^^^ (w_at11g3 ^^^ w_at11g4)))
def w_then11g0 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_one))) &&& (w_projected0 ^^^ (w_projected2 ^^^ w_projected3)))
def w_then11g1 : Nat := (((w_projected3 ^^^ w_projected4) ^^^ (w_projected5 ^^^ w_then11g0)) &&& (w_projected0 ^^^ (w_projected1 ^^^ w_one)))
def w_then11g2 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_one ^^^ w_then11g1))) &&& ((w_projected2 ^^^ w_projected4) ^^^ (w_one ^^^ (w_then11g0 ^^^ w_then11g1))))
def w_then11g3 : Nat := (((w_projected1 ^^^ (w_projected3 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_then11g0) ^^^ (w_then11g1 ^^^ w_then11g2))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected4 ^^^ (w_then11g0 ^^^ w_then11g2))))
def w_then11g4 : Nat := ((w_then11g0 ^^^ (w_then11g1 ^^^ w_then11g3)) &&& ((w_projected2 ^^^ (w_projected4 ^^^ w_projected5)) ^^^ (w_one ^^^ (w_then11g0 ^^^ w_then11g3))))
def w_then11b0 : Nat := ((w_one ^^^ w_then11g0) ^^^ (w_then11g1 ^^^ (w_then11g3 ^^^ w_then11g4)))
theorem claim93 : force w_one 1 (w_at11b0 ^^^ w_then11b0) = 0 := by decide +kernel
#print axioms claim93
theorem claim94 : covers [w_at11b0] [w_then11b0] = true := by decide +kernel
#print axioms claim94
theorem claim95 : covers [w_at11b0] [w_mask] = false := by decide +kernel
#print axioms claim95
def w_at12g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) &&& (w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at12g1 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_at12g0)) &&& ((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ w_at12g0)))
def w_at12g2 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit3 ^^^ w_xbit4) ^^^ (w_one ^^^ w_at12g1))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at12g3 : Nat := (((w_xbit1 ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ (w_at12g0 ^^^ (w_at12g1 ^^^ w_at12g2))) &&& ((w_xbit0 ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ (w_at12g0 ^^^ (w_at12g1 ^^^ w_at12g2))))
def w_at12g4 : Nat := ((w_xbit2 ^^^ (w_at12g0 ^^^ w_at12g3)) &&& ((w_xbit3 ^^^ w_one) ^^^ (w_at12g0 ^^^ (w_at12g2 ^^^ w_at12g3))))
def w_at12g5 : Nat := ((w_xbit4 ^^^ w_at12g1) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit3 ^^^ w_at12g2) ^^^ (w_at12g3 ^^^ w_at12g4))))
def w_at12g6 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_at12g0 ^^^ (w_at12g2 ^^^ w_at12g5))))
def w_at12b0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_at12g2)) ^^^ (w_at12g3 ^^^ (w_at12g4 ^^^ w_at12g6)))
def w_at12b1 : Nat := ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_at12g0 ^^^ w_at12g6)))
def w_then12g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) &&& (w_projected2 ^^^ (w_projected4 ^^^ w_projected5)))
def w_then12g1 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_then12g0)) &&& ((w_projected1 ^^^ w_projected3) ^^^ (w_projected5 ^^^ w_then12g0)))
def w_then12g2 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected3 ^^^ w_projected4) ^^^ (w_one ^^^ w_then12g1))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_projected5)))
def w_then12g3 : Nat := (((w_projected1 ^^^ (w_projected3 ^^^ w_projected5)) ^^^ (w_then12g0 ^^^ (w_then12g1 ^^^ w_then12g2))) &&& ((w_projected0 ^^^ (w_projected3 ^^^ w_projected5)) ^^^ (w_then12g0 ^^^ (w_then12g1 ^^^ w_then12g2))))
def w_then12g4 : Nat := ((w_projected2 ^^^ (w_then12g0 ^^^ w_then12g3)) &&& ((w_projected3 ^^^ w_one) ^^^ (w_then12g0 ^^^ (w_then12g2 ^^^ w_then12g3))))
def w_then12g5 : Nat := ((w_projected4 ^^^ w_then12g1) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected3 ^^^ w_then12g2) ^^^ (w_then12g3 ^^^ w_then12g4))))
def w_then12g6 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_then12g0 ^^^ (w_then12g2 ^^^ w_then12g5))))
def w_then12b0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_then12g2)) ^^^ (w_then12g3 ^^^ (w_then12g4 ^^^ w_then12g6)))
def w_then12b1 : Nat := ((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_then12g0 ^^^ w_then12g6)))
theorem claim96 : force w_one 1 (w_at12b1 ^^^ w_then12b0) = 0 := by decide +kernel
#print axioms claim96
theorem claim97 : force w_one 1 (w_at12b0 ^^^ w_then12b1) = 0 := by decide +kernel
#print axioms claim97
theorem claim98 : covers [w_at12b0, w_at12b1] [w_then12b0, w_then12b1] = true := by decide +kernel
#print axioms claim98
theorem claim99 : covers [w_at12b0, w_at12b1] [w_mask] = false := by decide +kernel
#print axioms claim99
def w_at13g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) &&& (w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at13g1 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_at13g0)) &&& ((w_xbit1 ^^^ w_xbit2) ^^^ (w_xbit3 ^^^ (w_xbit5 ^^^ w_at13g0))))
def w_at13g2 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_xbit4 ^^^ (w_one ^^^ w_at13g1))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at13g3 : Nat := (((w_xbit1 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit5 ^^^ w_at13g0) ^^^ (w_at13g1 ^^^ w_at13g2))) &&& ((w_xbit0 ^^^ (w_xbit2 ^^^ w_xbit3)) ^^^ ((w_xbit5 ^^^ w_at13g0) ^^^ (w_at13g1 ^^^ w_at13g2))))
def w_at13g4 : Nat := ((w_xbit2 ^^^ (w_at13g0 ^^^ w_at13g3)) &&& ((w_xbit3 ^^^ w_one) ^^^ (w_at13g0 ^^^ (w_at13g2 ^^^ w_at13g3))))
def w_at13g5 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit3 ^^^ (w_xbit4 ^^^ w_at13g1))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit2 ^^^ (w_at13g0 ^^^ w_at13g3))))
def w_at13g6 : Nat := (((w_xbit2 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ (w_one ^^^ w_at13g4))) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_at13g2 ^^^ (w_at13g3 ^^^ w_at13g5))))
def w_at13b0 : Nat := ((w_xbit2 ^^^ w_at13g0) ^^^ (w_at13g2 ^^^ (w_at13g4 ^^^ w_at13g6)))
def w_at13b1 : Nat := ((w_xbit2 ^^^ w_xbit3) ^^^ (w_at13g3 ^^^ w_at13g6))
def w_then13g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) &&& (w_projected2 ^^^ (w_projected4 ^^^ w_projected5)))
def w_then13g1 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_then13g0)) &&& ((w_projected1 ^^^ w_projected2) ^^^ (w_projected3 ^^^ (w_projected5 ^^^ w_then13g0))))
def w_then13g2 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_projected4 ^^^ (w_one ^^^ w_then13g1))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_projected5)))
def w_then13g3 : Nat := (((w_projected1 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected5 ^^^ w_then13g0) ^^^ (w_then13g1 ^^^ w_then13g2))) &&& ((w_projected0 ^^^ (w_projected2 ^^^ w_projected3)) ^^^ ((w_projected5 ^^^ w_then13g0) ^^^ (w_then13g1 ^^^ w_then13g2))))
def w_then13g4 : Nat := ((w_projected2 ^^^ (w_then13g0 ^^^ w_then13g3)) &&& ((w_projected3 ^^^ w_one) ^^^ (w_then13g0 ^^^ (w_then13g2 ^^^ w_then13g3))))
def w_then13g5 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected3 ^^^ (w_projected4 ^^^ w_then13g1))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ (w_then13g0 ^^^ w_then13g3))))
def w_then13g6 : Nat := (((w_projected2 ^^^ w_projected4) ^^^ (w_projected5 ^^^ (w_one ^^^ w_then13g4))) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_then13g2 ^^^ (w_then13g3 ^^^ w_then13g5))))
def w_then13b0 : Nat := ((w_projected2 ^^^ w_then13g0) ^^^ (w_then13g2 ^^^ (w_then13g4 ^^^ w_then13g6)))
def w_then13b1 : Nat := ((w_projected2 ^^^ w_projected3) ^^^ (w_then13g3 ^^^ w_then13g6))
theorem claim100 : force w_one 1 (w_at13b1 ^^^ w_then13b0) = 0 := by decide +kernel
#print axioms claim100
theorem claim101 : force w_one 1 (w_at13b0 ^^^ w_then13b1) = 0 := by decide +kernel
#print axioms claim101
theorem claim102 : covers [w_at13b0, w_at13b1] [w_then13b0, w_then13b1] = true := by decide +kernel
#print axioms claim102
theorem claim103 : covers [w_at13b0, w_at13b1] [w_mask] = false := by decide +kernel
#print axioms claim103
def w_at14g0 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit3 ^^^ (w_xbit5 ^^^ w_one))) &&& (w_xbit3 ^^^ w_xbit4))
def w_at14g1 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ (w_xbit4 ^^^ (w_xbit5 ^^^ w_at14g0))) &&& (w_xbit4 ^^^ (w_xbit5 ^^^ w_one)))
def w_at14g2 : Nat := (((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ (w_one ^^^ w_at14g1))) &&& ((w_xbit1 ^^^ w_xbit3) ^^^ (w_one ^^^ (w_at14g0 ^^^ w_at14g1))))
def w_at14g3 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit5)) ^^^ (w_at14g0 ^^^ (w_at14g1 ^^^ w_at14g2))) &&& ((w_xbit1 ^^^ (w_xbit3 ^^^ w_xbit4)) ^^^ (w_xbit5 ^^^ (w_at14g0 ^^^ w_at14g2))))
def w_at14g4 : Nat := ((w_at14g0 ^^^ (w_at14g1 ^^^ w_at14g3)) &&& ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit3)) ^^^ (w_one ^^^ (w_at14g0 ^^^ w_at14g3))))
def w_at14g5 : Nat := ((w_xbit0 ^^^ w_xbit1) &&& ((w_xbit0 ^^^ w_xbit2) ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at14g6 : Nat := ((((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_xbit5)) ^^^ ((w_one ^^^ w_at14g0) ^^^ (w_at14g1 ^^^ (w_at14g3 ^^^ w_at14g4)))) &&& ((w_xbit0 ^^^ w_xbit3) ^^^ (w_at14g0 ^^^ (w_at14g3 ^^^ w_at14g5))))
def w_at14b0 : Nat := (w_xbit4 ^^^ (w_xbit5 ^^^ w_at14g6))
def w_at14b1 : Nat := (((w_xbit4 ^^^ w_xbit5) ^^^ (w_one ^^^ w_at14g0)) ^^^ ((w_at14g1 ^^^ w_at14g3) ^^^ (w_at14g4 ^^^ w_at14g6)))
def w_then14g0 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected3 ^^^ (w_projected5 ^^^ w_one))) &&& (w_projected3 ^^^ w_projected4))
def w_then14g1 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ (w_projected4 ^^^ (w_projected5 ^^^ w_then14g0))) &&& (w_projected4 ^^^ (w_projected5 ^^^ w_one)))
def w_then14g2 : Nat := (((w_projected1 ^^^ w_projected3) ^^^ (w_projected5 ^^^ (w_one ^^^ w_then14g1))) &&& ((w_projected1 ^^^ w_projected3) ^^^ (w_one ^^^ (w_then14g0 ^^^ w_then14g1))))
def w_then14g3 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected5)) ^^^ (w_then14g0 ^^^ (w_then14g1 ^^^ w_then14g2))) &&& ((w_projected1 ^^^ (w_projected3 ^^^ w_projected4)) ^^^ (w_projected5 ^^^ (w_then14g0 ^^^ w_then14g2))))
def w_then14g4 : Nat := ((w_then14g0 ^^^ (w_then14g1 ^^^ w_then14g3)) &&& ((w_projected0 ^^^ (w_projected1 ^^^ w_projected3)) ^^^ (w_one ^^^ (w_then14g0 ^^^ w_then14g3))))
def w_then14g5 : Nat := ((w_projected0 ^^^ w_projected1) &&& ((w_projected0 ^^^ w_projected2) ^^^ (w_projected4 ^^^ w_projected5)))
def w_then14g6 : Nat := ((((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_projected5)) ^^^ ((w_one ^^^ w_then14g0) ^^^ (w_then14g1 ^^^ (w_then14g3 ^^^ w_then14g4)))) &&& ((w_projected0 ^^^ w_projected3) ^^^ (w_then14g0 ^^^ (w_then14g3 ^^^ w_then14g5))))
def w_then14b0 : Nat := (w_projected4 ^^^ (w_projected5 ^^^ w_then14g6))
def w_then14b1 : Nat := (((w_projected4 ^^^ w_projected5) ^^^ (w_one ^^^ w_then14g0)) ^^^ ((w_then14g1 ^^^ w_then14g3) ^^^ (w_then14g4 ^^^ w_then14g6)))
theorem claim104 : force w_one 1 (w_at14b1 ^^^ w_then14b0) = 0 := by decide +kernel
#print axioms claim104
theorem claim105 : force w_one 1 (w_at14b0 ^^^ w_then14b1) = 0 := by decide +kernel
#print axioms claim105
theorem claim106 : covers [w_at14b0, w_at14b1] [w_then14b0, w_then14b1] = true := by decide +kernel
#print axioms claim106
theorem claim107 : covers [w_at14b0, w_at14b1] [w_mask] = false := by decide +kernel
#print axioms claim107
def w_at15g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) &&& (w_xbit2 ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at15g1 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_at15g0)) &&& ((w_xbit1 ^^^ w_xbit3) ^^^ (w_xbit5 ^^^ w_at15g0)))
def w_at15g2 : Nat := (((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit2)) ^^^ ((w_xbit3 ^^^ w_xbit4) ^^^ (w_one ^^^ w_at15g1))) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_xbit5)))
def w_at15g3 : Nat := (((w_xbit1 ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ (w_at15g0 ^^^ (w_at15g1 ^^^ w_at15g2))) &&& ((w_xbit0 ^^^ (w_xbit3 ^^^ w_xbit5)) ^^^ (w_at15g0 ^^^ (w_at15g1 ^^^ w_at15g2))))
def w_at15g4 : Nat := ((w_xbit2 ^^^ (w_at15g0 ^^^ w_at15g3)) &&& ((w_xbit3 ^^^ w_one) ^^^ (w_at15g0 ^^^ (w_at15g2 ^^^ w_at15g3))))
def w_at15g5 : Nat := (((w_xbit0 ^^^ w_xbit1) ^^^ (w_xbit4 ^^^ w_at15g1)) &&& ((w_xbit2 ^^^ w_xbit4) ^^^ (w_xbit5 ^^^ (w_at15g0 ^^^ w_at15g3))))
def w_at15g6 : Nat := ((w_xbit3 ^^^ w_one) &&& ((w_xbit4 ^^^ (w_xbit5 ^^^ w_at15g0)) ^^^ (w_at15g3 ^^^ (w_at15g4 ^^^ w_at15g5))))
def w_at15b0 : Nat := ((w_xbit3 ^^^ w_at15g0) ^^^ (w_at15g2 ^^^ w_at15g6))
def w_at15b1 : Nat := (w_at15g3 ^^^ (w_at15g4 ^^^ w_at15g6))
def w_then15g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) &&& (w_projected2 ^^^ (w_projected4 ^^^ w_projected5)))
def w_then15g1 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_then15g0)) &&& ((w_projected1 ^^^ w_projected3) ^^^ (w_projected5 ^^^ w_then15g0)))
def w_then15g2 : Nat := (((w_projected0 ^^^ (w_projected1 ^^^ w_projected2)) ^^^ ((w_projected3 ^^^ w_projected4) ^^^ (w_one ^^^ w_then15g1))) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_projected5)))
def w_then15g3 : Nat := (((w_projected1 ^^^ (w_projected3 ^^^ w_projected5)) ^^^ (w_then15g0 ^^^ (w_then15g1 ^^^ w_then15g2))) &&& ((w_projected0 ^^^ (w_projected3 ^^^ w_projected5)) ^^^ (w_then15g0 ^^^ (w_then15g1 ^^^ w_then15g2))))
def w_then15g4 : Nat := ((w_projected2 ^^^ (w_then15g0 ^^^ w_then15g3)) &&& ((w_projected3 ^^^ w_one) ^^^ (w_then15g0 ^^^ (w_then15g2 ^^^ w_then15g3))))
def w_then15g5 : Nat := (((w_projected0 ^^^ w_projected1) ^^^ (w_projected4 ^^^ w_then15g1)) &&& ((w_projected2 ^^^ w_projected4) ^^^ (w_projected5 ^^^ (w_then15g0 ^^^ w_then15g3))))
def w_then15g6 : Nat := ((w_projected3 ^^^ w_one) &&& ((w_projected4 ^^^ (w_projected5 ^^^ w_then15g0)) ^^^ (w_then15g3 ^^^ (w_then15g4 ^^^ w_then15g5))))
def w_then15b0 : Nat := ((w_projected3 ^^^ w_then15g0) ^^^ (w_then15g2 ^^^ w_then15g6))
def w_then15b1 : Nat := (w_then15g3 ^^^ (w_then15g4 ^^^ w_then15g6))
theorem claim108 : force w_one 1 (w_at15b1 ^^^ w_then15b0) = 0 := by decide +kernel
#print axioms claim108
theorem claim109 : force w_one 1 (w_at15b0 ^^^ w_then15b1) = 0 := by decide +kernel
#print axioms claim109
theorem claim110 : covers [w_at15b0, w_at15b1] [w_then15b0, w_then15b1] = true := by decide +kernel
#print axioms claim110
theorem claim111 : covers [w_at15b0, w_at15b1] [w_mask] = false := by decide +kernel
#print axioms claim111
def w_at16g0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_one)) &&& (w_xbit3 ^^^ w_one))
def w_at16g1 : Nat := (w_xbit0 &&& w_at16g0)
def w_at16g2 : Nat := ((w_xbit2 ^^^ w_one) &&& (w_xbit4 ^^^ w_at16g0))
def w_at16g3 : Nat := ((w_xbit4 ^^^ (w_xbit5 ^^^ w_one)) &&& ((w_xbit0 ^^^ w_xbit1) ^^^ (w_one ^^^ w_at16g2)))
def w_at16b0 : Nat := (w_at16g1 ^^^ w_at16g3)
def w_then16g0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_one)) &&& (w_projected3 ^^^ w_one))
def w_then16g1 : Nat := (w_projected0 &&& w_then16g0)
def w_then16g2 : Nat := ((w_projected2 ^^^ w_one) &&& (w_projected4 ^^^ w_then16g0))
def w_then16g3 : Nat := ((w_projected4 ^^^ (w_projected5 ^^^ w_one)) &&& ((w_projected0 ^^^ w_projected1) ^^^ (w_one ^^^ w_then16g2)))
def w_then16b0 : Nat := (w_then16g1 ^^^ w_then16g3)
theorem claim112 : force w_one 1 (w_at16b0 ^^^ w_then16b0) = 0 := by decide +kernel
#print axioms claim112
theorem claim113 : covers [w_at16b0] [w_then16b0] = true := by decide +kernel
#print axioms claim113
theorem claim114 : covers [w_at16b0] [w_mask] = false := by decide +kernel
#print axioms claim114
def w_at17g0 : Nat := (w_xbit2 &&& w_xbit3)
def w_at17g1 : Nat := (w_xbit0 &&& w_xbit4)
def w_at17g2 : Nat := (w_xbit1 &&& w_xbit5)
def w_at17b0 : Nat := ((w_xbit0 ^^^ (w_xbit1 ^^^ w_xbit4)) ^^^ ((w_xbit5 ^^^ w_at17g0) ^^^ (w_at17g1 ^^^ w_at17g2)))
def w_then17g0 : Nat := (w_projected2 &&& w_projected3)
def w_then17g1 : Nat := (w_projected0 &&& w_projected4)
def w_then17g2 : Nat := (w_projected1 &&& w_projected5)
def w_then17b0 : Nat := ((w_projected0 ^^^ (w_projected1 ^^^ w_projected4)) ^^^ ((w_projected5 ^^^ w_then17g0) ^^^ (w_then17g1 ^^^ w_then17g2)))
theorem claim115 : force w_one 1 (w_at17b0 ^^^ w_then17b0) = 0 := by decide +kernel
#print axioms claim115
theorem claim116 : covers [w_at17b0] [w_then17b0] = true := by decide +kernel
#print axioms claim116
theorem claim117 : covers [w_at17b0] [w_mask] = false := by decide +kernel
#print axioms claim117
def w_liveKey : Nat := (((w_projected0 ^^^ (w_projected2 ^^^ w_then9g0)) ^^^ ((w_then9g2 ^^^ w_then9g4) ^^^ (w_then9g5 ^^^ w_then9g6))) ^^^ (((w_projected0 ^^^ w_projected1) ^^^ (w_projected2 ^^^ w_projected3)) &&& (((w_projected1 ^^^ (w_projected4 ^^^ w_projected5)) ^^^ ((w_then9g0 ^^^ w_then9g2) ^^^ (w_then9g3 ^^^ w_then9g5))) ^^^ (w_projected2 &&& ((w_projected0 ^^^ w_projected4) ^^^ (w_projected5 ^^^ (w_then9g1 ^^^ w_then9g2)))))))
theorem claim118 : force w_one 1 (w_nextKey ^^^ w_liveKey) = 0 := by decide +kernel
#print axioms claim118
theorem claim119 : covers [w_at1b0, w_at1b1, w_at9b0, w_at9b1, w_at13b0, w_at13b1, w_at16b0] [w_mask] = true := by decide +kernel
#print axioms claim119
def w_lag0 : Nat := ((spin tap0 1))
def w_lag1 : Nat := ((spin tap1 1))
def w_lag2 : Nat := ((spin tap2 1))
def w_lag3 : Nat := ((spin tap3 1))
def w_lag4 : Nat := ((spin tap4 1))
def w_lag5 : Nat := ((spin tap5 1))
def w_phase9g0 : Nat := ((w_lag0 ^^^ (w_lag1 ^^^ w_one)) &&& ((w_lag0 ^^^ (w_lag1 ^^^ w_lag3)) ^^^ (w_lag4 ^^^ (w_lag5 ^^^ w_one))))
def w_phase9g1 : Nat := (((w_lag1 ^^^ (w_lag2 ^^^ w_lag3)) ^^^ (w_lag4 ^^^ (w_lag5 ^^^ w_one))) &&& ((w_lag4 ^^^ w_lag5) ^^^ (w_one ^^^ w_phase9g0)))
def w_phase9g2 : Nat := ((w_lag0 ^^^ (w_lag1 ^^^ w_lag2)) &&& ((w_lag0 ^^^ w_lag1) ^^^ (w_lag3 ^^^ (w_lag5 ^^^ w_phase9g0))))
def w_phase9g3 : Nat := ((w_lag4 ^^^ (w_lag5 ^^^ w_one)) &&& ((w_lag0 ^^^ w_lag2) ^^^ (w_lag4 ^^^ (w_one ^^^ w_phase9g2))))
def w_phase9g4 : Nat := ((((w_lag0 ^^^ w_lag1) ^^^ (w_lag2 ^^^ w_lag3)) ^^^ ((w_lag4 ^^^ w_lag5) ^^^ (w_one ^^^ (w_phase9g1 ^^^ w_phase9g2)))) &&& ((w_lag3 ^^^ (w_lag4 ^^^ w_one)) ^^^ (w_phase9g1 ^^^ (w_phase9g2 ^^^ w_phase9g3))))
def w_phase9g5 : Nat := (((w_lag0 ^^^ w_lag1) ^^^ (w_lag2 ^^^ (w_lag4 ^^^ w_lag5))) &&& (w_lag3 ^^^ (w_phase9g2 ^^^ w_phase9g4)))
def w_phase9g6 : Nat := ((((w_lag0 ^^^ w_lag1) ^^^ (w_lag2 ^^^ (w_lag3 ^^^ w_lag4))) ^^^ ((w_one ^^^ w_phase9g0) ^^^ (w_phase9g1 ^^^ (w_phase9g2 ^^^ w_phase9g3)))) &&& (((w_lag0 ^^^ w_lag1) ^^^ (w_lag3 ^^^ w_lag5)) ^^^ ((w_phase9g0 ^^^ w_phase9g2) ^^^ (w_phase9g4 ^^^ w_phase9g5))))
def w_phase9b0 : Nat := ((w_lag0 ^^^ (w_lag4 ^^^ w_one)) ^^^ ((w_phase9g1 ^^^ w_phase9g2) ^^^ (w_phase9g4 ^^^ w_phase9g6)))
def w_phase9b1 : Nat := ((w_lag0 ^^^ (w_lag4 ^^^ w_phase9g2)) ^^^ (w_phase9g3 ^^^ (w_phase9g4 ^^^ w_phase9g6)))
theorem claim120 : covers [w_at9b0, w_at9b1] [w_phase9b0, w_phase9b1] = false := by decide +kernel
#print axioms claim120
theorem claim121 : covers [w_at9b0, w_at9b1, w_lift6, w_lift7, w_lift8, w_lift9, w_key] [w_phase9b0, w_phase9b1] = false := by decide +kernel
#print axioms claim121
theorem label1 : [w_at1b0, w_at1b1] = [0xb4963c3630f65c325871d77d01040404772104040454e9110cbab84bbbacb0b178410ceba88e9a9a9b5aebac95dd91d9e1949c859db021c36c7270a5d7687775, 0xa2802088300a380a28a28021efaeaeb889efaeaeb821044124104b044124104841452145051410104a4145248220822144822182200ca281308824a28130882] := by decide +kernel
#print axioms label1
theorem label2 : [w_at2b0] = [0xbebe3e3eb3f6ffb2fafbff7f1ffeeeefffbffeeeefd6f9551efbbcfbffbef1b5fc555efff8dfdb9b9ffefffeddff99fbf5dcbe9dbfb0ebeb7f7af2efff7b7ff7] := by decide +kernel
#print axioms label2
theorem label3 : [w_at3b0] = [0xfea0022aa3547f002afff557054014457fa54014455659551cfbbc73ffb45115580548afe81f8adb9ff2afe01dff89fbf508aa9dbfa0aaa0062aa2aff5427ff7] := by decide +kernel
#print axioms label3
theorem label4 : [w_at4b0] = [0xfab63e3cb3f67f327abea22a0feefeef988feefeef96f14516511479451cf1b464454645409f9bdb9eec454cc8a299f3d59cb69db790abe36e78f2aaa23b28a2] := by decide +kernel
#print axioms label4
theorem label5 : [w_at5b0] = [0xa2802088300a380a28a28021efaeaeb889efaeaeb821044124104b044124104841452145051410104a4145248220822144822182200ca281308824a28130882] := by decide +kernel
#print axioms label5
theorem label6 : [w_at6b0] = [0x4549c1c34c0980cd85455dd5f01111506770111150690c1049afeb86bae30f4b991019babf6064656113bab33f5d6e0c2a6b496a486f541c91870d555dc4d75d] := by decide +kernel
#print axioms label6
theorem label7 : [w_at7b0] = [0x415ffdd55cab80ffd5040aa8fabffbfa805abffbfaa9a4004305438c004bafeaa550175017e07565600d501fea007e040aff556a405f555ff9d55d500abd8008] := by decide +kernel
#print axioms label7
theorem label8 : [w_at8b0] = [0xffe9c3ebef5dffcdaffffdd7f55115157ff55115157f5d555dfefff7fff75e5fd91559bfff7feefefff3bff337ffe7ffff63ebf7ffeffebc97afaffffdc6ffff] := by decide +kernel
#print axioms label8
theorem label9 : [w_at9b0, w_at9b1] = [0xdf018321ac4de54ca45b11931401150421940115042951054cdc99f105445c180114099c8878acfcb8a114013193a597bc2183a1d3e84a109224ac8b118664ec, 0x20e840ca43101a810ba4ec44e15000115e61500011560c5011226606fab30247d8015023770742024752abf2066c4268434268562c07b4ac058b0374ec409b13] := by decide +kernel
#print axioms label9
theorem label10 : [w_at10b0, w_at10b1] = [0x952181292f4dc64c86d531911041050529104105052b41415c9c9dc141541c1c01104998c869acbcbc01104131b1a5b5a821a1b1f1e8c030902c2e8131846c6e, 0x6ac842c2c0103981292acc46e510101056e5101010541c1401626236bea34243d80510273716424243f2afb2064e424a57424a460e073e8c0783817ecc429391] := by decide +kernel
#print axioms label10
theorem label11 : [w_at11b0] = [0xfbfffffdffffffffffbeaaaaffffffbf98dfffffbfbff545575457fd455ffefee555575557fffffefeed555fe2a2f7f7dff7f7f7f7dffffffffdfffaaabfa8aa] := by decide +kernel
#print axioms label11
theorem label12 : [w_at12b0, w_at12b1] = [0x6b99bb119c1b39ce6c2a88aa0d99d98890873373223d100442440130044acc88c145134510b6676622e1451be00234465df1132446482b99af44cc6a88af0088, 0x906644ec63e4c63193942200f26626370858cc8c9d82e541151056cd411532762410441047499898dc0c104402a0c3b18206e4d3b197d46650b933902210a822] := by decide +kernel
#print axioms label12
theorem label13 : [w_at13b0, w_at13b1] = [0x60f8f8d8571b1acb4ba0a8a8a37332331809d9989996044011004404401b82c4c541514150a766626645415ba220166443f270166440a5adadc94260a8bc8802, 0x9b070725a8e4e534b41e02025c8ccd8c80d626672629f105465413f905447c3a201406140758999c98a814044082e1939c0587e1939f5a525234bd9a020320a8] := by decide +kernel
#print axioms label13
theorem label14 : [w_at14b0, w_at14b1] = [0xda4646e4e0e4e531b11a0202f626363600dc8c9c9c80f505055052fd0505727224140414075898d8d8ac14040282c3939606c6c393975e4652b1b19a0212a0a0, 0x21b9b9191f1b1ace4ea4a8a809d9c98998037363233f004052040500405a8c8cc141534150a767262641415be020346449f131346448a1b9ad4c4e60a8ad080a] := by decide +kernel
#print axioms label14
theorem label15 : [w_at15b0, w_at15b1] = [0x61af850d0fb91afc1ea0aa80037733231809dd9989bfa0405004050840522c2ce501550150277666264d015720202464496525346458a0fac51c1e60aa94080a, 0x9a507af0f046e503e11e002afc88cc9c80d6226636005505075052f5050dd2d20054025407d88998d8a05408c282d3939692d2c393875f053ae1e19a002ba0a0] := by decide +kernel
#print axioms label15
theorem label16 : [w_at16b0] = [0x4e20020a8300230022ce20020eeafaabca8eeafaabc2105412400432feb04005040442044011014005a6aee0402a002a34002a102a208a20020a820a20130a82] := by decide +kernel
#print axioms label16
theorem label17 : [w_at17b0] = [0xb4963c3630f65c325871d77d01040404772104040454e9110cbab84bbbacb0b178410ceba88e9a9a9b5aebac95dd91d9e1949c859db021c36c7270a5d7687775] := by decide +kernel
#print axioms label17
end Joint19
