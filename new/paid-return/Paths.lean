import Std
namespace Paid
set_option maxHeartbeats 48000000
set_option maxRecDepth 10000
abbrev V := BitVec 8
def row (x : V) : V :=
  (if x.getLsbD 0 then 22 else 0) ^^^ (if x.getLsbD 1 then 41 else 0) ^^^
  (if x.getLsbD 2 then 73 else 0) ^^^ (if x.getLsbD 3 then 134 else 0) ^^^
  (if x.getLsbD 4 then 97 else 0) ^^^ (if x.getLsbD 5 then 146 else 0) ^^^
  (if x.getLsbD 6 then 148 else 0) ^^^ (if x.getLsbD 7 then 104 else 0)
def hot (a x : V) : Bool :=
  let y := row a &&& x
  (y.getLsbD 0 ^^ y.getLsbD 1 ^^ y.getLsbD 2 ^^ y.getLsbD 3) ^^
  (y.getLsbD 4 ^^ y.getLsbD 5 ^^ y.getLsbD 6 ^^ y.getLsbD 7)
def turn (a x : V) := if hot a x then x ^^^ a else x
def A (i : Bool) : V := if i then 243 else 7
def R (j : Bool) : V := if j then 41 else 197
def T (k : Bool) : V := if k then 209 else 11
theorem loop (i j k : Bool) :
  let m := turn (A i) (R j)
  hot m (T k) = (i && j) ∧
  turn m (T k) = T (k ^^ (i && j)) ∧ turn (A i) m = R j := by
 decide +revert

def q (x : V) : Bool :=
  (x.getLsbD 0 ^^ (x.getLsbD 1 && !x.getLsbD 0)) ^^
  (x.getLsbD 2 && !x.getLsbD 0) ^^
  (x.getLsbD 3 && !(x.getLsbD 1 ^^ x.getLsbD 2)) ^^
  (x.getLsbD 4 && !x.getLsbD 0) ^^
  (x.getLsbD 5 && !(x.getLsbD 1 ^^ x.getLsbD 4)) ^^
  (x.getLsbD 6 && !(x.getLsbD 2 ^^ x.getLsbD 4)) ^^
  (x.getLsbD 7 && !(x.getLsbD 3 ^^ x.getLsbD 5 ^^ x.getLsbD 6))

def rank (x : V) : Nat :=
 if x == 6 then 0 else (if hot 6 x then 1 else 2) + (if q x then 1 else 0)
def run (x : V) : List V → V
 | [] => x
 | a::as => run (turn a x) as

def ok (x : V) : List V → Bool
 | [] => x == 6
 | a::as => ((a == 6 || q a) && hot a x && ok (turn a x) as)
def certified (x : V) (p : List V) : Bool := ok x p && (rank x == p.length)
theorem path1 : (certified 1 [34, 6, 35] && certified 2 [211, 6, 209] && certified 3 [218, 6, 217] && certified 4 [35, 6, 39] && certified 5 [34, 6, 39] && certified 6 [] && certified 7 [221, 6, 218] && certified 8 [34, 6, 42]) = true := by decide
theorem path9 : (certified 9 [48, 63] && certified 10 [78, 6, 68] && certified 11 [216, 6, 211] && certified 12 [34, 6, 46] && certified 13 [35, 6, 46] && certified 14 [187, 6, 181] && certified 15 [217, 208] && certified 16 [200, 6, 216]) = true := by decide
theorem path17 : (certified 17 [212, 6, 197] && certified 18 [41, 61] && certified 19 [34, 6, 49] && certified 20 [178, 160] && certified 21 [209, 6, 196] && certified 22 [35, 6, 53] && certified 23 [34, 6, 53] && certified 24 [207, 209]) = true := by decide
theorem path25 : (certified 25 [208, 207] && certified 26 [34, 62] && certified 27 [41, 6, 50] && certified 28 [202, 208] && certified 29 [32, 6, 61] && certified 30 [34, 58] && certified 31 [35, 58] && certified 32 [6, 32]) = true := by decide
theorem path33 : (certified 33 [39] && certified 34 [6, 34] && certified 35 [6, 35] && certified 36 [34] && certified 37 [35] && certified 38 [32] && certified 39 [6, 39] && certified 40 [46]) = true := by decide
theorem path41 : (certified 41 [6, 41] && certified 42 [6, 42] && certified 43 [6, 43] && certified 44 [42] && certified 45 [43] && certified 46 [6, 46] && certified 47 [41] && certified 48 [6, 48]) = true := by decide
theorem path49 : (certified 49 [6, 49] && certified 50 [6, 50] && certified 51 [53] && certified 52 [50] && certified 53 [6, 53] && certified 54 [48] && certified 55 [49] && certified 56 [62]) = true := by decide
theorem path57 : (certified 57 [63] && certified 58 [6, 58] && certified 59 [61] && certified 60 [58] && certified 61 [6, 61] && certified 62 [6, 62] && certified 63 [6, 63] && certified 64 [6, 64]) = true := by decide
theorem path65 : (certified 65 [71] && certified 66 [68] && certified 67 [69] && certified 68 [6, 68] && certified 69 [6, 69] && certified 70 [64] && certified 71 [6, 71] && certified 72 [78]) = true := by decide
theorem path73 : (certified 73 [6, 73] && certified 74 [76] && certified 75 [77] && certified 76 [6, 76] && certified 77 [6, 77] && certified 78 [6, 78] && certified 79 [73] && certified 80 [6, 80]) = true := by decide
theorem path81 : (certified 81 [6, 81] && certified 82 [84] && certified 83 [6, 83] && certified 84 [6, 84] && certified 85 [83] && certified 86 [80] && certified 87 [81] && certified 88 [94]) = true := by decide
theorem path89 : (certified 89 [95] && certified 90 [92] && certified 91 [6, 91] && certified 92 [6, 92] && certified 93 [91] && certified 94 [6, 94] && certified 95 [6, 95] && certified 96 [34, 68]) = true := by decide
theorem path97 : (certified 97 [48, 6, 81] && certified 98 [199, 163] && certified 99 [177, 212] && certified 100 [34, 64] && certified 101 [35, 64] && certified 102 [81, 49] && certified 103 [197, 6, 162] && certified 104 [188, 6, 212]) = true := by decide
theorem path105 : (certified 105 [34, 77] && certified 106 [172, 192] && certified 107 [168, 197] && certified 108 [35, 73] && certified 109 [34, 73] && certified 110 [43, 6, 69] && certified 111 [203, 162] && certified 112 [160, 6, 208]) = true := by decide
theorem path113 : (certified 113 [196, 6, 181] && certified 114 [34, 6, 80] && certified 115 [41, 92] && certified 116 [176, 6, 196] && certified 117 [163, 208] && certified 118 [34, 6, 84] && certified 119 [35, 6, 84] && certified 120 [42, 84]) = true := by decide
theorem path121 : (certified 121 [162, 221] && certified 122 [41, 6, 83] && certified 123 [34, 95] && certified 124 [94, 6, 34] && certified 125 [192, 187] && certified 126 [35, 91] && certified 127 [34, 91] && certified 128 [80, 6, 208]) = true := by decide
theorem path129 : (certified 129 [185, 62] && certified 130 [35, 167] && certified 131 [34, 167] && certified 132 [77, 207] && certified 133 [76, 207] && certified 134 [41, 6, 175] && certified 135 [34, 163] && certified 136 [184, 6, 48]) = true := by decide
theorem path137 : (certified 137 [181, 58] && certified 138 [34, 6, 168] && certified 139 [35, 6, 168] && certified 140 [46, 6, 162] && certified 141 [173, 6, 32] && certified 142 [34, 6, 172] && certified 143 [41, 160] && certified 144 [35, 181]) = true := by decide
theorem path145 : (certified 145 [34, 181] && certified 146 [63, 6, 173] && certified 147 [167, 50] && certified 148 [64, 6, 212] && certified 149 [34, 177] && certified 150 [95, 207] && certified 151 [64, 209] && certified 152 [34, 188]) = true := by decide
theorem path153 : (certified 153 [35, 188] && certified 154 [68, 216] && certified 155 [84, 6, 207] && certified 156 [34, 184] && certified 157 [48, 6, 173] && certified 158 [69, 221] && certified 159 [49, 168] && certified 160 [6, 160]) = true := by decide
theorem path161 : (certified 161 [167] && certified 162 [6, 162] && certified 163 [6, 163] && certified 164 [162] && certified 165 [163] && certified 166 [160] && certified 167 [6, 167] && certified 168 [6, 168]) = true := by decide
theorem path169 : (certified 169 [175] && certified 170 [172] && certified 171 [173] && certified 172 [6, 172] && certified 173 [6, 173] && certified 174 [168] && certified 175 [6, 175] && certified 176 [6, 176]) = true := by decide
theorem path177 : (certified 177 [6, 177] && certified 178 [6, 178] && certified 179 [181] && certified 180 [178] && certified 181 [6, 181] && certified 182 [176] && certified 183 [177] && certified 184 [6, 184]) = true := by decide
theorem path185 : (certified 185 [6, 185] && certified 186 [188] && certified 187 [6, 187] && certified 188 [6, 188] && certified 189 [187] && certified 190 [184] && certified 191 [185] && certified 192 [6, 192]) = true := by decide
theorem path193 : (certified 193 [199] && certified 194 [196] && certified 195 [197] && certified 196 [6, 196] && certified 197 [6, 197] && certified 198 [192] && certified 199 [6, 199] && certified 200 [6, 200]) = true := by decide
theorem path201 : (certified 201 [207] && certified 202 [6, 202] && certified 203 [6, 203] && certified 204 [202] && certified 205 [203] && certified 206 [200] && certified 207 [6, 207] && certified 208 [6, 208]) = true := by decide
theorem path209 : (certified 209 [6, 209] && certified 210 [212] && certified 211 [6, 211] && certified 212 [6, 212] && certified 213 [211] && certified 214 [208] && certified 215 [209] && certified 216 [6, 216]) = true := by decide
theorem path217 : (certified 217 [6, 217] && certified 218 [6, 218] && certified 219 [221] && certified 220 [218] && certified 221 [6, 221] && certified 222 [216] && certified 223 [217] && certified 224 [39, 6, 199]) = true := by decide
theorem path225 : (certified 225 [34, 197] && certified 226 [34, 6, 192] && certified 227 [35, 6, 192] && certified 228 [48, 6, 212] && certified 229 [73, 6, 172] && certified 230 [34, 6, 196] && certified 231 [41, 200] && certified 232 [175, 6, 71]) = true := by decide
theorem path233 : (certified 233 [83, 188] && certified 234 [35, 207] && certified 235 [34, 207] && certified 236 [62, 212] && certified 237 [71, 172] && certified 238 [41, 6, 199] && certified 239 [34, 203] && certified 240 [34, 212]) = true := by decide
theorem path241 : (certified 241 [35, 212] && certified 242 [41, 221] && certified 243 [35, 6, 208] && certified 244 [34, 208] && certified 245 [48, 6, 197] && certified 246 [92, 172] && certified 247 [58, 203] && certified 248 [35, 221]) = true := by decide
theorem path249 : (certified 249 [34, 221] && certified 250 [53, 6, 207] && certified 251 [50, 207] && certified 252 [64, 6, 188] && certified 253 [34, 217] && certified 254 [61, 197] && certified 255 [91, 162]) = true := by decide
#print axioms path249
theorem pathWide1 : (certified 1 [34, 6, 35] && certified 2 [199, 6, 197] && certified 3 [32, 6, 35] && certified 4 [217, 6, 221] && certified 5 [34, 6, 39] && certified 6 [] && certified 7 [32, 6, 39] && certified 8 [34, 6, 42]) = true := by decide
theorem pathWide9 : (certified 9 [207, 192] && certified 10 [32, 6, 42] && certified 11 [216, 6, 211] && certified 12 [34, 6, 46] && certified 13 [208, 6, 221] && certified 14 [32, 6, 46] && certified 15 [209, 216] && certified 16 [212, 6, 196]) = true := by decide
theorem pathWide17 : (certified 17 [32, 6, 49] && certified 18 [197, 209] && certified 19 [34, 6, 49] && certified 20 [202, 216] && certified 21 [32, 6, 53] && certified 22 [167, 6, 177] && certified 23 [34, 6, 53] && certified 24 [32, 62]) = true := by decide
theorem pathWide25 : (certified 25 [81, 78] && certified 26 [34, 62] && certified 27 [211, 6, 200] && certified 28 [32, 58] && certified 29 [177, 6, 172] && certified 30 [34, 58] && certified 31 [187, 162] && certified 32 [6, 32]) = true := by decide
theorem pathWide33 : (certified 33 [39] && certified 34 [6, 34] && certified 35 [6, 35] && certified 36 [34] && certified 37 [35] && certified 38 [32] && certified 39 [6, 39] && certified 40 [46]) = true := by decide
theorem pathWide41 : (certified 41 [6, 41] && certified 42 [6, 42] && certified 43 [6, 43] && certified 44 [42] && certified 45 [43] && certified 46 [6, 46] && certified 47 [41] && certified 48 [6, 48]) = true := by decide
theorem pathWide49 : (certified 49 [6, 49] && certified 50 [6, 50] && certified 51 [53] && certified 52 [50] && certified 53 [6, 53] && certified 54 [48] && certified 55 [49] && certified 56 [62]) = true := by decide
theorem pathWide57 : (certified 57 [63] && certified 58 [6, 58] && certified 59 [61] && certified 60 [58] && certified 61 [6, 61] && certified 62 [6, 62] && certified 63 [6, 63] && certified 64 [6, 64]) = true := by decide
theorem pathWide65 : (certified 65 [71] && certified 66 [68] && certified 67 [69] && certified 68 [6, 68] && certified 69 [6, 69] && certified 70 [64] && certified 71 [6, 71] && certified 72 [78]) = true := by decide
theorem pathWide73 : (certified 73 [6, 73] && certified 74 [76] && certified 75 [77] && certified 76 [6, 76] && certified 77 [6, 77] && certified 78 [6, 78] && certified 79 [73] && certified 80 [6, 80]) = true := by decide
theorem pathWide81 : (certified 81 [6, 81] && certified 82 [84] && certified 83 [6, 83] && certified 84 [6, 84] && certified 85 [83] && certified 86 [80] && certified 87 [81] && certified 88 [94]) = true := by decide
theorem pathWide89 : (certified 89 [95] && certified 90 [92] && certified 91 [6, 91] && certified 92 [6, 92] && certified 93 [91] && certified 94 [6, 94] && certified 95 [6, 95] && certified 96 [34, 68]) = true := by decide
theorem pathWide97 : (certified 97 [181, 6, 212] && certified 98 [32, 68] && certified 99 [184, 221] && certified 100 [34, 64] && certified 101 [172, 207] && certified 102 [32, 64] && certified 103 [173, 6, 202] && certified 104 [203, 6, 163]) = true := by decide
theorem pathWide105 : (certified 105 [34, 77] && certified 106 [196, 168] && certified 107 [32, 77] && certified 108 [162, 200] && certified 109 [34, 73] && certified 110 [35, 6, 77] && certified 111 [32, 73] && certified 112 [32, 6, 80]) = true := by decide
theorem pathWide113 : (certified 113 [200, 6, 185] && certified 114 [34, 6, 80] && certified 115 [192, 181] && certified 116 [32, 6, 84] && certified 117 [188, 207] && certified 118 [34, 6, 84] && certified 119 [178, 6, 197] && certified 120 [64, 62]) = true := by decide
theorem pathWide121 : (certified 121 [32, 95] && certified 122 [58, 6, 64] && certified 123 [34, 95] && certified 124 [34, 6, 94] && certified 125 [32, 91] && certified 126 [160, 216] && certified 127 [34, 91] && certified 128 [163, 6, 35]) = true := by decide
theorem pathWide129 : (certified 129 [32, 167] && certified 130 [185, 61] && certified 131 [34, 167] && certified 132 [176, 50] && certified 133 [32, 163] && certified 134 [94, 6, 216] && certified 135 [34, 163] && certified 136 [32, 6, 168]) = true := by decide
theorem pathWide137 : (certified 137 [175, 32] && certified 138 [34, 6, 168] && certified 139 [78, 6, 197] && certified 140 [32, 6, 172] && certified 141 [73, 6, 196] && certified 142 [34, 6, 172] && certified 143 [80, 217] && certified 144 [49, 167]) = true := by decide
theorem pathWide145 : (certified 145 [34, 181] && certified 146 [43, 6, 185] && certified 147 [32, 181] && certified 148 [71, 6, 211] && certified 149 [34, 177] && certified 150 [95, 207] && certified 151 [32, 177] && certified 152 [34, 188]) = true := by decide
theorem pathWide153 : (certified 153 [84, 203] && certified 154 [32, 188] && certified 155 [92, 6, 199] && certified 156 [34, 184] && certified 157 [77, 6, 208] && certified 158 [32, 184] && certified 159 [62, 167] && certified 160 [6, 160]) = true := by decide
theorem pathWide161 : (certified 161 [167] && certified 162 [6, 162] && certified 163 [6, 163] && certified 164 [162] && certified 165 [163] && certified 166 [160] && certified 167 [6, 167] && certified 168 [6, 168]) = true := by decide
theorem pathWide169 : (certified 169 [175] && certified 170 [172] && certified 171 [173] && certified 172 [6, 172] && certified 173 [6, 173] && certified 174 [168] && certified 175 [6, 175] && certified 176 [6, 176]) = true := by decide
theorem pathWide177 : (certified 177 [6, 177] && certified 178 [6, 178] && certified 179 [181] && certified 180 [178] && certified 181 [6, 181] && certified 182 [176] && certified 183 [177] && certified 184 [6, 184]) = true := by decide
theorem pathWide185 : (certified 185 [6, 185] && certified 186 [188] && certified 187 [6, 187] && certified 188 [6, 188] && certified 189 [187] && certified 190 [184] && certified 191 [185] && certified 192 [6, 192]) = true := by decide
theorem pathWide193 : (certified 193 [199] && certified 194 [196] && certified 195 [197] && certified 196 [6, 196] && certified 197 [6, 197] && certified 198 [192] && certified 199 [6, 199] && certified 200 [6, 200]) = true := by decide
theorem pathWide201 : (certified 201 [207] && certified 202 [6, 202] && certified 203 [6, 203] && certified 204 [202] && certified 205 [203] && certified 206 [200] && certified 207 [6, 207] && certified 208 [6, 208]) = true := by decide
theorem pathWide209 : (certified 209 [6, 209] && certified 210 [212] && certified 211 [6, 211] && certified 212 [6, 212] && certified 213 [211] && certified 214 [208] && certified 215 [209] && certified 216 [6, 216]) = true := by decide
theorem pathWide217 : (certified 217 [6, 217] && certified 218 [6, 218] && certified 219 [221] && certified 220 [218] && certified 221 [6, 221] && certified 222 [216] && certified 223 [217] && certified 224 [32, 6, 192]) = true := by decide
theorem pathWide225 : (certified 225 [68, 163] && certified 226 [34, 6, 192] && certified 227 [50, 6, 209] && certified 228 [32, 6, 196] && certified 229 [53, 6, 208] && certified 230 [34, 6, 196] && certified 231 [42, 203] && certified 232 [83, 6, 187]) = true := by decide
theorem pathWide233 : (certified 233 [32, 207] && certified 234 [39, 203] && certified 235 [34, 207] && certified 236 [91, 177] && certified 237 [32, 203] && certified 238 [41, 6, 199] && certified 239 [34, 203] && certified 240 [34, 212]) = true := by decide
theorem pathWide241 : (certified 241 [46, 217] && certified 242 [32, 212] && certified 243 [168, 6, 91] && certified 244 [34, 208] && certified 245 [48, 6, 197] && certified 246 [32, 208] && certified 247 [32, 209] && certified 248 [76, 178]) = true := by decide
theorem pathWide249 : (certified 249 [34, 221] && certified 250 [63, 6, 197] && certified 251 [32, 221] && certified 252 [69, 6, 185] && certified 253 [34, 217] && certified 254 [61, 197] && certified 255 [32, 217]) = true := by decide
#print axioms pathWide249
end Paid
