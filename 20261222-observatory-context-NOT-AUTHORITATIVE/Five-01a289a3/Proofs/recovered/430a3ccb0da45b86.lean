import Cover
/-! An explicit common refinement of the 17 commuting families and
the 85 three-cycles. Orthogonality is measured by Cover.polar. -/
namespace Cover
namespace Tower
set_option maxRecDepth 40000
set_option maxHeartbeats 16000000

def J (x : Nat) := ((x &&& 51) <<< 2) ^^^ (x &&& 204) ^^^ ((x &&& 204) >>> 2)
def cycles (l : Table) :=
  l.all fun (x,y) => J x == y && J y == x ^^^ y && J (x ^^^ y) == x
def commutes (l : Table) :=
  (points l).all fun x => (points l).all fun y => polar x y == 0
def closed (l : Table) :=
  (points l).all fun x => (points l).all fun y => x == y || (points l).contains (x ^^^ y)

def groups : List Table := [
  [(1,4), (16,64), (17,68), (20,69), (21,65)],
  [(25,78), (37,129), (60,207), (107,214), (114,152)],
  [(31,67), (39,137), (56,202), (100,213), (123,150)],
  [(7,9), (96,208), (103,217), (105,222), (110,215)],
  [(28,79), (41,142), (53,193), (102,221), (122,146)],
  [(26,66), (46,135), (52,197), (108,223), (118,157)],
  [(27,70), (36,133), (63,195), (98,216), (121,158)],
  [(19,76), (33,132), (50,200), (109,219), (126,151)],
  [(24,74), (47,131), (55,201), (101,209), (125,155)],
  [(3,12), (112,144), (115,156), (124,159), (127,147)],
  [(6,13), (48,192), (54,205), (59,198), (61,203)],
  [(30,71), (45,139), (51,204), (106,210), (116,149)],
  [(23,73), (38,141), (49,196), (111,211), (120,154)],
  [(18,72), (43,134), (57,206), (99,220), (113,148)],
  [(29,75), (35,140), (62,199), (104,218), (117,145)],
  [(22,77), (44,143), (58,194), (97,212), (119,153)],
  [(2,8), (32,128), (34,136), (40,138), (42,130)]]

theorem refinement :
    groups.length = 17 ∧
    (groups.all fun l => l.length == 5 && cycles l && commutes l && closed l) = true ∧
    Valid groups.flatten ∧ active groups.flatten = 0 := by
  refine ⟨rfl,by decide +kernel,?_,by decide +kernel⟩
  have h : bucket 8 (points groups.flatten) = List.range' 1 255 := by decide +kernel
  unfold Valid
  exact h ▸ (bucket_perm (points groups.flatten) 8).symm

theorem product : 17 * 5 = 85 ∧ 17 * 5 * 3 = 255 := by decide +kernel
end Tower
end Cover
#print axioms Cover.Tower.refinement
