import ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace RestrictionAudit
set_option maxHeartbeats 40000000
set_option maxRecDepth 8000
def table (n : Nat) (a b c : G) : Nat :=
  (n >>> ((a.val%8)*64+(b.val%8)*8+c.val%8)) % 2

def P00 (g : G) : Bool := aa g == (0 * (g.val%2) + 0 * (g.val/2%2)) % 2
theorem certP00 : halfTriv gmul om P00 (table 0) = true := by decide +kernel
def P01 (g : G) : Bool := aa g == (0 * (g.val%2) + 1 * (g.val/2%2)) % 2
theorem certP01 : halfTriv gmul om P01 (table 6954792203162520763212379668367954419865326032605012457413163942587915659775881968404960079467279682391934075451148466231059627800457554727851508644184064) = true := by decide +kernel
def P10 (g : G) : Bool := aa g == (1 * (g.val%2) + 0 * (g.val/2%2)) % 2
theorem certP10 : halfTriv gmul om P10 (table 7122952307010008374817637325003505618367121193072066768254441139140826803126772524988221139003825219983952790645595676730293726074379473042805453987250176) = true := by decide +kernel
def P11 (g : G) : Bool := aa g == (1 * (g.val%2) + 1 * (g.val/2%2)) % 2
theorem certP11 : halfTriv gmul om P11 (table 8938565897800532305032287205923368410790924990202173250273322983831407622160248852223475600580263073444323164502156977473285740575135249937664389293277184) = true := by decide +kernel

theorem restriction (A : G → Bool) (h0 : A 0 = true)
    (cl : ∀ a b, A a = true → A b = true → A (gmul a b) = true) :
    TrivialOn gmul A (half4 om) ↔ A ≠ univ := by
  constructor
  · intro ht h
    subst A
    exact not_coboundary ht
  intro proper
  by_cases h1 : A 1 = true
  · skip
    have h4 : A 4 = true := cl 1 1 h1 h1
    have h5 : A 5 = true := cl 1 4 h1 h4
    by_cases h2 : A 2 = true
    · skip
      have h3 : A 3 = true := cl 1 2 h1 h2
      have h6 : A 6 = true := cl 1 3 h1 h3
      have h7 : A 7 = true := cl 1 6 h1 h6
      by_cases h8 : A 8 = true
      · skip
        have h9 : A 9 = true := cl 1 8 h1 h8
        have h12 : A 12 = true := cl 1 9 h1 h9
        have h13 : A 13 = true := cl 1 12 h1 h12
        have h10 : A 10 = true := cl 2 8 h2 h8
        have h15 : A 15 = true := cl 2 9 h2 h9
        have h14 : A 14 = true := cl 2 12 h2 h12
        have h11 : A 11 = true := cl 2 13 h2 h13
        exfalso
        apply proper
        funext g
        have all : ∀ t : G, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨ t = 14 ∨ t = 15 := by decide
        rcases all g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h0
        · exact h1
        · exact h2
        · exact h3
        · exact h4
        · exact h5
        · exact h6
        · exact h7
        · exact h8
        · exact h9
        · exact h10
        · exact h11
        · exact h12
        · exact h13
        · exact h14
        · exact h15
      have n8 := h8
      have n13 : A 13 ≠ true := fun u => n8 (cl 1 13 h1 u)
      have n14 : A 14 ≠ true := fun u => n8 (cl 2 14 h2 u)
      have n15 : A 15 ≠ true := fun u => n13 (cl 2 15 h2 u)
      have n10 : A 10 ≠ true := fun u => n13 (cl 3 10 h3 u)
      have n12 : A 12 ≠ true := fun u => n15 (cl 3 12 h3 u)
      have n9 : A 9 ≠ true := fun u => n13 (cl 4 9 h4 u)
      have n11 : A 11 ≠ true := fun u => n15 (cl 4 11 h4 u)
      refine trivial_of_halfTriv gmul om P00 A (table 0) ?_ certP00
      intro g hg
      have cover : ∀ t : G, t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨ t = 14 ∨ t = 15 ∨ P00 t = true := by decide
      rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
      · exact (n8 hg).elim
      · exact (n9 hg).elim
      · exact (n10 hg).elim
      · exact (n11 hg).elim
      · exact (n12 hg).elim
      · exact (n13 hg).elim
      · exact (n14 hg).elim
      · exact (n15 hg).elim
      · exact ok
    have n2 := h2
    have n7 : A 7 ≠ true := fun u => n2 (cl 1 7 h1 u)
    have n3 : A 3 ≠ true := fun u => n7 (cl 4 3 h4 u)
    have n6 : A 6 ≠ true := fun u => n2 (cl 4 6 h4 u)
    by_cases h8 : A 8 = true
    · skip
      have h9 : A 9 = true := cl 1 8 h1 h8
      have h12 : A 12 = true := cl 1 9 h1 h9
      have h13 : A 13 = true := cl 1 12 h1 h12
      have n10 : A 10 ≠ true := fun u => n2 (cl 8 10 h8 u)
      have n11 : A 11 ≠ true := fun u => n3 (cl 8 11 h8 u)
      have n14 : A 14 ≠ true := fun u => n6 (cl 8 14 h8 u)
      have n15 : A 15 ≠ true := fun u => n7 (cl 8 15 h8 u)
      refine trivial_of_halfTriv gmul om Mi A (fun _ _ _ => 0) ?_ restrict_i
      intro g hg
      have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 10 ∨ t = 11 ∨ t = 14 ∨ t = 15 ∨ Mi t = true := by decide
      rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
      · exact (n2 hg).elim
      · exact (n3 hg).elim
      · exact (n6 hg).elim
      · exact (n7 hg).elim
      · exact (n10 hg).elim
      · exact (n11 hg).elim
      · exact (n14 hg).elim
      · exact (n15 hg).elim
      · exact ok
    have n8 := h8
    have n13 : A 13 ≠ true := fun u => n8 (cl 1 13 h1 u)
    have n9 : A 9 ≠ true := fun u => n13 (cl 4 9 h4 u)
    have n12 : A 12 ≠ true := fun u => n8 (cl 4 12 h4 u)
    refine trivial_of_halfTriv gmul om P01 A (table 6954792203162520763212379668367954419865326032605012457413163942587915659775881968404960079467279682391934075451148466231059627800457554727851508644184064) ?_ certP01
    intro g hg
    have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 12 ∨ t = 13 ∨ P01 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n2 hg).elim
    · exact (n3 hg).elim
    · exact (n6 hg).elim
    · exact (n7 hg).elim
    · exact (n8 hg).elim
    · exact (n9 hg).elim
    · exact (n12 hg).elim
    · exact (n13 hg).elim
    · exact ok
  have n1 := h1
  by_cases h2 : A 2 = true
  · skip
    have h4 : A 4 = true := cl 2 2 h2 h2
    have n3 : A 3 ≠ true := fun u => n1 (cl 2 3 h2 u)
    have h6 : A 6 = true := cl 2 4 h2 h4
    have n5 : A 5 ≠ true := fun u => n3 (cl 2 5 h2 u)
    have n7 : A 7 ≠ true := fun u => n5 (cl 2 7 h2 u)
    by_cases h8 : A 8 = true
    · skip
      have h10 : A 10 = true := cl 2 8 h2 h8
      have h12 : A 12 = true := cl 2 10 h2 h10
      have h14 : A 14 = true := cl 2 12 h2 h12
      have n9 : A 9 ≠ true := fun u => n1 (cl 8 9 h8 u)
      have n11 : A 11 ≠ true := fun u => n3 (cl 8 11 h8 u)
      have n13 : A 13 ≠ true := fun u => n5 (cl 8 13 h8 u)
      have n15 : A 15 ≠ true := fun u => n7 (cl 8 15 h8 u)
      refine trivial_of_halfTriv gmul om Mj A (fun _ _ _ => 0) ?_ restrict_j
      intro g hg
      have cover : ∀ t : G, t = 1 ∨ t = 3 ∨ t = 5 ∨ t = 7 ∨ t = 9 ∨ t = 11 ∨ t = 13 ∨ t = 15 ∨ Mj t = true := by decide
      rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
      · exact (n1 hg).elim
      · exact (n3 hg).elim
      · exact (n5 hg).elim
      · exact (n7 hg).elim
      · exact (n9 hg).elim
      · exact (n11 hg).elim
      · exact (n13 hg).elim
      · exact (n15 hg).elim
      · exact ok
    have n8 := h8
    have n14 : A 14 ≠ true := fun u => n8 (cl 2 14 h2 u)
    have n10 : A 10 ≠ true := fun u => n14 (cl 4 10 h4 u)
    have n12 : A 12 ≠ true := fun u => n8 (cl 4 12 h4 u)
    refine trivial_of_halfTriv gmul om P10 A (table 7122952307010008374817637325003505618367121193072066768254441139140826803126772524988221139003825219983952790645595676730293726074379473042805453987250176) ?_ certP10
    intro g hg
    have cover : ∀ t : G, t = 1 ∨ t = 3 ∨ t = 5 ∨ t = 7 ∨ t = 8 ∨ t = 10 ∨ t = 12 ∨ t = 14 ∨ P10 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n1 hg).elim
    · exact (n3 hg).elim
    · exact (n5 hg).elim
    · exact (n7 hg).elim
    · exact (n8 hg).elim
    · exact (n10 hg).elim
    · exact (n12 hg).elim
    · exact (n14 hg).elim
    · exact ok
  have n2 := h2
  by_cases h8 : A 8 = true
  · skip
    have n9 : A 9 ≠ true := fun u => n1 (cl 8 9 h8 u)
    have n10 : A 10 ≠ true := fun u => n2 (cl 8 10 h8 u)
    by_cases h11 : A 11 = true
    · skip
      have h3 : A 3 = true := cl 8 11 h8 h11
      have h12 : A 12 = true := cl 11 3 h11 h3
      have n6 : A 6 ≠ true := fun u => n9 (cl 11 6 h11 u)
      have h4 : A 4 = true := cl 11 11 h11 h11
      have h7 : A 7 = true := cl 11 12 h11 h12
      have n13 : A 13 ≠ true := fun u => n6 (cl 11 13 h11 u)
      have n14 : A 14 ≠ true := fun u => n1 (cl 11 14 h11 u)
      have h15 : A 15 = true := cl 12 3 h12 h3
      have n5 : A 5 ≠ true := fun u => n9 (cl 12 5 h12 u)
      refine trivial_of_halfTriv gmul om Mk A ek ?_ restrict_k
      intro g hg
      have cover : ∀ t : G, t = 1 ∨ t = 2 ∨ t = 5 ∨ t = 6 ∨ t = 9 ∨ t = 10 ∨ t = 13 ∨ t = 14 ∨ Mk t = true := by decide
      rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
      · exact (n1 hg).elim
      · exact (n2 hg).elim
      · exact (n5 hg).elim
      · exact (n6 hg).elim
      · exact (n9 hg).elim
      · exact (n10 hg).elim
      · exact (n13 hg).elim
      · exact (n14 hg).elim
      · exact ok
    have n11 := h11
    have n3 : A 3 ≠ true := fun u => n11 (cl 8 3 h8 u)
    by_cases h4 : A 4 = true
    · skip
      have n5 : A 5 ≠ true := fun u => n1 (cl 4 5 h4 u)
      have n6 : A 6 ≠ true := fun u => n2 (cl 4 6 h4 u)
      have n7 : A 7 ≠ true := fun u => n3 (cl 4 7 h4 u)
      have h12 : A 12 = true := cl 4 8 h4 h8
      have n13 : A 13 ≠ true := fun u => n9 (cl 4 13 h4 u)
      have n14 : A 14 ≠ true := fun u => n10 (cl 4 14 h4 u)
      have n15 : A 15 ≠ true := fun u => n11 (cl 4 15 h4 u)
      refine trivial_of_halfTriv gmul om Mi A (fun _ _ _ => 0) ?_ restrict_i
      intro g hg
      have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 10 ∨ t = 11 ∨ t = 14 ∨ t = 15 ∨ Mi t = true := by decide
      rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
      · exact (n2 hg).elim
      · exact (n3 hg).elim
      · exact (n6 hg).elim
      · exact (n7 hg).elim
      · exact (n10 hg).elim
      · exact (n11 hg).elim
      · exact (n14 hg).elim
      · exact (n15 hg).elim
      · exact ok
    have n4 := h4
    have n12 : A 12 ≠ true := fun u => n4 (cl 8 12 h8 u)
    by_cases h5 : A 5 = true
    · skip
      have h4 : A 4 = true := cl 5 5 h5 h5
      have n5 : A 5 ≠ true := fun u => n4 (cl 5 5 h5 u)
      have n6 : A 6 ≠ true := fun u => n3 (cl 5 6 h5 u)
      have n7 : A 7 ≠ true := fun u => n6 (cl 5 7 h5 u)
      have h13 : A 13 = true := cl 5 8 h5 h8
      have h12 : A 12 = true := cl 5 13 h5 h13
      have n13 : A 13 ≠ true := fun u => n12 (cl 5 13 h5 u)
      have n14 : A 14 ≠ true := fun u => n11 (cl 5 14 h5 u)
      have n15 : A 15 ≠ true := fun u => n14 (cl 5 15 h5 u)
      have n0 : A 0 ≠ true := fun u => n12 (cl 12 0 h12 u)
      have h9 : A 9 = true := cl 12 5 h12 h5
      have n8 : A 8 ≠ true := fun u => n4 (cl 12 8 h12 u)
      have h1 : A 1 = true := cl 12 13 h12 h13
      exact (n0 h0).elim
    have n5 := h5
    have n13 : A 13 ≠ true := fun u => n5 (cl 8 13 h8 u)
    by_cases h6 : A 6 = true
    · skip
      have h4 : A 4 = true := cl 6 6 h6 h6
      have n6 : A 6 ≠ true := fun u => n4 (cl 6 6 h6 u)
      have n7 : A 7 ≠ true := fun u => n1 (cl 6 7 h6 u)
      have h14 : A 14 = true := cl 6 8 h6 h8
      have h12 : A 12 = true := cl 6 14 h6 h14
      have n14 : A 14 ≠ true := fun u => n12 (cl 6 14 h6 u)
      have n15 : A 15 ≠ true := fun u => n9 (cl 6 15 h6 u)
      have n0 : A 0 ≠ true := fun u => n12 (cl 12 0 h12 u)
      have h10 : A 10 = true := cl 12 6 h12 h6
      have n8 : A 8 ≠ true := fun u => n4 (cl 12 8 h12 u)
      have h2 : A 2 = true := cl 12 14 h12 h14
      exact (n0 h0).elim
    have n6 := h6
    have n14 : A 14 ≠ true := fun u => n6 (cl 8 14 h8 u)
    refine trivial_of_halfTriv gmul om Mk A ek ?_ restrict_k
    intro g hg
    have cover : ∀ t : G, t = 1 ∨ t = 2 ∨ t = 5 ∨ t = 6 ∨ t = 9 ∨ t = 10 ∨ t = 13 ∨ t = 14 ∨ Mk t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n1 hg).elim
    · exact (n2 hg).elim
    · exact (n5 hg).elim
    · exact (n6 hg).elim
    · exact (n9 hg).elim
    · exact (n10 hg).elim
    · exact (n13 hg).elim
    · exact (n14 hg).elim
    · exact ok
  have n8 := h8
  by_cases h9 : A 9 = true
  · skip
    have n5 : A 5 ≠ true := fun u => n8 (cl 9 5 h9 u)
    have h4 : A 4 = true := cl 9 9 h9 h9
    have n12 : A 12 ≠ true := fun u => n5 (cl 9 12 h9 u)
    have n15 : A 15 ≠ true := fun u => n2 (cl 9 15 h9 u)
    have n6 : A 6 ≠ true := fun u => n2 (cl 4 6 h4 u)
    have h13 : A 13 = true := cl 4 9 h4 h9
    have n11 : A 11 ≠ true := fun u => n15 (cl 4 11 h4 u)
    refine trivial_of_halfTriv gmul om P11 A (table 8938565897800532305032287205923368410790924990202173250273322983831407622160248852223475600580263073444323164502156977473285740575135249937664389293277184) ?_ certP11
    intro g hg
    have cover : ∀ t : G, t = 1 ∨ t = 2 ∨ t = 5 ∨ t = 6 ∨ t = 8 ∨ t = 11 ∨ t = 12 ∨ t = 15 ∨ P11 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n1 hg).elim
    · exact (n2 hg).elim
    · exact (n5 hg).elim
    · exact (n6 hg).elim
    · exact (n8 hg).elim
    · exact (n11 hg).elim
    · exact (n12 hg).elim
    · exact (n15 hg).elim
    · exact ok
  have n9 := h9
  by_cases h10 : A 10 = true
  · skip
    have n3 : A 3 ≠ true := fun u => n9 (cl 10 3 h10 u)
    have n6 : A 6 ≠ true := fun u => n8 (cl 10 6 h10 u)
    have h4 : A 4 = true := cl 10 10 h10 h10
    have n11 : A 11 ≠ true := fun u => n1 (cl 10 11 h10 u)
    have n12 : A 12 ≠ true := fun u => n6 (cl 10 12 h10 u)
    have n13 : A 13 ≠ true := fun u => n3 (cl 10 13 h10 u)
    have n5 : A 5 ≠ true := fun u => n1 (cl 4 5 h4 u)
    have n7 : A 7 ≠ true := fun u => n3 (cl 4 7 h4 u)
    have h14 : A 14 = true := cl 4 10 h4 h10
    have n15 : A 15 ≠ true := fun u => n11 (cl 4 15 h4 u)
    refine trivial_of_halfTriv gmul om P01 A (table 6954792203162520763212379668367954419865326032605012457413163942587915659775881968404960079467279682391934075451148466231059627800457554727851508644184064) ?_ certP01
    intro g hg
    have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 12 ∨ t = 13 ∨ P01 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n2 hg).elim
    · exact (n3 hg).elim
    · exact (n6 hg).elim
    · exact (n7 hg).elim
    · exact (n8 hg).elim
    · exact (n9 hg).elim
    · exact (n12 hg).elim
    · exact (n13 hg).elim
    · exact ok
  have n10 := h10
  by_cases h11 : A 11 = true
  · skip
    have n6 : A 6 ≠ true := fun u => n9 (cl 11 6 h11 u)
    have n7 : A 7 ≠ true := fun u => n8 (cl 11 7 h11 u)
    have h4 : A 4 = true := cl 11 11 h11 h11
    have n12 : A 12 ≠ true := fun u => n7 (cl 11 12 h11 u)
    have n13 : A 13 ≠ true := fun u => n6 (cl 11 13 h11 u)
    have n14 : A 14 ≠ true := fun u => n1 (cl 11 14 h11 u)
    have n3 : A 3 ≠ true := fun u => n7 (cl 4 3 h4 u)
    have n5 : A 5 ≠ true := fun u => n1 (cl 4 5 h4 u)
    have h15 : A 15 = true := cl 4 11 h4 h11
    refine trivial_of_halfTriv gmul om P01 A (table 6954792203162520763212379668367954419865326032605012457413163942587915659775881968404960079467279682391934075451148466231059627800457554727851508644184064) ?_ certP01
    intro g hg
    have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 12 ∨ t = 13 ∨ P01 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n2 hg).elim
    · exact (n3 hg).elim
    · exact (n6 hg).elim
    · exact (n7 hg).elim
    · exact (n8 hg).elim
    · exact (n9 hg).elim
    · exact (n12 hg).elim
    · exact (n13 hg).elim
    · exact ok
  have n11 := h11
  by_cases h3 : A 3 = true
  · skip
    have h4 : A 4 = true := cl 3 3 h3 h3
    have h7 : A 7 = true := cl 3 4 h3 h4
    have n6 : A 6 ≠ true := fun u => n1 (cl 3 6 h3 u)
    have n14 : A 14 ≠ true := fun u => n9 (cl 3 14 h3 u)
    have n15 : A 15 ≠ true := fun u => n8 (cl 3 15 h3 u)
    have n5 : A 5 ≠ true := fun u => n1 (cl 4 5 h4 u)
    have n12 : A 12 ≠ true := fun u => n8 (cl 4 12 h4 u)
    have n13 : A 13 ≠ true := fun u => n9 (cl 4 13 h4 u)
    refine trivial_of_halfTriv gmul om P00 A (table 0) ?_ certP00
    intro g hg
    have cover : ∀ t : G, t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨ t = 14 ∨ t = 15 ∨ P00 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n8 hg).elim
    · exact (n9 hg).elim
    · exact (n10 hg).elim
    · exact (n11 hg).elim
    · exact (n12 hg).elim
    · exact (n13 hg).elim
    · exact (n14 hg).elim
    · exact (n15 hg).elim
    · exact ok
  have n3 := h3
  by_cases h4 : A 4 = true
  · skip
    have n5 : A 5 ≠ true := fun u => n1 (cl 4 5 h4 u)
    have n6 : A 6 ≠ true := fun u => n2 (cl 4 6 h4 u)
    have n7 : A 7 ≠ true := fun u => n3 (cl 4 7 h4 u)
    have n12 : A 12 ≠ true := fun u => n8 (cl 4 12 h4 u)
    have n13 : A 13 ≠ true := fun u => n9 (cl 4 13 h4 u)
    have n14 : A 14 ≠ true := fun u => n10 (cl 4 14 h4 u)
    have n15 : A 15 ≠ true := fun u => n11 (cl 4 15 h4 u)
    refine trivial_of_halfTriv gmul om P00 A (table 0) ?_ certP00
    intro g hg
    have cover : ∀ t : G, t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨ t = 14 ∨ t = 15 ∨ P00 t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n8 hg).elim
    · exact (n9 hg).elim
    · exact (n10 hg).elim
    · exact (n11 hg).elim
    · exact (n12 hg).elim
    · exact (n13 hg).elim
    · exact (n14 hg).elim
    · exact (n15 hg).elim
    · exact ok
  have n4 := h4
  by_cases h5 : A 5 = true
  · skip
    have h4 : A 4 = true := cl 5 5 h5 h5
    have n5 : A 5 ≠ true := fun u => n4 (cl 5 5 h5 u)
    have n6 : A 6 ≠ true := fun u => n3 (cl 5 6 h5 u)
    have n7 : A 7 ≠ true := fun u => n6 (cl 5 7 h5 u)
    have n12 : A 12 ≠ true := fun u => n9 (cl 5 12 h5 u)
    have n13 : A 13 ≠ true := fun u => n12 (cl 5 13 h5 u)
    have n14 : A 14 ≠ true := fun u => n11 (cl 5 14 h5 u)
    have n15 : A 15 ≠ true := fun u => n14 (cl 5 15 h5 u)
    have n0 : A 0 ≠ true := fun u => n4 (cl 4 0 h4 u)
    have h1 : A 1 = true := cl 4 5 h4 h5
    exact (n0 h0).elim
  have n5 := h5
  by_cases h6 : A 6 = true
  · skip
    have h4 : A 4 = true := cl 6 6 h6 h6
    have n6 : A 6 ≠ true := fun u => n4 (cl 6 6 h6 u)
    have n7 : A 7 ≠ true := fun u => n1 (cl 6 7 h6 u)
    have n12 : A 12 ≠ true := fun u => n10 (cl 6 12 h6 u)
    have n14 : A 14 ≠ true := fun u => n12 (cl 6 14 h6 u)
    have n15 : A 15 ≠ true := fun u => n9 (cl 6 15 h6 u)
    have n0 : A 0 ≠ true := fun u => n4 (cl 4 0 h4 u)
    have h2 : A 2 = true := cl 4 6 h4 h6
    have n13 : A 13 ≠ true := fun u => n9 (cl 4 13 h4 u)
    exact (n0 h0).elim
  have n6 := h6
  by_cases h7 : A 7 = true
  · skip
    have h4 : A 4 = true := cl 7 7 h7 h7
    have n7 : A 7 ≠ true := fun u => n4 (cl 7 7 h7 u)
    have n12 : A 12 ≠ true := fun u => n11 (cl 7 12 h7 u)
    have n13 : A 13 ≠ true := fun u => n10 (cl 7 13 h7 u)
    have n14 : A 14 ≠ true := fun u => n13 (cl 7 14 h7 u)
    have n15 : A 15 ≠ true := fun u => n12 (cl 7 15 h7 u)
    have n0 : A 0 ≠ true := fun u => n4 (cl 4 0 h4 u)
    have h3 : A 3 = true := cl 4 7 h4 h7
    exact (n0 h0).elim
  have n7 := h7
  by_cases h12 : A 12 = true
  · skip
    have n13 : A 13 ≠ true := fun u => n1 (cl 12 13 h12 u)
    have n14 : A 14 ≠ true := fun u => n2 (cl 12 14 h12 u)
    have n15 : A 15 ≠ true := fun u => n3 (cl 12 15 h12 u)
    refine trivial_of_halfTriv gmul om Mi A (fun _ _ _ => 0) ?_ restrict_i
    intro g hg
    have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 10 ∨ t = 11 ∨ t = 14 ∨ t = 15 ∨ Mi t = true := by decide
    rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
    · exact (n2 hg).elim
    · exact (n3 hg).elim
    · exact (n6 hg).elim
    · exact (n7 hg).elim
    · exact (n10 hg).elim
    · exact (n11 hg).elim
    · exact (n14 hg).elim
    · exact (n15 hg).elim
    · exact ok
  have n12 := h12
  by_cases h13 : A 13 = true
  · skip
    have h4 : A 4 = true := cl 13 13 h13 h13
    have n13 : A 13 ≠ true := fun u => n4 (cl 13 13 h13 u)
    have n14 : A 14 ≠ true := fun u => n3 (cl 13 14 h13 u)
    have n15 : A 15 ≠ true := fun u => n6 (cl 13 15 h13 u)
    have n0 : A 0 ≠ true := fun u => n4 (cl 4 0 h4 u)
    have h9 : A 9 = true := cl 4 13 h4 h13
    exact (n0 h0).elim
  have n13 := h13
  refine trivial_of_halfTriv gmul om P01 A (table 6954792203162520763212379668367954419865326032605012457413163942587915659775881968404960079467279682391934075451148466231059627800457554727851508644184064) ?_ certP01
  intro g hg
  have cover : ∀ t : G, t = 2 ∨ t = 3 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 12 ∨ t = 13 ∨ P01 t = true := by decide
  rcases cover g with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | ok
  · exact (n2 hg).elim
  · exact (n3 hg).elim
  · exact (n6 hg).elim
  · exact (n7 hg).elim
  · exact (n8 hg).elim
  · exact (n9 hg).elim
  · exact (n12 hg).elim
  · exact (n13 hg).elim
  · exact ok
#print axioms restriction
end RestrictionAudit

namespace RestrictionAudit
def imageFull (A : G → Bool) : Prop :=
  ∀ t : Fin 8, ∃ g : G, A g = true ∧ g.val%4 + 4 * aa g = t.val

theorem full_iff (A : G → Bool) (h0 : A 0 = true)
    (cl : ∀ a b, A a = true → A b = true → A (gmul a b) = true) :
    ¬ TrivialOn gmul A (half4 om) ↔ imageFull A := by
  rw [restriction A h0 cl, Classical.not_not]
  constructor
  · intro h
    subst A
    unfold imageFull
    decide +kernel
  intro sur
  have pair : ∀ g : G, A g = true ∨ A (gmul 4 g) = true := by
    have lift : ∀ g h : G, h.val%4 + 4 * aa h = g.val%4 + 4 * aa g →
        h = g ∨ h = gmul 4 g := by decide +kernel
    intro g
    have bound : ∀ g : G, g.val%4 + 4 * aa g < 8 := by decide +kernel
    obtain ⟨h, hh, he⟩ := sur ⟨_, bound g⟩
    rcases lift g h he with rfl | rfl
    · exact Or.inl hh
    · exact Or.inr hh
  have sign : A 4 = true := by
    rcases pair 1 with h | h
    · exact cl 1 1 h h
    · exact cl 5 5 h h
  have cancel : ∀ g, gmul 4 (gmul 4 g) = g := by decide +kernel
  funext g
  change A g = true
  rcases pair g with h | h
  · exact h
  · simpa only [cancel] using cl 4 _ sign h

#print axioms full_iff
end RestrictionAudit
