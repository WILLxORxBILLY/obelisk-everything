import Std.Tactic.BVDecide
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace SelectorFree
abbrev Bit := BitVec 1
theorem square (a b c d p x y s t : Bit) :
   (s ^^^ (a &&& p) ^^^ (b &&& (p ^^^ x)) ^^^ (t ^^^ c)) ^^^
   (s ^^^ (b &&& p) ^^^ (a &&& (p ^^^ y)) ^^^ (t ^^^ d)) =
   (b &&& x) ^^^ (a &&& y) ^^^ c ^^^ d := by bv_decide
theorem inverseStep (a p x t s : Bit) :
   let v := p ^^^ x
   let u := s ^^^ (a &&& p) ^^^ t
   (v ^^^ x = p) ∧ (u ^^^ (a &&& v) ^^^ (t ^^^ (a &&& x)) = s) := by bv_decide
#print axioms square
#print axioms inverseStep
def parity8 (x : Nat) : Nat :=
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def check (a x y f c u v g : Nat) : Bool :=
  parity8 ((x &&& v) ^^^ (u &&& y) ^^^ (a &&& g) ^^^ (c &&& f)) == 1
def inv (a x y f : Nat) : Bool := parity8 ((a &&& f) ^^^ (x &&& y)) == 0
theorem back0 : (
    inv 1 0 0 224 &&
    inv 2 6 1 68 &&
    inv 5 6 1 157 &&
    inv 7 5 0 5 &&
    inv 8 7 3 83 &&
    inv 10 6 1 10 &&
    inv 13 6 1 85 &&
    inv 19 7 4 161 &&
    inv 21 0 0 39 &&
    inv 27 7 4 239 &&
    inv 29 0 0 105 &&
    inv 32 1 0 64 &&
    inv 34 4 5 135 &&
    inv 39 2 5 198 &&
    inv 42 4 5 201 &&
    inv 50 2 4 98 &&
    inv 53 2 4 228 &&
    inv 58 2 4 44 &&
    inv 61 2 4 128 &&
    inv 62 0 0 232) = true := by decide
#print axioms back0
theorem back1 : (
    inv 63 7 4 248 &&
    inv 64 2 5 186 &&
    inv 69 4 5 164 &&
    inv 71 1 0 74 &&
    inv 77 4 5 33 &&
    inv 83 5 0 12 &&
    inv 84 5 0 54 &&
    inv 91 5 0 66 &&
    inv 92 5 0 196 &&
    inv 94 0 0 134 &&
    inv 95 3 1 96 &&
    inv 97 2 7 237 &&
    inv 103 0 1 27 &&
    inv 104 7 4 64 &&
    inv 114 0 0 129 &&
    inv 116 7 4 73 &&
    inv 122 0 0 129 &&
    inv 124 7 4 7 &&
    inv 134 7 4 100 &&
    inv 139 2 4 36) = true := by decide
#print axioms back1
theorem back2 : (
    inv 140 2 4 212 &&
    inv 142 3 6 34 &&
    inv 155 4 5 160 &&
    inv 157 3 1 150 &&
    inv 162 7 4 120 &&
    inv 163 0 0 187 &&
    inv 172 0 0 176 &&
    inv 176 0 0 162 &&
    inv 177 7 3 66 &&
    inv 184 0 0 119 &&
    inv 185 5 3 20 &&
    inv 187 6 1 211 &&
    inv 188 6 1 1 &&
    inv 196 0 0 150 &&
    inv 197 7 4 144 &&
    inv 203 0 0 88 &&
    inv 208 0 7 44 &&
    inv 209 7 4 87 &&
    inv 216 2 7 97 &&
    inv 217 7 4 20) = true := by decide
#print axioms back2
theorem back3 : (
    inv 218 1 0 25 &&
    inv 221 1 5 59 &&
    inv 226 5 0 146 &&
    inv 227 0 0 145 &&
    inv 228 0 0 97 &&
    inv 229 5 0 98 &&
    inv 230 3 1 247 &&
    inv 238 3 1 49 &&
    inv 250 3 1 126 &&
    inv 252 4 5 56) = true := by decide
#print axioms back3
theorem interchange0 : (
    check 1 0 0 224 7 5 0 5 &&
    check 1 0 0 224 8 7 3 83 &&
    check 1 0 0 224 19 7 4 161 &&
    check 1 0 0 224 21 0 0 39 &&
    check 1 0 0 224 27 7 4 239 &&
    check 1 0 0 224 29 0 0 105 &&
    check 1 0 0 224 32 1 0 64 &&
    check 1 0 0 224 39 2 5 198 &&
    check 1 0 0 224 50 2 4 98 &&
    check 1 0 0 224 53 2 4 228 &&
    check 1 0 0 224 58 2 4 44 &&
    check 1 0 0 224 61 2 4 128 &&
    check 1 0 0 224 64 2 5 186 &&
    check 1 0 0 224 71 1 0 74 &&
    check 1 0 0 224 83 5 0 12 &&
    check 1 0 0 224 84 5 0 54 &&
    check 1 0 0 224 91 5 0 66 &&
    check 1 0 0 224 92 5 0 196 &&
    check 1 0 0 224 97 2 7 237 &&
    check 1 0 0 224 103 0 1 27) = true := by decide
#print axioms interchange0
theorem interchange1 : (
    check 1 0 0 224 114 0 0 129 &&
    check 1 0 0 224 116 7 4 73 &&
    check 1 0 0 224 122 0 0 129 &&
    check 1 0 0 224 124 7 4 7 &&
    check 1 0 0 224 134 7 4 100 &&
    check 1 0 0 224 142 3 6 34 &&
    check 1 0 0 224 155 4 5 160 &&
    check 1 0 0 224 157 3 1 150 &&
    check 1 0 0 224 187 6 1 211 &&
    check 1 0 0 224 188 6 1 1 &&
    check 1 0 0 224 218 1 0 25 &&
    check 1 0 0 224 221 1 5 59 &&
    check 1 0 0 224 250 3 1 126 &&
    check 1 0 0 224 252 4 5 56 &&
    check 2 6 1 68 13 6 1 85 &&
    check 2 6 1 68 27 7 4 239 &&
    check 2 6 1 68 29 0 0 105 &&
    check 2 6 1 68 39 2 5 198 &&
    check 2 6 1 68 42 4 5 201 &&
    check 2 6 1 68 58 2 4 44) = true := by decide
#print axioms interchange1
theorem interchange2 : (
    check 2 6 1 68 62 0 0 232 &&
    check 2 6 1 68 64 2 5 186 &&
    check 2 6 1 68 77 4 5 33 &&
    check 2 6 1 68 91 5 0 66 &&
    check 2 6 1 68 95 3 1 96 &&
    check 2 6 1 68 97 2 7 237 &&
    check 2 6 1 68 103 0 1 27 &&
    check 2 6 1 68 104 7 4 64 &&
    check 2 6 1 68 122 0 0 129 &&
    check 2 6 1 68 124 7 4 7 &&
    check 2 6 1 68 139 2 4 36 &&
    check 2 6 1 68 155 4 5 160 &&
    check 2 6 1 68 157 3 1 150 &&
    check 2 6 1 68 163 0 0 187 &&
    check 2 6 1 68 172 0 0 176 &&
    check 2 6 1 68 177 7 3 66 &&
    check 2 6 1 68 184 0 0 119 &&
    check 2 6 1 68 188 6 1 1 &&
    check 2 6 1 68 196 0 0 150 &&
    check 2 6 1 68 203 0 0 88) = true := by decide
#print axioms interchange2
theorem interchange3 : (
    check 2 6 1 68 208 0 7 44 &&
    check 2 6 1 68 217 7 4 20 &&
    check 2 6 1 68 221 1 5 59 &&
    check 2 6 1 68 227 0 0 145 &&
    check 2 6 1 68 238 3 1 49 &&
    check 2 6 1 68 250 3 1 126 &&
    check 2 6 1 68 252 4 5 56 &&
    check 5 6 1 157 10 6 1 10 &&
    check 5 6 1 157 27 7 4 239 &&
    check 5 6 1 157 29 0 0 105 &&
    check 5 6 1 157 32 1 0 64 &&
    check 5 6 1 157 42 4 5 201 &&
    check 5 6 1 157 61 2 4 128 &&
    check 5 6 1 157 62 0 0 232 &&
    check 5 6 1 157 71 1 0 74 &&
    check 5 6 1 157 77 4 5 33 &&
    check 5 6 1 157 92 5 0 196 &&
    check 5 6 1 157 95 3 1 96 &&
    check 5 6 1 157 97 2 7 237 &&
    check 5 6 1 157 103 0 1 27) = true := by decide
#print axioms interchange3
theorem interchange4 : (
    check 5 6 1 157 104 7 4 64 &&
    check 5 6 1 157 122 0 0 129 &&
    check 5 6 1 157 124 7 4 7 &&
    check 5 6 1 157 140 2 4 212 &&
    check 5 6 1 157 155 4 5 160 &&
    check 5 6 1 157 157 3 1 150 &&
    check 5 6 1 157 163 0 0 187 &&
    check 5 6 1 157 172 0 0 176 &&
    check 5 6 1 157 177 7 3 66 &&
    check 5 6 1 157 184 0 0 119 &&
    check 5 6 1 157 187 6 1 211 &&
    check 5 6 1 157 196 0 0 150 &&
    check 5 6 1 157 203 0 0 88 &&
    check 5 6 1 157 208 0 7 44 &&
    check 5 6 1 157 217 7 4 20 &&
    check 5 6 1 157 218 1 0 25 &&
    check 5 6 1 157 228 0 0 97 &&
    check 5 6 1 157 238 3 1 49 &&
    check 5 6 1 157 250 3 1 126 &&
    check 5 6 1 157 252 4 5 56) = true := by decide
#print axioms interchange4
theorem interchange5 : (
    check 7 5 0 5 8 7 3 83 &&
    check 7 5 0 5 19 7 4 161 &&
    check 7 5 0 5 21 0 0 39 &&
    check 7 5 0 5 27 7 4 239 &&
    check 7 5 0 5 29 0 0 105 &&
    check 7 5 0 5 34 4 5 135 &&
    check 7 5 0 5 42 4 5 201 &&
    check 7 5 0 5 62 0 0 232 &&
    check 7 5 0 5 63 7 4 248 &&
    check 7 5 0 5 69 4 5 164 &&
    check 7 5 0 5 77 4 5 33 &&
    check 7 5 0 5 94 0 0 134 &&
    check 7 5 0 5 95 3 1 96 &&
    check 7 5 0 5 97 2 7 237 &&
    check 7 5 0 5 103 0 1 27 &&
    check 7 5 0 5 104 7 4 64 &&
    check 7 5 0 5 114 0 0 129 &&
    check 7 5 0 5 116 7 4 73 &&
    check 7 5 0 5 122 0 0 129 &&
    check 7 5 0 5 124 7 4 7) = true := by decide
#print axioms interchange5
theorem interchange6 : (
    check 7 5 0 5 134 7 4 100 &&
    check 7 5 0 5 142 3 6 34 &&
    check 7 5 0 5 155 4 5 160 &&
    check 7 5 0 5 157 3 1 150 &&
    check 7 5 0 5 162 7 4 120 &&
    check 7 5 0 5 163 0 0 187 &&
    check 7 5 0 5 172 0 0 176 &&
    check 7 5 0 5 176 0 0 162 &&
    check 7 5 0 5 177 7 3 66 &&
    check 7 5 0 5 184 0 0 119 &&
    check 7 5 0 5 185 5 3 20 &&
    check 7 5 0 5 196 0 0 150 &&
    check 7 5 0 5 197 7 4 144 &&
    check 7 5 0 5 203 0 0 88 &&
    check 7 5 0 5 208 0 7 44 &&
    check 7 5 0 5 209 7 4 87 &&
    check 7 5 0 5 216 2 7 97 &&
    check 7 5 0 5 217 7 4 20 &&
    check 7 5 0 5 230 3 1 247 &&
    check 7 5 0 5 238 3 1 49) = true := by decide
#print axioms interchange6
theorem interchange7 : (
    check 7 5 0 5 250 3 1 126 &&
    check 7 5 0 5 252 4 5 56 &&
    check 8 7 3 83 32 1 0 64 &&
    check 8 7 3 83 39 2 5 198 &&
    check 8 7 3 83 62 0 0 232 &&
    check 8 7 3 83 63 7 4 248 &&
    check 8 7 3 83 64 2 5 186 &&
    check 8 7 3 83 71 1 0 74 &&
    check 8 7 3 83 94 0 0 134 &&
    check 8 7 3 83 95 3 1 96 &&
    check 8 7 3 83 97 2 7 237 &&
    check 8 7 3 83 103 0 1 27 &&
    check 8 7 3 83 155 4 5 160 &&
    check 8 7 3 83 157 3 1 150 &&
    check 8 7 3 83 162 7 4 120 &&
    check 8 7 3 83 163 0 0 187 &&
    check 8 7 3 83 187 6 1 211 &&
    check 8 7 3 83 188 6 1 1 &&
    check 8 7 3 83 196 0 0 150 &&
    check 8 7 3 83 197 7 4 144) = true := by decide
#print axioms interchange7
theorem interchange8 : (
    check 8 7 3 83 218 1 0 25 &&
    check 8 7 3 83 221 1 5 59 &&
    check 8 7 3 83 226 5 0 146 &&
    check 8 7 3 83 227 0 0 145 &&
    check 8 7 3 83 228 0 0 97 &&
    check 8 7 3 83 229 5 0 98 &&
    check 8 7 3 83 250 3 1 126 &&
    check 8 7 3 83 252 4 5 56 &&
    check 10 6 1 10 19 7 4 161 &&
    check 10 6 1 10 21 0 0 39 &&
    check 10 6 1 10 34 4 5 135 &&
    check 10 6 1 10 39 2 5 198 &&
    check 10 6 1 10 50 2 4 98 &&
    check 10 6 1 10 62 0 0 232 &&
    check 10 6 1 10 64 2 5 186 &&
    check 10 6 1 10 69 4 5 164 &&
    check 10 6 1 10 83 5 0 12 &&
    check 10 6 1 10 95 3 1 96 &&
    check 10 6 1 10 97 2 7 237 &&
    check 10 6 1 10 103 0 1 27) = true := by decide
#print axioms interchange8
theorem interchange9 : (
    check 10 6 1 10 104 7 4 64 &&
    check 10 6 1 10 114 0 0 129 &&
    check 10 6 1 10 116 7 4 73 &&
    check 10 6 1 10 139 2 4 36 &&
    check 10 6 1 10 155 4 5 160 &&
    check 10 6 1 10 157 3 1 150 &&
    check 10 6 1 10 163 0 0 187 &&
    check 10 6 1 10 172 0 0 176 &&
    check 10 6 1 10 176 0 0 162 &&
    check 10 6 1 10 185 5 3 20 &&
    check 10 6 1 10 188 6 1 1 &&
    check 10 6 1 10 196 0 0 150 &&
    check 10 6 1 10 203 0 0 88 &&
    check 10 6 1 10 209 7 4 87 &&
    check 10 6 1 10 216 2 7 97 &&
    check 10 6 1 10 221 1 5 59 &&
    check 10 6 1 10 227 0 0 145 &&
    check 10 6 1 10 230 3 1 247 &&
    check 10 6 1 10 250 3 1 126 &&
    check 10 6 1 10 252 4 5 56) = true := by decide
#print axioms interchange9
theorem interchange10 : (
    check 13 6 1 85 19 7 4 161 &&
    check 13 6 1 85 21 0 0 39 &&
    check 13 6 1 85 32 1 0 64 &&
    check 13 6 1 85 34 4 5 135 &&
    check 13 6 1 85 53 2 4 228 &&
    check 13 6 1 85 62 0 0 232 &&
    check 13 6 1 85 69 4 5 164 &&
    check 13 6 1 85 71 1 0 74 &&
    check 13 6 1 85 84 5 0 54 &&
    check 13 6 1 85 95 3 1 96 &&
    check 13 6 1 85 97 2 7 237 &&
    check 13 6 1 85 103 0 1 27 &&
    check 13 6 1 85 104 7 4 64 &&
    check 13 6 1 85 114 0 0 129 &&
    check 13 6 1 85 116 7 4 73 &&
    check 13 6 1 85 140 2 4 212 &&
    check 13 6 1 85 155 4 5 160 &&
    check 13 6 1 85 157 3 1 150 &&
    check 13 6 1 85 163 0 0 187 &&
    check 13 6 1 85 172 0 0 176) = true := by decide
#print axioms interchange10
theorem interchange11 : (
    check 13 6 1 85 176 0 0 162 &&
    check 13 6 1 85 185 5 3 20 &&
    check 13 6 1 85 187 6 1 211 &&
    check 13 6 1 85 196 0 0 150 &&
    check 13 6 1 85 203 0 0 88 &&
    check 13 6 1 85 209 7 4 87 &&
    check 13 6 1 85 216 2 7 97 &&
    check 13 6 1 85 218 1 0 25 &&
    check 13 6 1 85 228 0 0 97 &&
    check 13 6 1 85 230 3 1 247 &&
    check 13 6 1 85 250 3 1 126 &&
    check 13 6 1 85 252 4 5 56 &&
    check 19 7 4 161 21 0 0 39 &&
    check 19 7 4 161 32 1 0 64 &&
    check 19 7 4 161 39 2 5 198 &&
    check 19 7 4 161 42 4 5 201 &&
    check 19 7 4 161 50 2 4 98 &&
    check 19 7 4 161 53 2 4 228 &&
    check 19 7 4 161 62 0 0 232 &&
    check 19 7 4 161 63 7 4 248) = true := by decide
#print axioms interchange11
theorem interchange12 : (
    check 19 7 4 161 91 5 0 66 &&
    check 19 7 4 161 92 5 0 196 &&
    check 19 7 4 161 104 7 4 64 &&
    check 19 7 4 161 124 7 4 7 &&
    check 19 7 4 161 134 7 4 100 &&
    check 19 7 4 161 139 2 4 36 &&
    check 19 7 4 161 140 2 4 212 &&
    check 19 7 4 161 172 0 0 176 &&
    check 19 7 4 161 184 0 0 119 &&
    check 19 7 4 161 185 5 3 20 &&
    check 19 7 4 161 196 0 0 150 &&
    check 19 7 4 161 197 7 4 144 &&
    check 19 7 4 161 209 7 4 87 &&
    check 19 7 4 161 218 1 0 25 &&
    check 19 7 4 161 221 1 5 59 &&
    check 19 7 4 161 226 5 0 146 &&
    check 19 7 4 161 227 0 0 145 &&
    check 19 7 4 161 228 0 0 97 &&
    check 19 7 4 161 229 5 0 98 &&
    check 19 7 4 161 238 3 1 49) = true := by decide
#print axioms interchange12
theorem interchange13 : (
    check 19 7 4 161 250 3 1 126 &&
    check 21 0 0 39 58 2 4 44 &&
    check 21 0 0 39 61 2 4 128 &&
    check 21 0 0 39 64 2 5 186 &&
    check 21 0 0 39 71 1 0 74 &&
    check 21 0 0 39 77 4 5 33 &&
    check 21 0 0 39 83 5 0 12 &&
    check 21 0 0 39 84 5 0 54 &&
    check 21 0 0 39 94 0 0 134 &&
    check 21 0 0 39 95 3 1 96 &&
    check 21 0 0 39 104 7 4 64 &&
    check 21 0 0 39 122 0 0 129 &&
    check 21 0 0 39 134 7 4 100 &&
    check 21 0 0 39 139 2 4 36 &&
    check 21 0 0 39 140 2 4 212 &&
    check 21 0 0 39 162 7 4 120 &&
    check 21 0 0 39 163 0 0 187 &&
    check 21 0 0 39 176 0 0 162 &&
    check 21 0 0 39 187 6 1 211 &&
    check 21 0 0 39 188 6 1 1) = true := by decide
#print axioms interchange13
theorem interchange14 : (
    check 21 0 0 39 203 0 0 88 &&
    check 21 0 0 39 216 2 7 97 &&
    check 21 0 0 39 217 7 4 20 &&
    check 21 0 0 39 226 5 0 146 &&
    check 21 0 0 39 227 0 0 145 &&
    check 21 0 0 39 228 0 0 97 &&
    check 21 0 0 39 229 5 0 98 &&
    check 21 0 0 39 238 3 1 49 &&
    check 21 0 0 39 252 4 5 56 &&
    check 27 7 4 239 29 0 0 105 &&
    check 27 7 4 239 32 1 0 64 &&
    check 27 7 4 239 34 4 5 135 &&
    check 27 7 4 239 39 2 5 198 &&
    check 27 7 4 239 58 2 4 44 &&
    check 27 7 4 239 61 2 4 128 &&
    check 27 7 4 239 62 0 0 232 &&
    check 27 7 4 239 63 7 4 248 &&
    check 27 7 4 239 83 5 0 12 &&
    check 27 7 4 239 84 5 0 54 &&
    check 27 7 4 239 104 7 4 64) = true := by decide
#print axioms interchange14
theorem interchange15 : (
    check 27 7 4 239 116 7 4 73 &&
    check 27 7 4 239 139 2 4 36 &&
    check 27 7 4 239 140 2 4 212 &&
    check 27 7 4 239 142 3 6 34 &&
    check 27 7 4 239 172 0 0 176 &&
    check 27 7 4 239 176 0 0 162 &&
    check 27 7 4 239 177 7 3 66 &&
    check 27 7 4 239 196 0 0 150 &&
    check 27 7 4 239 197 7 4 144 &&
    check 27 7 4 239 216 2 7 97 &&
    check 27 7 4 239 217 7 4 20 &&
    check 27 7 4 239 218 1 0 25 &&
    check 27 7 4 239 221 1 5 59 &&
    check 27 7 4 239 226 5 0 146 &&
    check 27 7 4 239 227 0 0 145 &&
    check 27 7 4 239 228 0 0 97 &&
    check 27 7 4 239 229 5 0 98 &&
    check 27 7 4 239 230 3 1 247 &&
    check 27 7 4 239 250 3 1 126 &&
    check 29 0 0 105 50 2 4 98) = true := by decide
#print axioms interchange15
theorem interchange16 : (
    check 29 0 0 105 53 2 4 228 &&
    check 29 0 0 105 64 2 5 186 &&
    check 29 0 0 105 69 4 5 164 &&
    check 29 0 0 105 71 1 0 74 &&
    check 29 0 0 105 91 5 0 66 &&
    check 29 0 0 105 92 5 0 196 &&
    check 29 0 0 105 94 0 0 134 &&
    check 29 0 0 105 95 3 1 96 &&
    check 29 0 0 105 104 7 4 64 &&
    check 29 0 0 105 114 0 0 129 &&
    check 29 0 0 105 139 2 4 36 &&
    check 29 0 0 105 140 2 4 212 &&
    check 29 0 0 105 142 3 6 34 &&
    check 29 0 0 105 162 7 4 120 &&
    check 29 0 0 105 163 0 0 187 &&
    check 29 0 0 105 184 0 0 119 &&
    check 29 0 0 105 185 5 3 20 &&
    check 29 0 0 105 187 6 1 211 &&
    check 29 0 0 105 188 6 1 1 &&
    check 29 0 0 105 203 0 0 88) = true := by decide
#print axioms interchange16
theorem interchange17 : (
    check 29 0 0 105 208 0 7 44 &&
    check 29 0 0 105 209 7 4 87 &&
    check 29 0 0 105 226 5 0 146 &&
    check 29 0 0 105 227 0 0 145 &&
    check 29 0 0 105 228 0 0 97 &&
    check 29 0 0 105 229 5 0 98 &&
    check 29 0 0 105 230 3 1 247 &&
    check 29 0 0 105 252 4 5 56 &&
    check 32 1 0 64 50 2 4 98 &&
    check 32 1 0 64 58 2 4 44 &&
    check 32 1 0 64 62 0 0 232 &&
    check 32 1 0 64 63 7 4 248 &&
    check 32 1 0 64 64 2 5 186 &&
    check 32 1 0 64 69 4 5 164 &&
    check 32 1 0 64 77 4 5 33 &&
    check 32 1 0 64 83 5 0 12 &&
    check 32 1 0 64 91 5 0 66 &&
    check 32 1 0 64 94 0 0 134 &&
    check 32 1 0 64 95 3 1 96 &&
    check 32 1 0 64 97 2 7 237) = true := by decide
#print axioms interchange17
theorem interchange18 : (
    check 32 1 0 64 104 7 4 64 &&
    check 32 1 0 64 114 0 0 129 &&
    check 32 1 0 64 122 0 0 129 &&
    check 32 1 0 64 134 7 4 100 &&
    check 32 1 0 64 139 2 4 36 &&
    check 32 1 0 64 142 3 6 34 &&
    check 32 1 0 64 157 3 1 150 &&
    check 32 1 0 64 162 7 4 120 &&
    check 32 1 0 64 163 0 0 187 &&
    check 32 1 0 64 176 0 0 162 &&
    check 32 1 0 64 177 7 3 66 &&
    check 32 1 0 64 184 0 0 119 &&
    check 32 1 0 64 185 5 3 20 &&
    check 32 1 0 64 188 6 1 1 &&
    check 32 1 0 64 203 0 0 88 &&
    check 32 1 0 64 208 0 7 44 &&
    check 32 1 0 64 209 7 4 87 &&
    check 32 1 0 64 216 2 7 97 &&
    check 32 1 0 64 217 7 4 20 &&
    check 32 1 0 64 221 1 5 59) = true := by decide
#print axioms interchange18
theorem interchange19 : (
    check 32 1 0 64 226 5 0 146 &&
    check 32 1 0 64 227 0 0 145 &&
    check 32 1 0 64 230 3 1 247 &&
    check 32 1 0 64 238 3 1 49 &&
    check 32 1 0 64 252 4 5 56 &&
    check 34 4 5 135 58 2 4 44 &&
    check 34 4 5 135 61 2 4 128 &&
    check 34 4 5 135 62 0 0 232 &&
    check 34 4 5 135 64 2 5 186 &&
    check 34 4 5 135 71 1 0 74 &&
    check 34 4 5 135 77 4 5 33 &&
    check 34 4 5 135 91 5 0 66 &&
    check 34 4 5 135 92 5 0 196 &&
    check 34 4 5 135 95 3 1 96 &&
    check 34 4 5 135 97 2 7 237 &&
    check 34 4 5 135 104 7 4 64 &&
    check 34 4 5 135 122 0 0 129 &&
    check 34 4 5 135 139 2 4 36 &&
    check 34 4 5 135 140 2 4 212 &&
    check 34 4 5 135 157 3 1 150) = true := by decide
#print axioms interchange19
theorem interchange20 : (
    check 34 4 5 135 163 0 0 187 &&
    check 34 4 5 135 177 7 3 66 &&
    check 34 4 5 135 184 0 0 119 &&
    check 34 4 5 135 187 6 1 211 &&
    check 34 4 5 135 188 6 1 1 &&
    check 34 4 5 135 203 0 0 88 &&
    check 34 4 5 135 208 0 7 44 &&
    check 34 4 5 135 217 7 4 20 &&
    check 34 4 5 135 218 1 0 25 &&
    check 34 4 5 135 221 1 5 59 &&
    check 34 4 5 135 227 0 0 145 &&
    check 34 4 5 135 228 0 0 97 &&
    check 34 4 5 135 238 3 1 49 &&
    check 34 4 5 135 252 4 5 56 &&
    check 39 2 5 198 53 2 4 228 &&
    check 39 2 5 198 61 2 4 128 &&
    check 39 2 5 198 62 0 0 232 &&
    check 39 2 5 198 63 7 4 248 &&
    check 39 2 5 198 69 4 5 164 &&
    check 39 2 5 198 71 1 0 74) = true := by decide
#print axioms interchange20
theorem interchange21 : (
    check 39 2 5 198 77 4 5 33 &&
    check 39 2 5 198 84 5 0 54 &&
    check 39 2 5 198 92 5 0 196 &&
    check 39 2 5 198 94 0 0 134 &&
    check 39 2 5 198 95 3 1 96 &&
    check 39 2 5 198 97 2 7 237 &&
    check 39 2 5 198 104 7 4 64 &&
    check 39 2 5 198 114 0 0 129 &&
    check 39 2 5 198 122 0 0 129 &&
    check 39 2 5 198 134 7 4 100 &&
    check 39 2 5 198 140 2 4 212 &&
    check 39 2 5 198 142 3 6 34 &&
    check 39 2 5 198 157 3 1 150 &&
    check 39 2 5 198 162 7 4 120 &&
    check 39 2 5 198 163 0 0 187 &&
    check 39 2 5 198 176 0 0 162 &&
    check 39 2 5 198 177 7 3 66 &&
    check 39 2 5 198 184 0 0 119 &&
    check 39 2 5 198 185 5 3 20 &&
    check 39 2 5 198 187 6 1 211) = true := by decide
#print axioms interchange21
theorem interchange22 : (
    check 39 2 5 198 203 0 0 88 &&
    check 39 2 5 198 208 0 7 44 &&
    check 39 2 5 198 209 7 4 87 &&
    check 39 2 5 198 216 2 7 97 &&
    check 39 2 5 198 217 7 4 20 &&
    check 39 2 5 198 218 1 0 25 &&
    check 39 2 5 198 228 0 0 97 &&
    check 39 2 5 198 229 5 0 98 &&
    check 39 2 5 198 230 3 1 247 &&
    check 39 2 5 198 238 3 1 49 &&
    check 39 2 5 198 252 4 5 56 &&
    check 42 4 5 201 50 2 4 98 &&
    check 42 4 5 201 53 2 4 228 &&
    check 42 4 5 201 62 0 0 232 &&
    check 42 4 5 201 64 2 5 186 &&
    check 42 4 5 201 69 4 5 164 &&
    check 42 4 5 201 71 1 0 74 &&
    check 42 4 5 201 83 5 0 12 &&
    check 42 4 5 201 84 5 0 54 &&
    check 42 4 5 201 95 3 1 96) = true := by decide
#print axioms interchange22
theorem interchange23 : (
    check 42 4 5 201 97 2 7 237 &&
    check 42 4 5 201 104 7 4 64 &&
    check 42 4 5 201 114 0 0 129 &&
    check 42 4 5 201 139 2 4 36 &&
    check 42 4 5 201 140 2 4 212 &&
    check 42 4 5 201 157 3 1 150 &&
    check 42 4 5 201 163 0 0 187 &&
    check 42 4 5 201 176 0 0 162 &&
    check 42 4 5 201 185 5 3 20 &&
    check 42 4 5 201 187 6 1 211 &&
    check 42 4 5 201 188 6 1 1 &&
    check 42 4 5 201 203 0 0 88 &&
    check 42 4 5 201 209 7 4 87 &&
    check 42 4 5 201 216 2 7 97 &&
    check 42 4 5 201 218 1 0 25 &&
    check 42 4 5 201 221 1 5 59 &&
    check 42 4 5 201 227 0 0 145 &&
    check 42 4 5 201 228 0 0 97 &&
    check 42 4 5 201 230 3 1 247 &&
    check 42 4 5 201 252 4 5 56) = true := by decide
#print axioms interchange23
theorem interchange24 : (
    check 50 2 4 98 61 2 4 128 &&
    check 50 2 4 98 71 1 0 74 &&
    check 50 2 4 98 77 4 5 33 &&
    check 50 2 4 98 84 5 0 54 &&
    check 50 2 4 98 94 0 0 134 &&
    check 50 2 4 98 95 3 1 96 &&
    check 50 2 4 98 103 0 1 27 &&
    check 50 2 4 98 104 7 4 64 &&
    check 50 2 4 98 116 7 4 73 &&
    check 50 2 4 98 122 0 0 129 &&
    check 50 2 4 98 134 7 4 100 &&
    check 50 2 4 98 140 2 4 212 &&
    check 50 2 4 98 155 4 5 160 &&
    check 50 2 4 98 162 7 4 120 &&
    check 50 2 4 98 163 0 0 187 &&
    check 50 2 4 98 172 0 0 176 &&
    check 50 2 4 98 176 0 0 162 &&
    check 50 2 4 98 187 6 1 211 &&
    check 50 2 4 98 196 0 0 150 &&
    check 50 2 4 98 197 7 4 144) = true := by decide
#print axioms interchange24
theorem interchange25 : (
    check 50 2 4 98 203 0 0 88 &&
    check 50 2 4 98 216 2 7 97 &&
    check 50 2 4 98 217 7 4 20 &&
    check 50 2 4 98 228 0 0 97 &&
    check 50 2 4 98 229 5 0 98 &&
    check 50 2 4 98 238 3 1 49 &&
    check 50 2 4 98 252 4 5 56 &&
    check 53 2 4 228 58 2 4 44 &&
    check 53 2 4 228 64 2 5 186 &&
    check 53 2 4 228 77 4 5 33 &&
    check 53 2 4 228 83 5 0 12 &&
    check 53 2 4 228 94 0 0 134 &&
    check 53 2 4 228 95 3 1 96 &&
    check 53 2 4 228 103 0 1 27 &&
    check 53 2 4 228 104 7 4 64 &&
    check 53 2 4 228 116 7 4 73 &&
    check 53 2 4 228 122 0 0 129 &&
    check 53 2 4 228 134 7 4 100 &&
    check 53 2 4 228 139 2 4 36 &&
    check 53 2 4 228 155 4 5 160) = true := by decide
#print axioms interchange25
theorem interchange26 : (
    check 53 2 4 228 162 7 4 120 &&
    check 53 2 4 228 163 0 0 187 &&
    check 53 2 4 228 172 0 0 176 &&
    check 53 2 4 228 176 0 0 162 &&
    check 53 2 4 228 188 6 1 1 &&
    check 53 2 4 228 196 0 0 150 &&
    check 53 2 4 228 197 7 4 144 &&
    check 53 2 4 228 203 0 0 88 &&
    check 53 2 4 228 216 2 7 97 &&
    check 53 2 4 228 217 7 4 20 &&
    check 53 2 4 228 226 5 0 146 &&
    check 53 2 4 228 227 0 0 145 &&
    check 53 2 4 228 238 3 1 49 &&
    check 53 2 4 228 252 4 5 56 &&
    check 58 2 4 44 69 4 5 164 &&
    check 58 2 4 44 71 1 0 74 &&
    check 58 2 4 44 92 5 0 196 &&
    check 58 2 4 44 94 0 0 134 &&
    check 58 2 4 44 95 3 1 96 &&
    check 58 2 4 44 103 0 1 27) = true := by decide
#print axioms interchange26
theorem interchange27 : (
    check 58 2 4 44 104 7 4 64 &&
    check 58 2 4 44 114 0 0 129 &&
    check 58 2 4 44 124 7 4 7 &&
    check 58 2 4 44 140 2 4 212 &&
    check 58 2 4 44 142 3 6 34 &&
    check 58 2 4 44 155 4 5 160 &&
    check 58 2 4 44 162 7 4 120 &&
    check 58 2 4 44 163 0 0 187 &&
    check 58 2 4 44 172 0 0 176 &&
    check 58 2 4 44 184 0 0 119 &&
    check 58 2 4 44 185 5 3 20 &&
    check 58 2 4 44 187 6 1 211 &&
    check 58 2 4 44 196 0 0 150 &&
    check 58 2 4 44 197 7 4 144 &&
    check 58 2 4 44 203 0 0 88 &&
    check 58 2 4 44 208 0 7 44 &&
    check 58 2 4 44 209 7 4 87 &&
    check 58 2 4 44 228 0 0 97 &&
    check 58 2 4 44 229 5 0 98 &&
    check 58 2 4 44 230 3 1 247) = true := by decide
#print axioms interchange27
theorem interchange28 : (
    check 58 2 4 44 252 4 5 56 &&
    check 61 2 4 128 64 2 5 186 &&
    check 61 2 4 128 69 4 5 164 &&
    check 61 2 4 128 91 5 0 66 &&
    check 61 2 4 128 94 0 0 134 &&
    check 61 2 4 128 95 3 1 96 &&
    check 61 2 4 128 103 0 1 27 &&
    check 61 2 4 128 104 7 4 64 &&
    check 61 2 4 128 114 0 0 129 &&
    check 61 2 4 128 124 7 4 7 &&
    check 61 2 4 128 139 2 4 36 &&
    check 61 2 4 128 142 3 6 34 &&
    check 61 2 4 128 155 4 5 160 &&
    check 61 2 4 128 162 7 4 120 &&
    check 61 2 4 128 163 0 0 187 &&
    check 61 2 4 128 172 0 0 176 &&
    check 61 2 4 128 184 0 0 119 &&
    check 61 2 4 128 185 5 3 20 &&
    check 61 2 4 128 188 6 1 1 &&
    check 61 2 4 128 196 0 0 150) = true := by decide
#print axioms interchange28
theorem interchange29 : (
    check 61 2 4 128 197 7 4 144 &&
    check 61 2 4 128 203 0 0 88 &&
    check 61 2 4 128 208 0 7 44 &&
    check 61 2 4 128 209 7 4 87 &&
    check 61 2 4 128 226 5 0 146 &&
    check 61 2 4 128 227 0 0 145 &&
    check 61 2 4 128 230 3 1 247 &&
    check 61 2 4 128 252 4 5 56 &&
    check 62 0 0 232 64 2 5 186 &&
    check 62 0 0 232 69 4 5 164 &&
    check 62 0 0 232 71 1 0 74 &&
    check 62 0 0 232 77 4 5 33 &&
    check 62 0 0 232 83 5 0 12 &&
    check 62 0 0 232 84 5 0 54 &&
    check 62 0 0 232 91 5 0 66 &&
    check 62 0 0 232 92 5 0 196 &&
    check 62 0 0 232 103 0 1 27 &&
    check 62 0 0 232 116 7 4 73 &&
    check 62 0 0 232 124 7 4 7 &&
    check 62 0 0 232 155 4 5 160) = true := by decide
#print axioms interchange29
theorem interchange30 : (
    check 62 0 0 232 162 7 4 120 &&
    check 62 0 0 232 177 7 3 66 &&
    check 62 0 0 232 185 5 3 20 &&
    check 62 0 0 232 187 6 1 211 &&
    check 62 0 0 232 188 6 1 1 &&
    check 62 0 0 232 197 7 4 144 &&
    check 62 0 0 232 226 5 0 146 &&
    check 62 0 0 232 229 5 0 98 &&
    check 62 0 0 232 252 4 5 56 &&
    check 63 7 4 248 64 2 5 186 &&
    check 63 7 4 248 71 1 0 74 &&
    check 63 7 4 248 83 5 0 12 &&
    check 63 7 4 248 84 5 0 54 &&
    check 63 7 4 248 91 5 0 66 &&
    check 63 7 4 248 92 5 0 196 &&
    check 63 7 4 248 103 0 1 27 &&
    check 63 7 4 248 104 7 4 64 &&
    check 63 7 4 248 116 7 4 73 &&
    check 63 7 4 248 124 7 4 7 &&
    check 63 7 4 248 139 2 4 36) = true := by decide
#print axioms interchange30
theorem interchange31 : (
    check 63 7 4 248 140 2 4 212 &&
    check 63 7 4 248 163 0 0 187 &&
    check 63 7 4 248 172 0 0 176 &&
    check 63 7 4 248 176 0 0 162 &&
    check 63 7 4 248 184 0 0 119 &&
    check 63 7 4 248 196 0 0 150 &&
    check 63 7 4 248 203 0 0 88 &&
    check 63 7 4 248 208 0 7 44 &&
    check 63 7 4 248 216 2 7 97 &&
    check 63 7 4 248 227 0 0 145 &&
    check 63 7 4 248 228 0 0 97 &&
    check 64 2 5 186 84 5 0 54 &&
    check 64 2 5 186 92 5 0 196 &&
    check 64 2 5 186 94 0 0 134 &&
    check 64 2 5 186 95 3 1 96 &&
    check 64 2 5 186 97 2 7 237 &&
    check 64 2 5 186 104 7 4 64 &&
    check 64 2 5 186 116 7 4 73 &&
    check 64 2 5 186 124 7 4 7 &&
    check 64 2 5 186 134 7 4 100) = true := by decide
#print axioms interchange31
theorem interchange32 : (
    check 64 2 5 186 140 2 4 212 &&
    check 64 2 5 186 142 3 6 34 &&
    check 64 2 5 186 155 4 5 160 &&
    check 64 2 5 186 172 0 0 176 &&
    check 64 2 5 186 176 0 0 162 &&
    check 64 2 5 186 177 7 3 66 &&
    check 64 2 5 186 184 0 0 119 &&
    check 64 2 5 186 185 5 3 20 &&
    check 64 2 5 186 187 6 1 211 &&
    check 64 2 5 186 196 0 0 150 &&
    check 64 2 5 186 197 7 4 144 &&
    check 64 2 5 186 208 0 7 44 &&
    check 64 2 5 186 209 7 4 87 &&
    check 64 2 5 186 216 2 7 97 &&
    check 64 2 5 186 217 7 4 20 &&
    check 64 2 5 186 218 1 0 25 &&
    check 64 2 5 186 228 0 0 97 &&
    check 64 2 5 186 229 5 0 98 &&
    check 64 2 5 186 230 3 1 247 &&
    check 64 2 5 186 238 3 1 49) = true := by decide
#print axioms interchange32
theorem interchange33 : (
    check 64 2 5 186 250 3 1 126 &&
    check 69 4 5 164 91 5 0 66 &&
    check 69 4 5 164 92 5 0 196 &&
    check 69 4 5 164 95 3 1 96 &&
    check 69 4 5 164 97 2 7 237 &&
    check 69 4 5 164 104 7 4 64 &&
    check 69 4 5 164 124 7 4 7 &&
    check 69 4 5 164 139 2 4 36 &&
    check 69 4 5 164 140 2 4 212 &&
    check 69 4 5 164 155 4 5 160 &&
    check 69 4 5 164 172 0 0 176 &&
    check 69 4 5 164 177 7 3 66 &&
    check 69 4 5 164 184 0 0 119 &&
    check 69 4 5 164 187 6 1 211 &&
    check 69 4 5 164 188 6 1 1 &&
    check 69 4 5 164 196 0 0 150 &&
    check 69 4 5 164 208 0 7 44 &&
    check 69 4 5 164 217 7 4 20 &&
    check 69 4 5 164 218 1 0 25 &&
    check 69 4 5 164 221 1 5 59) = true := by decide
#print axioms interchange33
theorem interchange34 : (
    check 69 4 5 164 227 0 0 145 &&
    check 69 4 5 164 228 0 0 97 &&
    check 69 4 5 164 238 3 1 49 &&
    check 69 4 5 164 250 3 1 126 &&
    check 71 1 0 74 83 5 0 12 &&
    check 71 1 0 74 91 5 0 66 &&
    check 71 1 0 74 94 0 0 134 &&
    check 71 1 0 74 95 3 1 96 &&
    check 71 1 0 74 97 2 7 237 &&
    check 71 1 0 74 104 7 4 64 &&
    check 71 1 0 74 116 7 4 73 &&
    check 71 1 0 74 124 7 4 7 &&
    check 71 1 0 74 134 7 4 100 &&
    check 71 1 0 74 139 2 4 36 &&
    check 71 1 0 74 142 3 6 34 &&
    check 71 1 0 74 155 4 5 160 &&
    check 71 1 0 74 172 0 0 176 &&
    check 71 1 0 74 176 0 0 162 &&
    check 71 1 0 74 177 7 3 66 &&
    check 71 1 0 74 184 0 0 119) = true := by decide
#print axioms interchange34
theorem interchange35 : (
    check 71 1 0 74 185 5 3 20 &&
    check 71 1 0 74 188 6 1 1 &&
    check 71 1 0 74 196 0 0 150 &&
    check 71 1 0 74 197 7 4 144 &&
    check 71 1 0 74 208 0 7 44 &&
    check 71 1 0 74 209 7 4 87 &&
    check 71 1 0 74 216 2 7 97 &&
    check 71 1 0 74 217 7 4 20 &&
    check 71 1 0 74 221 1 5 59 &&
    check 71 1 0 74 226 5 0 146 &&
    check 71 1 0 74 227 0 0 145 &&
    check 71 1 0 74 230 3 1 247 &&
    check 71 1 0 74 238 3 1 49 &&
    check 71 1 0 74 250 3 1 126 &&
    check 77 4 5 33 83 5 0 12 &&
    check 77 4 5 33 84 5 0 54 &&
    check 77 4 5 33 95 3 1 96 &&
    check 77 4 5 33 97 2 7 237 &&
    check 77 4 5 33 104 7 4 64 &&
    check 77 4 5 33 116 7 4 73) = true := by decide
#print axioms interchange35
theorem interchange36 : (
    check 77 4 5 33 139 2 4 36 &&
    check 77 4 5 33 140 2 4 212 &&
    check 77 4 5 33 155 4 5 160 &&
    check 77 4 5 33 172 0 0 176 &&
    check 77 4 5 33 176 0 0 162 &&
    check 77 4 5 33 185 5 3 20 &&
    check 77 4 5 33 187 6 1 211 &&
    check 77 4 5 33 188 6 1 1 &&
    check 77 4 5 33 196 0 0 150 &&
    check 77 4 5 33 209 7 4 87 &&
    check 77 4 5 33 216 2 7 97 &&
    check 77 4 5 33 218 1 0 25 &&
    check 77 4 5 33 221 1 5 59 &&
    check 77 4 5 33 227 0 0 145 &&
    check 77 4 5 33 228 0 0 97 &&
    check 77 4 5 33 230 3 1 247 &&
    check 77 4 5 33 250 3 1 126 &&
    check 83 5 0 12 92 5 0 196 &&
    check 83 5 0 12 103 0 1 27 &&
    check 83 5 0 12 104 7 4 64) = true := by decide
#print axioms interchange36
theorem interchange37 : (
    check 83 5 0 12 114 0 0 129 &&
    check 83 5 0 12 124 7 4 7 &&
    check 83 5 0 12 134 7 4 100 &&
    check 83 5 0 12 140 2 4 212 &&
    check 83 5 0 12 157 3 1 150 &&
    check 83 5 0 12 162 7 4 120 &&
    check 83 5 0 12 163 0 0 187 &&
    check 83 5 0 12 172 0 0 176 &&
    check 83 5 0 12 184 0 0 119 &&
    check 83 5 0 12 185 5 3 20 &&
    check 83 5 0 12 196 0 0 150 &&
    check 83 5 0 12 197 7 4 144 &&
    check 83 5 0 12 203 0 0 88 &&
    check 83 5 0 12 209 7 4 87 &&
    check 83 5 0 12 218 1 0 25 &&
    check 83 5 0 12 228 0 0 97 &&
    check 83 5 0 12 229 5 0 98 &&
    check 83 5 0 12 238 3 1 49 &&
    check 83 5 0 12 250 3 1 126 &&
    check 84 5 0 54 91 5 0 66) = true := by decide
#print axioms interchange37
theorem interchange38 : (
    check 84 5 0 54 103 0 1 27 &&
    check 84 5 0 54 104 7 4 64 &&
    check 84 5 0 54 114 0 0 129 &&
    check 84 5 0 54 124 7 4 7 &&
    check 84 5 0 54 134 7 4 100 &&
    check 84 5 0 54 139 2 4 36 &&
    check 84 5 0 54 157 3 1 150 &&
    check 84 5 0 54 162 7 4 120 &&
    check 84 5 0 54 163 0 0 187 &&
    check 84 5 0 54 172 0 0 176 &&
    check 84 5 0 54 184 0 0 119 &&
    check 84 5 0 54 185 5 3 20 &&
    check 84 5 0 54 196 0 0 150 &&
    check 84 5 0 54 197 7 4 144 &&
    check 84 5 0 54 203 0 0 88 &&
    check 84 5 0 54 209 7 4 87 &&
    check 84 5 0 54 221 1 5 59 &&
    check 84 5 0 54 226 5 0 146 &&
    check 84 5 0 54 227 0 0 145 &&
    check 84 5 0 54 238 3 1 49) = true := by decide
#print axioms interchange38
theorem interchange39 : (
    check 84 5 0 54 250 3 1 126 &&
    check 91 5 0 66 103 0 1 27 &&
    check 91 5 0 66 104 7 4 64 &&
    check 91 5 0 66 116 7 4 73 &&
    check 91 5 0 66 122 0 0 129 &&
    check 91 5 0 66 140 2 4 212 &&
    check 91 5 0 66 142 3 6 34 &&
    check 91 5 0 66 157 3 1 150 &&
    check 91 5 0 66 162 7 4 120 &&
    check 91 5 0 66 163 0 0 187 &&
    check 91 5 0 66 172 0 0 176 &&
    check 91 5 0 66 176 0 0 162 &&
    check 91 5 0 66 177 7 3 66 &&
    check 91 5 0 66 196 0 0 150 &&
    check 91 5 0 66 197 7 4 144 &&
    check 91 5 0 66 203 0 0 88 &&
    check 91 5 0 66 216 2 7 97 &&
    check 91 5 0 66 217 7 4 20 &&
    check 91 5 0 66 218 1 0 25 &&
    check 91 5 0 66 228 0 0 97) = true := by decide
#print axioms interchange39
theorem interchange40 : (
    check 91 5 0 66 229 5 0 98 &&
    check 91 5 0 66 230 3 1 247 &&
    check 91 5 0 66 250 3 1 126 &&
    check 92 5 0 196 103 0 1 27 &&
    check 92 5 0 196 104 7 4 64 &&
    check 92 5 0 196 116 7 4 73 &&
    check 92 5 0 196 122 0 0 129 &&
    check 92 5 0 196 139 2 4 36 &&
    check 92 5 0 196 142 3 6 34 &&
    check 92 5 0 196 157 3 1 150 &&
    check 92 5 0 196 162 7 4 120 &&
    check 92 5 0 196 163 0 0 187 &&
    check 92 5 0 196 172 0 0 176 &&
    check 92 5 0 196 176 0 0 162 &&
    check 92 5 0 196 177 7 3 66 &&
    check 92 5 0 196 196 0 0 150 &&
    check 92 5 0 196 197 7 4 144 &&
    check 92 5 0 196 203 0 0 88 &&
    check 92 5 0 196 216 2 7 97 &&
    check 92 5 0 196 217 7 4 20) = true := by decide
#print axioms interchange40
theorem interchange41 : (
    check 92 5 0 196 221 1 5 59 &&
    check 92 5 0 196 226 5 0 146 &&
    check 92 5 0 196 227 0 0 145 &&
    check 92 5 0 196 230 3 1 247 &&
    check 92 5 0 196 250 3 1 126 &&
    check 94 0 0 134 103 0 1 27 &&
    check 94 0 0 134 104 7 4 64 &&
    check 94 0 0 134 114 0 0 129 &&
    check 94 0 0 134 122 0 0 129 &&
    check 94 0 0 134 139 2 4 36 &&
    check 94 0 0 134 140 2 4 212 &&
    check 94 0 0 134 163 0 0 187 &&
    check 94 0 0 134 172 0 0 176 &&
    check 94 0 0 134 177 7 3 66 &&
    check 94 0 0 134 185 5 3 20 &&
    check 94 0 0 134 196 0 0 150 &&
    check 94 0 0 134 203 0 0 88 &&
    check 94 0 0 134 209 7 4 87 &&
    check 94 0 0 134 217 7 4 20 &&
    check 94 0 0 134 227 0 0 145) = true := by decide
#print axioms interchange41
theorem interchange42 : (
    check 94 0 0 134 228 0 0 97 &&
    check 95 3 1 96 103 0 1 27 &&
    check 95 3 1 96 114 0 0 129 &&
    check 95 3 1 96 122 0 0 129 &&
    check 95 3 1 96 157 3 1 150 &&
    check 95 3 1 96 162 7 4 120 &&
    check 95 3 1 96 197 7 4 144 &&
    check 95 3 1 96 208 0 7 44 &&
    check 95 3 1 96 216 2 7 97 &&
    check 95 3 1 96 218 1 0 25 &&
    check 95 3 1 96 221 1 5 59 &&
    check 95 3 1 96 226 5 0 146 &&
    check 95 3 1 96 229 5 0 98 &&
    check 95 3 1 96 250 3 1 126 &&
    check 97 2 7 237 103 0 1 27 &&
    check 97 2 7 237 104 7 4 64 &&
    check 97 2 7 237 134 7 4 100 &&
    check 97 2 7 237 139 2 4 36 &&
    check 97 2 7 237 140 2 4 212 &&
    check 97 2 7 237 142 3 6 34) = true := by decide
#print axioms interchange42
theorem interchange43 : (
    check 97 2 7 237 162 7 4 120 &&
    check 97 2 7 237 163 0 0 187 &&
    check 97 2 7 237 172 0 0 176 &&
    check 97 2 7 237 196 0 0 150 &&
    check 97 2 7 237 197 7 4 144 &&
    check 97 2 7 237 203 0 0 88 &&
    check 97 2 7 237 226 5 0 146 &&
    check 97 2 7 237 227 0 0 145 &&
    check 97 2 7 237 228 0 0 97 &&
    check 97 2 7 237 229 5 0 98 &&
    check 97 2 7 237 230 3 1 247 &&
    check 97 2 7 237 238 3 1 49 &&
    check 103 0 1 27 104 7 4 64 &&
    check 103 0 1 27 134 7 4 100 &&
    check 103 0 1 27 139 2 4 36 &&
    check 103 0 1 27 140 2 4 212 &&
    check 103 0 1 27 142 3 6 34 &&
    check 103 0 1 27 176 0 0 162 &&
    check 103 0 1 27 177 7 3 66 &&
    check 103 0 1 27 184 0 0 119) = true := by decide
#print axioms interchange43
theorem interchange44 : (
    check 103 0 1 27 185 5 3 20 &&
    check 103 0 1 27 187 6 1 211 &&
    check 103 0 1 27 188 6 1 1 &&
    check 103 0 1 27 208 0 7 44 &&
    check 103 0 1 27 209 7 4 87 &&
    check 103 0 1 27 216 2 7 97 &&
    check 103 0 1 27 217 7 4 20 &&
    check 103 0 1 27 218 1 0 25 &&
    check 103 0 1 27 221 1 5 59 &&
    check 103 0 1 27 226 5 0 146 &&
    check 103 0 1 27 227 0 0 145 &&
    check 103 0 1 27 228 0 0 97 &&
    check 103 0 1 27 229 5 0 98 &&
    check 103 0 1 27 230 3 1 247 &&
    check 103 0 1 27 238 3 1 49 &&
    check 104 7 4 64 114 0 0 129 &&
    check 104 7 4 64 116 7 4 73 &&
    check 104 7 4 64 122 0 0 129 &&
    check 104 7 4 64 124 7 4 7 &&
    check 114 0 0 129 116 7 4 73) = true := by decide
#print axioms interchange44
theorem interchange45 : (
    check 114 0 0 129 134 7 4 100 &&
    check 114 0 0 129 139 2 4 36 &&
    check 114 0 0 129 140 2 4 212 &&
    check 114 0 0 129 155 4 5 160 &&
    check 114 0 0 129 172 0 0 176 &&
    check 114 0 0 129 176 0 0 162 &&
    check 114 0 0 129 187 6 1 211 &&
    check 114 0 0 129 188 6 1 1 &&
    check 114 0 0 129 196 0 0 150 &&
    check 114 0 0 129 197 7 4 144 &&
    check 114 0 0 129 216 2 7 97 &&
    check 114 0 0 129 217 7 4 20 &&
    check 114 0 0 129 226 5 0 146 &&
    check 114 0 0 129 227 0 0 145 &&
    check 114 0 0 129 228 0 0 97 &&
    check 114 0 0 129 229 5 0 98 &&
    check 114 0 0 129 238 3 1 49 &&
    check 116 7 4 73 134 7 4 100 &&
    check 116 7 4 73 139 2 4 36 &&
    check 116 7 4 73 140 2 4 212) = true := by decide
#print axioms interchange45
theorem interchange46 : (
    check 116 7 4 73 157 3 1 150 &&
    check 116 7 4 73 162 7 4 120 &&
    check 116 7 4 73 163 0 0 187 &&
    check 116 7 4 73 184 0 0 119 &&
    check 116 7 4 73 185 5 3 20 &&
    check 116 7 4 73 203 0 0 88 &&
    check 116 7 4 73 209 7 4 87 &&
    check 116 7 4 73 218 1 0 25 &&
    check 116 7 4 73 221 1 5 59 &&
    check 116 7 4 73 226 5 0 146 &&
    check 116 7 4 73 227 0 0 145 &&
    check 116 7 4 73 228 0 0 97 &&
    check 116 7 4 73 229 5 0 98 &&
    check 116 7 4 73 238 3 1 49 &&
    check 122 0 0 129 124 7 4 7 &&
    check 122 0 0 129 139 2 4 36 &&
    check 122 0 0 129 140 2 4 212 &&
    check 122 0 0 129 142 3 6 34 &&
    check 122 0 0 129 155 4 5 160 &&
    check 122 0 0 129 172 0 0 176) = true := by decide
#print axioms interchange46
theorem interchange47 : (
    check 122 0 0 129 184 0 0 119 &&
    check 122 0 0 129 185 5 3 20 &&
    check 122 0 0 129 187 6 1 211 &&
    check 122 0 0 129 188 6 1 1 &&
    check 122 0 0 129 196 0 0 150 &&
    check 122 0 0 129 197 7 4 144 &&
    check 122 0 0 129 208 0 7 44 &&
    check 122 0 0 129 209 7 4 87 &&
    check 122 0 0 129 226 5 0 146 &&
    check 122 0 0 129 227 0 0 145 &&
    check 122 0 0 129 228 0 0 97 &&
    check 122 0 0 129 229 5 0 98 &&
    check 122 0 0 129 230 3 1 247 &&
    check 124 7 4 7 139 2 4 36 &&
    check 124 7 4 7 140 2 4 212 &&
    check 124 7 4 7 142 3 6 34 &&
    check 124 7 4 7 157 3 1 150 &&
    check 124 7 4 7 162 7 4 120 &&
    check 124 7 4 7 163 0 0 187 &&
    check 124 7 4 7 176 0 0 162) = true := by decide
#print axioms interchange47
theorem interchange48 : (
    check 124 7 4 7 177 7 3 66 &&
    check 124 7 4 7 203 0 0 88 &&
    check 124 7 4 7 216 2 7 97 &&
    check 124 7 4 7 217 7 4 20 &&
    check 124 7 4 7 218 1 0 25 &&
    check 124 7 4 7 221 1 5 59 &&
    check 124 7 4 7 226 5 0 146 &&
    check 124 7 4 7 227 0 0 145 &&
    check 124 7 4 7 228 0 0 97 &&
    check 124 7 4 7 229 5 0 98 &&
    check 124 7 4 7 230 3 1 247 &&
    check 134 7 4 100 162 7 4 120 &&
    check 134 7 4 100 163 0 0 187 &&
    check 134 7 4 100 176 0 0 162 &&
    check 134 7 4 100 177 7 3 66 &&
    check 134 7 4 100 196 0 0 150 &&
    check 134 7 4 100 197 7 4 144 &&
    check 134 7 4 100 208 0 7 44 &&
    check 134 7 4 100 209 7 4 87 &&
    check 134 7 4 100 226 5 0 146) = true := by decide
#print axioms interchange48
theorem interchange49 : (
    check 134 7 4 100 227 0 0 145 &&
    check 134 7 4 100 228 0 0 97 &&
    check 134 7 4 100 229 5 0 98 &&
    check 139 2 4 36 163 0 0 187 &&
    check 139 2 4 36 176 0 0 162 &&
    check 139 2 4 36 184 0 0 119 &&
    check 139 2 4 36 196 0 0 150 &&
    check 139 2 4 36 209 7 4 87 &&
    check 139 2 4 36 217 7 4 20 &&
    check 139 2 4 36 228 0 0 97 &&
    check 139 2 4 36 230 3 1 247 &&
    check 139 2 4 36 238 3 1 49 &&
    check 140 2 4 212 163 0 0 187 &&
    check 140 2 4 212 176 0 0 162 &&
    check 140 2 4 212 184 0 0 119 &&
    check 140 2 4 212 196 0 0 150 &&
    check 140 2 4 212 209 7 4 87 &&
    check 140 2 4 212 217 7 4 20 &&
    check 140 2 4 212 227 0 0 145 &&
    check 140 2 4 212 230 3 1 247) = true := by decide
#print axioms interchange49
theorem interchange50 : (
    check 140 2 4 212 238 3 1 49 &&
    check 142 3 6 34 162 7 4 120 &&
    check 142 3 6 34 163 0 0 187 &&
    check 142 3 6 34 184 0 0 119 &&
    check 142 3 6 34 185 5 3 20 &&
    check 142 3 6 34 196 0 0 150 &&
    check 142 3 6 34 197 7 4 144 &&
    check 142 3 6 34 216 2 7 97 &&
    check 142 3 6 34 217 7 4 20 &&
    check 142 3 6 34 226 5 0 146 &&
    check 142 3 6 34 227 0 0 145 &&
    check 142 3 6 34 228 0 0 97 &&
    check 142 3 6 34 229 5 0 98 &&
    check 155 4 5 160 157 3 1 150 &&
    check 155 4 5 160 162 7 4 120 &&
    check 155 4 5 160 163 0 0 187 &&
    check 155 4 5 160 208 0 7 44 &&
    check 155 4 5 160 209 7 4 87 &&
    check 155 4 5 160 216 2 7 97 &&
    check 155 4 5 160 217 7 4 20) = true := by decide
#print axioms interchange50
theorem interchange51 : (
    check 155 4 5 160 218 1 0 25 &&
    check 155 4 5 160 221 1 5 59 &&
    check 155 4 5 160 226 5 0 146 &&
    check 155 4 5 160 227 0 0 145 &&
    check 155 4 5 160 228 0 0 97 &&
    check 155 4 5 160 229 5 0 98 &&
    check 155 4 5 160 230 3 1 247 &&
    check 155 4 5 160 238 3 1 49 &&
    check 157 3 1 150 176 0 0 162 &&
    check 157 3 1 150 177 7 3 66 &&
    check 157 3 1 150 184 0 0 119 &&
    check 157 3 1 150 185 5 3 20 &&
    check 157 3 1 150 187 6 1 211 &&
    check 157 3 1 150 188 6 1 1 &&
    check 157 3 1 150 196 0 0 150 &&
    check 157 3 1 150 197 7 4 144 &&
    check 157 3 1 150 226 5 0 146 &&
    check 157 3 1 150 227 0 0 145 &&
    check 157 3 1 150 228 0 0 97 &&
    check 157 3 1 150 229 5 0 98) = true := by decide
#print axioms interchange51
theorem interchange52 : (
    check 157 3 1 150 230 3 1 247 &&
    check 157 3 1 150 238 3 1 49 &&
    check 162 7 4 120 176 0 0 162 &&
    check 162 7 4 120 184 0 0 119 &&
    check 162 7 4 120 187 6 1 211 &&
    check 162 7 4 120 188 6 1 1 &&
    check 162 7 4 120 196 0 0 150 &&
    check 162 7 4 120 209 7 4 87 &&
    check 162 7 4 120 217 7 4 20 &&
    check 162 7 4 120 218 1 0 25 &&
    check 162 7 4 120 221 1 5 59 &&
    check 162 7 4 120 227 0 0 145 &&
    check 162 7 4 120 228 0 0 97 &&
    check 162 7 4 120 250 3 1 126 &&
    check 163 0 0 187 172 0 0 176 &&
    check 163 0 0 187 177 7 3 66 &&
    check 163 0 0 187 185 5 3 20 &&
    check 163 0 0 187 187 6 1 211 &&
    check 163 0 0 187 188 6 1 1 &&
    check 163 0 0 187 197 7 4 144) = true := by decide
#print axioms interchange52
theorem interchange53 : (
    check 163 0 0 187 208 0 7 44 &&
    check 163 0 0 187 216 2 7 97 &&
    check 163 0 0 187 218 1 0 25 &&
    check 163 0 0 187 221 1 5 59 &&
    check 163 0 0 187 226 5 0 146 &&
    check 163 0 0 187 229 5 0 98 &&
    check 163 0 0 187 250 3 1 126 &&
    check 172 0 0 176 176 0 0 162 &&
    check 172 0 0 176 184 0 0 119 &&
    check 172 0 0 176 209 7 4 87 &&
    check 172 0 0 176 217 7 4 20 &&
    check 172 0 0 176 227 0 0 145 &&
    check 172 0 0 176 228 0 0 97 &&
    check 172 0 0 176 230 3 1 247 &&
    check 172 0 0 176 238 3 1 49 &&
    check 176 0 0 162 185 5 3 20 &&
    check 176 0 0 162 197 7 4 144 &&
    check 176 0 0 162 203 0 0 88 &&
    check 176 0 0 162 218 1 0 25 &&
    check 176 0 0 162 221 1 5 59) = true := by decide
#print axioms interchange53
theorem interchange54 : (
    check 176 0 0 162 226 5 0 146 &&
    check 176 0 0 162 229 5 0 98 &&
    check 176 0 0 162 250 3 1 126 &&
    check 177 7 3 66 184 0 0 119 &&
    check 177 7 3 66 196 0 0 150 &&
    check 177 7 3 66 216 2 7 97 &&
    check 177 7 3 66 218 1 0 25 &&
    check 177 7 3 66 221 1 5 59 &&
    check 177 7 3 66 227 0 0 145 &&
    check 177 7 3 66 228 0 0 97 &&
    check 177 7 3 66 230 3 1 247 &&
    check 177 7 3 66 250 3 1 126 &&
    check 184 0 0 119 197 7 4 144 &&
    check 184 0 0 119 203 0 0 88 &&
    check 184 0 0 119 216 2 7 97 &&
    check 184 0 0 119 218 1 0 25 &&
    check 184 0 0 119 221 1 5 59 &&
    check 184 0 0 119 226 5 0 146 &&
    check 184 0 0 119 229 5 0 98 &&
    check 184 0 0 119 250 3 1 126) = true := by decide
#print axioms interchange54
theorem interchange55 : (
    check 185 5 3 20 196 0 0 150 &&
    check 185 5 3 20 208 0 7 44 &&
    check 185 5 3 20 217 7 4 20 &&
    check 185 5 3 20 218 1 0 25 &&
    check 185 5 3 20 221 1 5 59 &&
    check 185 5 3 20 227 0 0 145 &&
    check 185 5 3 20 228 0 0 97 &&
    check 185 5 3 20 238 3 1 49 &&
    check 185 5 3 20 250 3 1 126 &&
    check 187 6 1 211 196 0 0 150 &&
    check 187 6 1 211 197 7 4 144 &&
    check 187 6 1 211 208 0 7 44 &&
    check 187 6 1 211 209 7 4 87 &&
    check 187 6 1 211 216 2 7 97 &&
    check 187 6 1 211 217 7 4 20 &&
    check 187 6 1 211 221 1 5 59 &&
    check 187 6 1 211 226 5 0 146 &&
    check 187 6 1 211 227 0 0 145 &&
    check 187 6 1 211 230 3 1 247 &&
    check 187 6 1 211 238 3 1 49) = true := by decide
#print axioms interchange55
theorem interchange56 : (
    check 187 6 1 211 250 3 1 126 &&
    check 188 6 1 1 196 0 0 150 &&
    check 188 6 1 1 197 7 4 144 &&
    check 188 6 1 1 208 0 7 44 &&
    check 188 6 1 1 209 7 4 87 &&
    check 188 6 1 1 216 2 7 97 &&
    check 188 6 1 1 217 7 4 20 &&
    check 188 6 1 1 218 1 0 25 &&
    check 188 6 1 1 228 0 0 97 &&
    check 188 6 1 1 229 5 0 98 &&
    check 188 6 1 1 230 3 1 247 &&
    check 188 6 1 1 238 3 1 49 &&
    check 188 6 1 1 250 3 1 126 &&
    check 196 0 0 150 203 0 0 88 &&
    check 196 0 0 150 208 0 7 44 &&
    check 196 0 0 150 216 2 7 97 &&
    check 196 0 0 150 218 1 0 25 &&
    check 196 0 0 150 221 1 5 59 &&
    check 196 0 0 150 226 5 0 146 &&
    check 196 0 0 150 229 5 0 98) = true := by decide
#print axioms interchange56
theorem interchange57 : (
    check 196 0 0 150 252 4 5 56 &&
    check 197 7 4 144 209 7 4 87 &&
    check 197 7 4 144 217 7 4 20 &&
    check 197 7 4 144 218 1 0 25 &&
    check 197 7 4 144 221 1 5 59 &&
    check 197 7 4 144 227 0 0 145 &&
    check 197 7 4 144 228 0 0 97 &&
    check 197 7 4 144 252 4 5 56 &&
    check 203 0 0 88 209 7 4 87 &&
    check 203 0 0 88 217 7 4 20 &&
    check 203 0 0 88 227 0 0 145 &&
    check 203 0 0 88 228 0 0 97 &&
    check 203 0 0 88 230 3 1 247 &&
    check 203 0 0 88 238 3 1 49 &&
    check 208 0 7 44 217 7 4 20 &&
    check 208 0 7 44 227 0 0 145 &&
    check 208 0 7 44 228 0 0 97 &&
    check 208 0 7 44 230 3 1 247 &&
    check 208 0 7 44 252 4 5 56 &&
    check 209 7 4 87 216 2 7 97) = true := by decide
#print axioms interchange57
theorem interchange58 : (
    check 209 7 4 87 226 5 0 146 &&
    check 209 7 4 87 229 5 0 98 &&
    check 209 7 4 87 252 4 5 56 &&
    check 216 2 7 97 227 0 0 145 &&
    check 216 2 7 97 228 0 0 97 &&
    check 216 2 7 97 238 3 1 49 &&
    check 216 2 7 97 252 4 5 56 &&
    check 217 7 4 20 226 5 0 146 &&
    check 217 7 4 20 229 5 0 98 &&
    check 217 7 4 20 252 4 5 56 &&
    check 218 1 0 25 226 5 0 146 &&
    check 218 1 0 25 227 0 0 145 &&
    check 218 1 0 25 230 3 1 247 &&
    check 218 1 0 25 238 3 1 49 &&
    check 218 1 0 25 252 4 5 56 &&
    check 221 1 5 59 228 0 0 97 &&
    check 221 1 5 59 229 5 0 98 &&
    check 221 1 5 59 230 3 1 247 &&
    check 221 1 5 59 238 3 1 49 &&
    check 221 1 5 59 252 4 5 56) = true := by decide
#print axioms interchange58
theorem interchange59 : (
    check 226 5 0 146 228 0 0 97 &&
    check 226 5 0 146 250 3 1 126 &&
    check 226 5 0 146 252 4 5 56 &&
    check 227 0 0 145 229 5 0 98 &&
    check 227 0 0 145 250 3 1 126 &&
    check 227 0 0 145 252 4 5 56 &&
    check 228 0 0 97 250 3 1 126 &&
    check 228 0 0 97 252 4 5 56 &&
    check 229 5 0 98 250 3 1 126 &&
    check 229 5 0 98 252 4 5 56 &&
    check 230 3 1 247 250 3 1 126 &&
    check 230 3 1 247 252 4 5 56 &&
    check 238 3 1 49 250 3 1 126 &&
    check 238 3 1 49 252 4 5 56 &&
    check 250 3 1 126 252 4 5 56) = true := by decide
#print axioms interchange59
theorem balance0 : (
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1, -1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0)) = true := by decide
#print axioms balance0
theorem balance1 : (
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0)) = true := by decide
#print axioms balance1
theorem balance2 : (
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([-1, 1] : List Int).sum == 0) &&
    (([1, -1] : List Int).sum == 0)) = true := by decide
#print axioms balance2
theorem oddMass : ([1, -1, -1, 1, 1, -1, 1, 1, -1, -1, 1, 1, -1, 1, -1, 1, 1, 1, 1, -1, -1, 1, -1, 1, 1, -1, -1, -1, 1] : List Int).sum % 2 = 1 := by decide
#print axioms oddMass
end SelectorFree
