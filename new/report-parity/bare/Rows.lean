import TwoIsForced

/-! Produced by make_rows.py. The three steps use only the original right
carrying identity. The twelve defining cells reduce by computation. -/
namespace RightTable
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

inductive Tag where
  | t0 | t1 | t2 | t3 | t4 | t5 | t6 | t7 | t8 | t9 | t10 | t11 | t12 | t13
  deriving DecidableEq
open Tag

def color : Tag → M
  | t0 => .x
  | t1 => .y
  | t2 => .z
  | t3 => .z
  | t4 => .y
  | t5 => .y
  | t6 => .x
  | t7 => .x
  | t8 => .x
  | t9 => .y
  | t10 => .z
  | t11 => .z
  | t12 => .x
  | t13 => .y

def phase : Tag → Bool
  | t0 => false
  | t1 => false
  | t2 => false
  | t3 => true
  | t4 => true
  | t5 => false
  | t6 => false
  | t7 => true
  | t8 => true
  | t9 => true
  | t10 => true
  | t11 => false
  | t12 => false
  | t13 => false

def head : Tag → Bool
  | t0 => false
  | t1 => true
  | t2 => false
  | t3 => true
  | t4 => false
  | t5 => false
  | t6 => true
  | t7 => true
  | t8 => false
  | t9 => true
  | t10 => false
  | t11 => true
  | t12 => false
  | t13 => true

def rep : Tag → Th
  | t0 => .x
  | t1 => .y
  | t2 => (.made .x .y)
  | t3 => (.made .y .x)
  | t4 => (.made .x (.made .x .y))
  | t5 => (.made .x (.made .y .x))
  | t6 => (.made .y (.made .x .y))
  | t7 => (.made .y (.made .y .x))
  | t8 => (.made (.made .x .y) .y)
  | t9 => (.made (.made .y .x) .x)
  | t10 => (.made .x (.made .x (.made .x .y)))
  | t11 => (.made .y (.made .y (.made .y .x)))
  | t12 => (.made (.made .x .y) (.made .x (.made .x .y)))
  | t13 => (.made (.made .y .x) (.made .y (.made .y .x)))

def pack : M → Bool → Bool → Tag
  | .z, false, false => t2
  | .z, true, true => t3
  | .y, true, false => t4
  | .y, false, false => t5
  | .x, false, true => t6
  | .x, true, true => t7
  | .x, true, false => t8
  | .y, true, true => t9
  | .z, true, false => t10
  | .z, false, true => t11
  | .x, false, false => t12
  | .y, false, true => t13

def mul (i j : Tag) : Tag :=
  pack (third (color i) (color j)) ((phase i ^^ phase j) ^^ sign (color i) (color j)) (head i)

theorem legal (i : Tag) : Made (rep i) := by
  cases i
  · exact .x
  · exact .y
  · exact (.fire _ _ .x .y (by decide))
  · exact (.fire _ _ .y .x (by decide))
  · exact (.fire _ _ .x (.fire _ _ .x .y (by decide)) (by decide))
  · exact (.fire _ _ .x (.fire _ _ .y .x (by decide)) (by decide))
  · exact (.fire _ _ .y (.fire _ _ .x .y (by decide)) (by decide))
  · exact (.fire _ _ .y (.fire _ _ .y .x (by decide)) (by decide))
  · exact (.fire _ _ (.fire _ _ .x .y (by decide)) .y (by decide))
  · exact (.fire _ _ (.fire _ _ .y .x (by decide)) .x (by decide))
  · exact (.fire _ _ .x (.fire _ _ .x (.fire _ _ .x .y (by decide)) (by decide)) (by decide))
  · exact (.fire _ _ .y (.fire _ _ .y (.fire _ _ .y .x (by decide)) (by decide)) (by decide))
  · exact (.fire _ _ (.fire _ _ .x .y (by decide)) (.fire _ _ .x (.fire _ _ .x .y (by decide)) (by decide)) (by decide))
  · exact (.fire _ _ (.fire _ _ .y .x (by decide)) (.fire _ _ .y (.fire _ _ .y .x (by decide)) (by decide)) (by decide))

def point (R : Reading) (i : Tag) := R.say (rep i)

theorem type_of (R : Reading) (i : Tag) : R.m (point R i) = color i :=
  (R.say_mean _ (legal i)).trans (by cases i <;> rfl)

def Cell (R : Reading) (i j k : Tag) :=
  R.op (point R i) (point R j) = point R k

variable {R : Reading}

theorem stepA (h : R.Carries) (i j c : Tag) {k q : Tag}
    (o : color i ≠ color j) (e : color i = color c) (ij : Cell R i j k) (jc : Cell R j c q) :
    R.op (point R i) (point R q) = R.op (point R k) (point R c) := by
  have z := lawA h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact e)
  unfold Cell at ij jc
  rw [ij,jc] at z
  exact z

theorem stepB (h : R.Carries) (i j c : Tag) {k p : Tag}
    (o : color i ≠ color j) (e : color j = color c) (ij : Cell R i j k) (ic : Cell R i c p) :
    R.op (point R p) (point R j) = R.op (point R k) (point R c) := by
  have z := lawB h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact e)
  unfold Cell at ij ic
  rw [ij,ic] at z
  exact z

theorem stepC (h : R.Carries) (i j c : Tag) {p q : Tag}
    (o : color i ≠ color j) (a : color i ≠ color c) (b : color j ≠ color c)
    (ic : Cell R i c p) (jc : Cell R j c q) :
    R.op (point R p) (point R q) = R.op (point R i) (point R j) := by
  have z := lawC h (s := point R i) (t := point R j) (c := point R c)
    (by rw [type_of,type_of]; exact o) (by rw [type_of,type_of]; exact a)
    (by rw [type_of,type_of]; exact b)
  unfold Cell at ic jc
  rw [ic,jc] at z
  exact z

def Closed (R : Reading) :=
  ∀ i j, color i ≠ color j → Cell R i j (mul i j)

theorem complete (h : R.Carries) : Closed R := by
  have r0_1 : Cell R t0 t1 t2 := rfl
  have r0_2 : Cell R t0 t2 t4 := rfl
  have r0_3 : Cell R t0 t3 t5 := rfl
  have r0_4 : Cell R t0 t4 t10 := rfl
  have r1_0 : Cell R t1 t0 t3 := rfl
  have r1_2 : Cell R t1 t2 t6 := rfl
  have r1_3 : Cell R t1 t3 t7 := rfl
  have r1_7 : Cell R t1 t7 t11 := rfl
  have r2_1 : Cell R t2 t1 t8 := rfl
  have r2_4 : Cell R t2 t4 t12 := rfl
  have r3_0 : Cell R t3 t0 t9 := rfl
  have r3_7 : Cell R t3 t7 t13 := rfl
  have r2_0 : Cell R t2 t0 t5 := (stepA h t0 t1 t0 (by decide) rfl r0_1 r1_0).symm.trans r0_3
  have r4_6 : Cell R t4 t6 t2 := (stepC h t0 t1 t2 (by decide) (by decide) (by decide) r0_2 r1_2).trans r0_1
  have r5_7 : Cell R t5 t7 t2 := (stepC h t0 t1 t3 (by decide) (by decide) (by decide) r0_3 r1_3).trans r0_1
  have r10_1 : Cell R t10 t1 t12 := (stepB h t0 t1 t4 (by decide) rfl r0_1 r0_4).trans r2_4
  have r2_8 : Cell R t2 t8 t4 := (stepC h t0 t2 t1 (by decide) (by decide) (by decide) r0_1 r2_1).trans r0_2
  have r10_12 : Cell R t10 t12 t4 := (stepC h t0 t2 t4 (by decide) (by decide) (by decide) r0_4 r2_4).trans r0_2
  have r4_8 : Cell R t4 t8 t10 := (stepA h t0 t2 t8 (by decide) rfl r0_2 r2_8).symm.trans r0_4
  have r0_13 : Cell R t0 t13 t2 := (stepA h t0 t3 t7 (by decide) rfl r0_3 r3_7).trans r5_7
  have r10_6 : Cell R t10 t6 t4 := (stepA h t0 t4 t6 (by decide) rfl r0_4 r4_6).symm.trans r0_2
  have r10_13 : Cell R t10 t13 t12 := (stepB h t0 t4 t13 (by decide) rfl r0_4 r0_13).symm.trans r2_4
  have r3_1 : Cell R t3 t1 t6 := (stepA h t1 t0 t1 (by decide) rfl r1_0 r0_1).symm.trans r1_2
  have r6_4 : Cell R t6 t4 t3 := (stepC h t1 t0 t2 (by decide) (by decide) (by decide) r1_2 r0_2).trans r1_0
  have r7_5 : Cell R t7 t5 t3 := (stepC h t1 t0 t3 (by decide) (by decide) (by decide) r1_3 r0_3).trans r1_0
  have r11_0 : Cell R t11 t0 t13 := (stepB h t1 t0 t7 (by decide) rfl r1_0 r1_7).trans r3_7
  have r3_13 : Cell R t3 t13 t6 := (stepA h t1 t0 t13 (by decide) rfl r1_0 r0_13).symm.trans r1_2
  have r3_5 : Cell R t3 t5 t6 := (stepC h t1 t2 t0 (by decide) (by decide) (by decide) r1_0 r2_0).trans r1_2
  have r1_12 : Cell R t1 t12 t3 := (stepA h t1 t2 t4 (by decide) rfl r1_2 r2_4).trans r6_4
  have r3_9 : Cell R t3 t9 t7 := (stepC h t1 t3 t0 (by decide) (by decide) (by decide) r1_0 r3_0).trans r1_3
  have r1_6 : Cell R t1 t6 t3 := (stepA h t1 t3 t5 (by decide) rfl r1_3 r3_5).trans r7_5
  have r11_13 : Cell R t11 t13 t7 := (stepC h t1 t3 t7 (by decide) (by decide) (by decide) r1_7 r3_7).trans r1_3
  have r7_9 : Cell R t7 t9 t11 := (stepA h t1 t3 t9 (by decide) rfl r1_3 r3_9).symm.trans r1_7
  have r7_13 : Cell R t7 t13 t3 := (stepA h t1 t3 t13 (by decide) rfl r1_3 r3_13).symm.trans r1_6
  have r11_5 : Cell R t11 t5 t7 := (stepA h t1 t7 t5 (by decide) rfl r1_7 r7_5).symm.trans r1_3
  have r11_6 : Cell R t11 t6 t13 := (stepB h t1 t7 t6 (by decide) rfl r1_7 r1_6).symm.trans r3_7
  have r11_12 : Cell R t11 t12 t13 := (stepB h t1 t7 t12 (by decide) rfl r1_7 r1_12).symm.trans r3_7
  have r5_3 : Cell R t5 t3 t8 := (stepC h t2 t1 t0 (by decide) (by decide) (by decide) r2_0 r1_0).trans r2_1
  have r4_10 : Cell R t4 t10 t12 := (stepC h t2 t4 t8 (by decide) (by decide) (by decide) r2_8 r4_8).trans r2_4
  have r6_2 : Cell R t6 t2 t9 := (stepC h t3 t0 t1 (by decide) (by decide) (by decide) r3_1 r0_1).trans r3_0
  have r9_3 : Cell R t9 t3 t6 := (stepA h t3 t0 t3 (by decide) rfl r3_0 r0_3).symm.trans r3_5
  have r6_3 : Cell R t6 t3 t13 := (stepC h t3 t7 t5 (by decide) (by decide) (by decide) r3_5 r7_5).trans r3_7
  have r7_11 : Cell R t7 t11 t13 := (stepC h t3 t7 t9 (by decide) (by decide) (by decide) r3_9 r7_9).trans r3_7
  have r13_11 : Cell R t13 t11 t6 := (stepA h t3 t7 t11 (by decide) rfl r3_7 r7_11).symm.trans r3_13
  have r2_6 : Cell R t2 t6 t5 := (stepA h t0 t1 t6 (by decide) rfl r0_1 r1_6).symm.trans r0_3
  have r2_12 : Cell R t2 t12 t5 := (stepA h t0 t1 t12 (by decide) rfl r0_1 r1_12).symm.trans r0_3
  have r2_13 : Cell R t2 t13 t8 := (stepB h t0 t1 t13 (by decide) rfl r0_1 r0_13).symm.trans r2_1
  have r0_5 : Cell R t0 t5 t2 := (stepA h t0 t2 t6 (by decide) rfl r0_2 r2_6).trans r4_6
  have r4_12 : Cell R t4 t12 t2 := (stepA h t0 t2 t12 (by decide) rfl r0_2 r2_12).symm.trans r0_5
  have r10_5 : Cell R t10 t5 t12 := (stepB h t0 t4 t5 (by decide) rfl r0_4 r0_5).symm.trans r2_4
  have r3_6 : Cell R t3 t6 t9 := (stepB h t1 t0 t6 (by decide) rfl r1_0 r1_6).symm.trans r3_0
  have r3_12 : Cell R t3 t12 t9 := (stepB h t1 t0 t12 (by decide) rfl r1_0 r1_12).symm.trans r3_0
  have r7_2 : Cell R t7 t2 t13 := (stepB h t1 t2 t3 (by decide) rfl r1_2 r1_3).trans r6_3
  have r7_1 : Cell R t7 t1 t3 := (stepA h t1 t3 t1 (by decide) rfl r1_3 r3_1).symm.trans r1_6
  have r11_1 : Cell R t11 t1 t7 := (stepA h t1 t7 t1 (by decide) rfl r1_7 r7_1).symm.trans r1_3
  have r6_13 : Cell R t6 t13 t11 := (stepC h t1 t7 t2 (by decide) (by decide) (by decide) r1_2 r7_2).trans r1_7
  have r8_2 : Cell R t8 t2 t5 := (stepA h t2 t1 t2 (by decide) rfl r2_1 r1_2).symm.trans r2_6
  have r5_2 : Cell R t5 t2 t12 := (stepC h t2 t4 t6 (by decide) (by decide) (by decide) r2_6 r4_6).trans r2_4
  have r12_10 : Cell R t12 t10 t5 := (stepA h t2 t4 t10 (by decide) rfl r2_4 r4_10).symm.trans r2_12
  have r13_2 : Cell R t13 t2 t6 := (stepA h t3 t7 t2 (by decide) rfl r3_7 r7_2).symm.trans r3_13
  have r2_5 : Cell R t2 t5 t8 := (stepA h t2 t0 t3 (by decide) rfl r2_0 r0_3).trans r5_3
  have r4_3 : Cell R t4 t3 t12 := (stepA h t4 t6 t4 (by decide) rfl r4_6 r6_4).trans r2_4
  have r4_11 : Cell R t4 t11 t8 := (stepA h t4 t6 t13 (by decide) rfl r4_6 r6_13).trans r2_13
  have r12_13 : Cell R t12 t13 t2 := (stepC h t5 t7 t2 (by decide) (by decide) (by decide) r5_2 r7_2).trans r5_7
  have r12_2 : Cell R t12 t2 t4 := (stepA h t10 t1 t2 (by decide) rfl r10_1 r1_2).symm.trans r10_6
  have r12_1 : Cell R t12 t1 t2 := (stepB h t10 t1 t13 (by decide) rfl r10_1 r10_13).trans r12_13
  have r4_2 : Cell R t4 t2 t8 := (stepA h t2 t8 t2 (by decide) rfl r2_8 r8_2).symm.trans r2_5
  have r5_8 : Cell R t5 t8 t2 := (stepB h t2 t8 t6 (by decide) rfl r2_8 r2_6).trans r4_6
  have r10_4 : Cell R t10 t4 t8 := (stepA h t10 t12 t2 (by decide) rfl r10_12 r12_2).trans r4_2
  have r8_5 : Cell R t8 t5 t10 := (stepC h t4 t8 t2 (by decide) (by decide) (by decide) r4_2 r8_2).trans r4_8
  have r10_9 : Cell R t10 t9 t8 := (stepA h t10 t6 t2 (by decide) rfl r10_6 r6_2).trans r4_2
  have r8_3 : Cell R t8 t3 t4 := (stepC h t10 t6 t4 (by decide) (by decide) (by decide) r10_4 r6_4).trans r10_6
  have r12_11 : Cell R t12 t11 t4 := (stepC h t10 t6 t13 (by decide) (by decide) (by decide) r10_13 r6_13).trans r10_6
  have r12_5 : Cell R t12 t5 t2 := (stepB h t10 t13 t5 (by decide) rfl r10_13 r10_5).symm.trans r12_13
  have r6_9 : Cell R t6 t9 t3 := (stepB h t3 t1 t9 (by decide) rfl r3_1 r3_9).symm.trans r7_1
  have r6_1 : Cell R t6 t1 t11 := (stepB h t3 t1 t13 (by decide) rfl r3_1 r3_13).trans r6_13
  have r11_4 : Cell R t11 t4 t6 := (stepB h t6 t4 t1 (by decide) rfl r6_4 r6_1).trans r3_1
  have r9_8 : Cell R t9 t8 t3 := (stepC h t6 t4 t2 (by decide) (by decide) (by decide) r6_2 r4_2).trans r6_4
  have r13_12 : Cell R t13 t12 t3 := (stepC h t6 t4 t3 (by decide) (by decide) (by decide) r6_3 r4_3).trans r6_4
  have r3_4 : Cell R t3 t4 t7 := (stepB h t6 t4 t9 (by decide) rfl r6_4 r6_9).trans r3_9
  have r3_8 : Cell R t3 t8 t13 := (stepA h t7 t5 t8 (by decide) rfl r7_5 r5_8).symm.trans r7_2
  have r13_3 : Cell R t13 t3 t7 := (stepA h t11 t0 t3 (by decide) rfl r11_0 r0_3).symm.trans r11_5
  have r6_10 : Cell R t6 t10 t13 := (stepC h t11 t0 t4 (by decide) (by decide) (by decide) r11_4 r0_4).trans r11_0
  have r13_0 : Cell R t13 t0 t3 := (stepB h t11 t0 t12 (by decide) rfl r11_0 r11_12).trans r13_12
  have r6_5 : Cell R t6 t5 t11 := (stepB h t3 t13 t5 (by decide) rfl r3_13 r3_5).symm.trans r6_13
  have r6_11 : Cell R t6 t11 t9 := (stepA h t3 t13 t11 (by decide) rfl r3_13 r13_11).symm.trans r3_6
  have r7_3 : Cell R t7 t3 t9 := (stepA h t3 t9 t3 (by decide) rfl r3_9 r9_3).symm.trans r3_6
  have r7_4 : Cell R t7 t4 t11 := (stepB h t3 t9 t4 (by decide) rfl r3_9 r3_4).symm.trans r7_9
  have r1_11 : Cell R t1 t11 t6 := (stepA h t1 t6 t1 (by decide) rfl r1_6 r6_1).trans r3_1
  have r11_7 : Cell R t11 t7 t9 := (stepA h t11 t13 t3 (by decide) rfl r11_13 r13_3).trans r7_3
  have r9_6 : Cell R t9 t6 t11 := (stepC h t7 t9 t3 (by decide) (by decide) (by decide) r7_3 r9_3).trans r7_9
  have r11_9 : Cell R t11 t9 t6 := (stepB h t7 t9 t4 (by decide) rfl r7_9 r7_4).trans r11_4
  have r11_8 : Cell R t11 t8 t9 := (stepA h t7 t9 t8 (by decide) rfl r7_9 r9_8).symm.trans r7_3
  have r13_6 : Cell R t13 t6 t3 := (stepC h t7 t13 t2 (by decide) (by decide) (by decide) r7_2 r13_2).trans r7_13
  have r9_7 : Cell R t9 t7 t3 := (stepC h t7 t13 t3 (by decide) (by decide) (by decide) r7_3 r13_3).trans r7_13
  have r9_2 : Cell R t9 t2 t7 := (stepC h t11 t5 t7 (by decide) (by decide) (by decide) r11_7 r5_7).trans r11_5
  have r13_7 : Cell R t13 t7 t11 := (stepB h t11 t6 t7 (by decide) rfl r11_6 r11_7).symm.trans r9_6
  have r13_8 : Cell R t13 t8 t11 := (stepB h t11 t6 t8 (by decide) rfl r11_6 r11_8).symm.trans r9_6
  have r13_10 : Cell R t13 t10 t7 := (stepA h t11 t6 t10 (by decide) rfl r11_6 r6_10).symm.trans r11_13
  have r9_12 : Cell R t9 t12 t11 := (stepB h t11 t12 t7 (by decide) rfl r11_12 r11_7).trans r13_7
  have r12_3 : Cell R t12 t3 t5 := (stepB h t5 t3 t2 (by decide) rfl r5_3 r5_2).trans r8_2
  have r8_4 : Cell R t8 t4 t2 := (stepA h t5 t3 t4 (by decide) rfl r5_3 r3_4).symm.trans r5_7
  have r5_6 : Cell R t5 t6 t10 := (stepA h t5 t3 t5 (by decide) rfl r5_3 r3_5).trans r8_5
  have r8_9 : Cell R t8 t9 t2 := (stepA h t5 t3 t9 (by decide) rfl r5_3 r3_9).symm.trans r5_7
  have r8_13 : Cell R t8 t13 t10 := (stepA h t5 t3 t13 (by decide) rfl r5_3 r3_13).symm.trans r5_6
  have r8_10 : Cell R t8 t10 t4 := (stepB h t4 t10 t2 (by decide) rfl r4_10 r4_2).trans r12_2
  have r12_4 : Cell R t12 t4 t10 := (stepA h t4 t10 t4 (by decide) rfl r4_10 r10_4).symm.trans r4_8
  have r12_9 : Cell R t12 t9 t10 := (stepA h t4 t10 t9 (by decide) rfl r4_10 r10_9).symm.trans r4_8
  have r9_0 : Cell R t9 t0 t11 := (stepA h t6 t2 t0 (by decide) rfl r6_2 r2_0).symm.trans r6_5
  have r9_10 : Cell R t9 t10 t6 := (stepB h t6 t2 t10 (by decide) rfl r6_2 r6_10).symm.trans r13_2
  have r9_11 : Cell R t9 t11 t7 := (stepB h t6 t2 t11 (by decide) rfl r6_2 r6_11).symm.trans r9_2
  have r4_0 : Cell R t4 t0 t2 := (stepA h t0 t2 t0 (by decide) rfl r0_2 r2_0).symm.trans r0_5
  have r10_7 : Cell R t10 t7 t5 := (stepC h t0 t3 t4 (by decide) (by decide) (by decide) r0_4 r3_4).trans r0_3
  have r0_9 : Cell R t0 t9 t10 := (stepA h t0 t3 t6 (by decide) rfl r0_3 r3_6).trans r5_6
  have r5_12 : Cell R t5 t12 t10 := (stepA h t0 t3 t12 (by decide) rfl r0_3 r3_12).symm.trans r0_9
  have r10_0 : Cell R t10 t0 t4 := (stepA h t0 t4 t0 (by decide) rfl r0_4 r4_0).symm.trans r0_2
  have r1_10 : Cell R t1 t10 t7 := (stepA h t1 t0 t4 (by decide) rfl r1_0 r0_4).trans r3_4
  have r1_8 : Cell R t1 t8 t11 := (stepA h t1 t2 t1 (by decide) rfl r1_2 r2_1).trans r6_1
  have r7_10 : Cell R t7 t10 t9 := (stepB h t1 t3 t10 (by decide) rfl r1_3 r1_10).symm.trans r7_3
  have r2_7 : Cell R t2 t7 t4 := (stepA h t2 t1 t3 (by decide) rfl r2_1 r1_3).trans r8_3
  have r8_1 : Cell R t8 t1 t10 := (stepB h t2 t1 t5 (by decide) rfl r2_1 r2_5).trans r8_5
  have r8_11 : Cell R t8 t11 t5 := (stepA h t2 t1 t11 (by decide) rfl r2_1 r1_11).symm.trans r2_6
  have r5_0 : Cell R t5 t0 t10 := (stepB h t2 t0 t6 (by decide) rfl r2_0 r2_6).trans r5_6
  have r2_9 : Cell R t2 t9 t12 := (stepA h t4 t6 t9 (by decide) rfl r4_6 r6_9).symm.trans r4_3
  have r5_11 : Cell R t5 t11 t12 := (stepA h t5 t7 t4 (by decide) rfl r5_7 r7_4).trans r2_4
  have r4_7 : Cell R t4 t7 t10 := (stepB h t2 t8 t7 (by decide) rfl r2_8 r2_7).symm.trans r4_8
  have r10_8 : Cell R t10 t8 t5 := (stepB h t4 t8 t7 (by decide) rfl r4_8 r4_7).trans r10_7
  have r0_11 : Cell R t0 t11 t4 := (stepA h t0 t13 t7 (by decide) rfl r0_13 r13_7).trans r2_7
  have r5_10 : Cell R t5 t10 t8 := (stepA h t2 t6 t10 (by decide) rfl r2_6 r6_10).symm.trans r2_13
  have r0_10 : Cell R t0 t10 t5 := (stepA h t0 t5 t0 (by decide) rfl r0_5 r5_0).trans r2_0
  intro i j
  cases i <;> cases j
  · exact fun o => (o rfl).elim
  · exact fun _ => r0_1
  · exact fun _ => r0_2
  · exact fun _ => r0_3
  · exact fun _ => r0_4
  · exact fun _ => r0_5
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r0_9
  · exact fun _ => r0_10
  · exact fun _ => r0_11
  · exact fun o => (o rfl).elim
  · exact fun _ => r0_13
  · exact fun _ => r1_0
  · exact fun o => (o rfl).elim
  · exact fun _ => r1_2
  · exact fun _ => r1_3
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r1_6
  · exact fun _ => r1_7
  · exact fun _ => r1_8
  · exact fun o => (o rfl).elim
  · exact fun _ => r1_10
  · exact fun _ => r1_11
  · exact fun _ => r1_12
  · exact fun o => (o rfl).elim
  · exact fun _ => r2_0
  · exact fun _ => r2_1
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r2_4
  · exact fun _ => r2_5
  · exact fun _ => r2_6
  · exact fun _ => r2_7
  · exact fun _ => r2_8
  · exact fun _ => r2_9
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r2_12
  · exact fun _ => r2_13
  · exact fun _ => r3_0
  · exact fun _ => r3_1
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r3_4
  · exact fun _ => r3_5
  · exact fun _ => r3_6
  · exact fun _ => r3_7
  · exact fun _ => r3_8
  · exact fun _ => r3_9
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r3_12
  · exact fun _ => r3_13
  · exact fun _ => r4_0
  · exact fun o => (o rfl).elim
  · exact fun _ => r4_2
  · exact fun _ => r4_3
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r4_6
  · exact fun _ => r4_7
  · exact fun _ => r4_8
  · exact fun o => (o rfl).elim
  · exact fun _ => r4_10
  · exact fun _ => r4_11
  · exact fun _ => r4_12
  · exact fun o => (o rfl).elim
  · exact fun _ => r5_0
  · exact fun o => (o rfl).elim
  · exact fun _ => r5_2
  · exact fun _ => r5_3
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r5_6
  · exact fun _ => r5_7
  · exact fun _ => r5_8
  · exact fun o => (o rfl).elim
  · exact fun _ => r5_10
  · exact fun _ => r5_11
  · exact fun _ => r5_12
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r6_1
  · exact fun _ => r6_2
  · exact fun _ => r6_3
  · exact fun _ => r6_4
  · exact fun _ => r6_5
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r6_9
  · exact fun _ => r6_10
  · exact fun _ => r6_11
  · exact fun o => (o rfl).elim
  · exact fun _ => r6_13
  · exact fun o => (o rfl).elim
  · exact fun _ => r7_1
  · exact fun _ => r7_2
  · exact fun _ => r7_3
  · exact fun _ => r7_4
  · exact fun _ => r7_5
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r7_9
  · exact fun _ => r7_10
  · exact fun _ => r7_11
  · exact fun o => (o rfl).elim
  · exact fun _ => r7_13
  · exact fun o => (o rfl).elim
  · exact fun _ => r8_1
  · exact fun _ => r8_2
  · exact fun _ => r8_3
  · exact fun _ => r8_4
  · exact fun _ => r8_5
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r8_9
  · exact fun _ => r8_10
  · exact fun _ => r8_11
  · exact fun o => (o rfl).elim
  · exact fun _ => r8_13
  · exact fun _ => r9_0
  · exact fun o => (o rfl).elim
  · exact fun _ => r9_2
  · exact fun _ => r9_3
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r9_6
  · exact fun _ => r9_7
  · exact fun _ => r9_8
  · exact fun o => (o rfl).elim
  · exact fun _ => r9_10
  · exact fun _ => r9_11
  · exact fun _ => r9_12
  · exact fun o => (o rfl).elim
  · exact fun _ => r10_0
  · exact fun _ => r10_1
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r10_4
  · exact fun _ => r10_5
  · exact fun _ => r10_6
  · exact fun _ => r10_7
  · exact fun _ => r10_8
  · exact fun _ => r10_9
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r10_12
  · exact fun _ => r10_13
  · exact fun _ => r11_0
  · exact fun _ => r11_1
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r11_4
  · exact fun _ => r11_5
  · exact fun _ => r11_6
  · exact fun _ => r11_7
  · exact fun _ => r11_8
  · exact fun _ => r11_9
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r11_12
  · exact fun _ => r11_13
  · exact fun o => (o rfl).elim
  · exact fun _ => r12_1
  · exact fun _ => r12_2
  · exact fun _ => r12_3
  · exact fun _ => r12_4
  · exact fun _ => r12_5
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r12_9
  · exact fun _ => r12_10
  · exact fun _ => r12_11
  · exact fun o => (o rfl).elim
  · exact fun _ => r12_13
  · exact fun _ => r13_0
  · exact fun o => (o rfl).elim
  · exact fun _ => r13_2
  · exact fun _ => r13_3
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => r13_6
  · exact fun _ => r13_7
  · exact fun _ => r13_8
  · exact fun o => (o rfl).elim
  · exact fun _ => r13_10
  · exact fun _ => r13_11
  · exact fun _ => r13_12
  · exact fun o => (o rfl).elim

#print axioms legal
#print axioms type_of
#print axioms stepA
#print axioms stepB
#print axioms stepC
#print axioms complete
end RightTable
