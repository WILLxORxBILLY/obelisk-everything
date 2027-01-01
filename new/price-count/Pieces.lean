/-
Pieces.lean -- when is a count of comparings the sum of squared gaps? Lean 4.15.0, core only. No `sorry`, no imports.
Ellis (run 81, `Ways.square_is_a_count`): a gap is a count of pieces, each goes one way or the other, and its square is N * N less twice the number of its ordered pairs that are other. There it is taken that pieces of one gap are compared, and pieces of two gaps are not. Here: what if all are compared with all?
A link is a list of pieces; a piece is `true` or `false`, the way it goes. `gap`: how many go one way, less how many go the other. `own l`: the ordered pairs in one link that are other. `cross t a b`: the pairs of a piece of a with a piece of b that are other; t says what the two are to each other, by the ways they go.
1. `square_is_a_count`    in one link: gap² + 2 * own = N². (Ellis's, for lists.)
2. `one_pair_picks_nothing`  let all pieces of all links be of one pair: other just if they go different ways. Then the count tells the total of all gaps, and no more. With the total told it is the same for every way.
3. `whole_links`          let what two pieces of different links are to each other not hang on the ways they go: link with link, other or silent as a whole. Then, for given numbers of pieces, 2 * count + the sum of squared gaps is the same for every way. So the most comparings are just where the squares are least, for any number of links.
4. `just_then`            two links: if ways with equal squares always have equal counts, for all numbers of pieces, then what two pieces are to each other does not hang on the ways they go.
The exact condition, for any number of links and pieces: `AuditPieces.exactly`. If only the total is told and the links are alike, less is enough: `AuditPieces.most_is_least_if_told`.
"Comparings" here are ordered pairs that are other. Silent pairs are not counted.
-/
namespace Pieces
def sgn (b : Bool) : Int := if b then 1 else -1
def len : List Bool → Int | [] => 0 | _ :: l => 1 + len l
def gap : List Bool → Int | [] => 0 | b :: l => sgn b + gap l
/-- how many of l are other to b, if t says what is other -/
def meets (t : Bool → Bool → Bool) (b : Bool) : List Bool → Int | [] => 0 | c :: l => (if t b c then 1 else 0) + meets t b l
def cross (t : Bool → Bool → Bool) : List Bool → List Bool → Int | [], _ => 0 | b :: k, l => meets t b l + cross t k l
/-- of one pair: other just if they go different ways -/
def ways (b c : Bool) : Bool := b != c
def own (l : List Bool) : Int := cross ways l l
theorem meets_ways (b : Bool) : ∀ l, 2 * meets ways b l = len l - sgn b * gap l
  | [] => by simp [meets, len, gap]
  | c :: l => by
    have h := meets_ways b l
    show 2 * ((if ways b c then 1 else 0) + meets ways b l) = (1 + len l) - sgn b * (sgn c + gap l)
    rw [Int.mul_add, h, Int.mul_add]; cases b <;> cases c <;> simp [ways, sgn] <;> omega
/-- all of k with all of l, of one pair -/
theorem cross_ways : ∀ k l, 2 * cross ways k l = len k * len l - gap k * gap l
  | [], l => by simp [cross, len, gap]
  | b :: k, l => by
    show 2 * (meets ways b l + cross ways k l) = (1 + len k) * len l - (sgn b + gap k) * gap l
    rw [Int.mul_add, meets_ways, cross_ways k l, Int.add_mul, Int.add_mul, Int.one_mul]; omega
/-- **One link.** -/
theorem square_is_a_count (l : List Bool) : gap l * gap l + 2 * own l = len l * len l := by unfold own; rw [cross_ways]; omega
/-! ## All of one pair -/
def all : List (List Bool) → List Bool | [] => [] | a :: w => a ++ all w
def total : List (List Bool) → Int | [] => 0 | a :: w => gap a + total w
def pieces : List (List Bool) → Int | [] => 0 | a :: w => len a + pieces w
theorem gap_app : ∀ k l, gap (k ++ l) = gap k + gap l | [], l => by simp [gap] | b :: k, l => by show sgn b + gap (k ++ l) = sgn b + gap k + gap l; rw [gap_app k l, Int.add_assoc]
theorem len_app : ∀ k l, len (k ++ l) = len k + len l | [], l => by simp [len] | b :: k, l => by show 1 + len (k ++ l) = 1 + len k + len l; rw [len_app k l, Int.add_assoc]
theorem gap_all : ∀ w, gap (all w) = total w | [] => rfl | a :: w => by show gap (a ++ all w) = _; rw [gap_app, gap_all w]; rfl
theorem len_all : ∀ w, len (all w) = pieces w | [] => rfl | a :: w => by show len (a ++ all w) = _; rw [len_app, len_all w]; rfl
theorem one_pair (w : List (List Bool)) : total w * total w + 2 * own (all w) = pieces w * pieces w := by rw [← gap_all, ← len_all]; exact square_is_a_count _
/-- **All pieces of one pair: the count sees the total only.** -/
theorem one_pair_picks_nothing {w w' : List (List Bool)} (size : pieces w = pieces w') (told : total w = total w') : own (all w) = own (all w') := by
  have a := one_pair w; have b := one_pair w'; rw [size, told] at a; omega
/-! ## Link with link, as a whole -/
variable {I : Type}
theorem meets_whole (e b : Bool) : ∀ l, meets (fun _ _ => e) b l = (if e then 1 else 0) * len l
  | [] => by simp [meets, len]
  | c :: l => by show (if e then 1 else 0) + meets _ b l = _ * (1 + len l); rw [meets_whole e b l, Int.mul_add, Int.mul_one]
theorem cross_whole (e : Bool) : ∀ k l, cross (fun _ _ => e) k l = (if e then 1 else 0) * (len k * len l)
  | [], l => by simp [cross, len]
  | b :: k, l => by show meets _ b l + cross _ k l = _ * ((1 + len k) * len l); rw [meets_whole, cross_whole e k l, Int.add_mul, Int.one_mul, Int.mul_add]
/-- e i j: are the links i and j other? All with all, both orders. A link has a name i and its pieces. -/
def count (e : I → I → Bool) : List (I × List Bool) → Int | [] => 0 | a :: w => own a.2 + 2 * between a w + count e w
where between (a : I × List Bool) : List (I × List Bool) → Int | [] => 0 | b :: w => cross (fun _ _ => e a.1 b.1) a.2 b.2 + between a w
def squares : List (I × List Bool) → Int | [] => 0 | a :: w => gap a.2 * gap a.2 + squares w
/-- the names of the links, and how many pieces each has -/
def sizes (w : List (I × List Bool)) : List (I × Int) := w.map fun a => (a.1, len a.2)
theorem between_size (e : I → I → Bool) {a a' : I × List Bool} (h : (a.1, len a.2) = (a'.1, len a'.2)) : ∀ {w w' : List (I × List Bool)}, sizes w = sizes w' → count.between e a w = count.between e a' w'
  | [], [], _ => rfl
  | [], _ :: _, s => nomatch s
  | _ :: _, [], s => nomatch s
  | b :: w, b' :: w', s => by
    injection s with s1 s2; injection h with h1 h2; injection s1 with s3 s4
    show cross _ a.2 b.2 + _ = cross _ a'.2 b'.2 + _
    rw [between_size e (a := a) (a' := a') (by rw [h1, h2]) s2, cross_whole, cross_whole, h1, h2, s3, s4]
/-- **The most comparings are where the squares are least.** -/
theorem whole_links (e : I → I → Bool) : ∀ {w w' : List (I × List Bool)}, sizes w = sizes w' → 2 * count e w + squares w = 2 * count e w' + squares w'
  | [], [], _ => rfl
  | [], _ :: _, s => nomatch s
  | _ :: _, [], s => nomatch s
  | a :: w, a' :: w', s => by
    injection s with s1 s2
    have h := whole_links e s2; have b := between_size e s1 s2
    have p := square_is_a_count a.2; have q := square_is_a_count a'.2
    injection s1 with _ s4; rw [s4] at p
    show 2 * (own a.2 + 2 * count.between e a w + count e w) + (gap a.2 * gap a.2 + squares w) = 2 * (own a'.2 + 2 * count.between e a' w' + count e w') + (gap a'.2 * gap a'.2 + squares w')
    rw [b]; omega
/-- so of two ways the one with the smaller squares has more comparings -/
theorem most_is_least (e : I → I → Bool) {w w' : List (I × List Bool)} (s : sizes w = sizes w') : squares w < squares w' ↔ count e w' < count e w := by have := whole_links e s; omega
/-! ## And just then -/
/-- two links, and t says what a piece of the first is to one of the second -/
def both (t : Bool → Bool → Bool) (a b : List Bool) : Int := own a + own b + 2 * cross t a b
/-- **Just then.** One piece for each link is enough to see it. -/
theorem just_then (t : Bool → Bool → Bool) (same : ∀ a b a' b' : List Bool, len a = len a' → len b = len b' → gap a * gap a + gap b * gap b = gap a' * gap a' + gap b' * gap b' → both t a b = both t a' b') : ∀ b c b' c', t b c = t b' c' := by
  have k : ∀ b c b' c', (if t b c then (1 : Int) else 0) = if t b' c' then 1 else 0 := fun b c b' c' => by
    have h := same [b] [c] [b'] [c'] rfl rfl (by cases b <;> cases c <;> cases b' <;> cases c' <;> rfl)
    have o : ∀ x, own [x] = 0 := fun x => by cases x <;> rfl
    have z : ∀ x y, cross t [x] [y] = if t x y then 1 else 0 := fun x y => by simp [cross, meets]
    unfold both at h; rw [o, o, o, o, z, z] at h; omega
  intro b c b' c'; have := k b c b' c'; cases p : t b c <;> cases q : t b' c' <;> rw [p, q] at this <;> first | rfl | exact absurd this (by decide)
end Pieces
#print axioms Pieces.square_is_a_count
#print axioms Pieces.one_pair_picks_nothing
#print axioms Pieces.whole_links
#print axioms Pieces.most_is_least
#print axioms Pieces.just_then
