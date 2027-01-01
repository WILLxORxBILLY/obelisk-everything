import Std
namespace Local
set_option maxRecDepth 50000
set_option maxHeartbeats 16000000
abbrev Term := Nat × Int
def ins (x : Term) : List Term → List Term
  | [] => [x]
  | h::t => if h.1 = x.1 then
              if h.2+x.2 = 0 then t else (h.1,h.2+x.2)::t
            else h :: ins x t
def parity6 (u : Nat) := ((u%2 + u/2%2 + u/4%2 + u/8%2 + u/16%2 + u/32%2)%2 == 1)
def step (g : List Nat) (u : List Term) (j : Nat) : List Term :=
  u.foldl (fun acc x => [2*j,2*j+1].foldl (fun out i =>
    let neg := parity6 ((x.1 &&& (g.getD i 0)) >>> (i+1))
    ins (x.1 ^^^ (1 <<< i),if neg then -x.2 else x.2) out) acc) []
def expand (g w : List Nat) := w.foldl (step g) [(0,1)]

def verifies (g w : List Nat) (k : Nat) : Bool :=
  w.all (fun i => 2*i+1 < g.length) && (w.length ≤ k) && w.length%2 == 0 &&
  w.foldl (fun p i => p ^^^ (1 <<< i)) 0 == (0 : Nat) &&
  expand g w == [(0,-((2:Int)^(w.length/2)))]
theorem certificate_2_1 : verifies [6, 1, 9, 4] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_2_1
theorem certificate_2_3 : verifies [14, 1, 9, 5] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_2_3
theorem certificate_2_15 : verifies [14, 13, 11, 7] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_2_15
theorem certificate_3_1 : verifies [6, 1, 9, 4, 32, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_1
theorem certificate_3_3 : verifies [14, 1, 9, 5, 32, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_3
theorem certificate_3_15 : verifies [14, 13, 11, 7, 32, 16] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_15
theorem certificate_3_17 : verifies [22, 1, 9, 4, 33, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_17
theorem certificate_3_19 : verifies [30, 1, 9, 5, 33, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_19
theorem certificate_3_20 : verifies [18, 5, 10, 4, 33, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_20
theorem certificate_3_21 : verifies [22, 5, 11, 4, 33, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_21
theorem certificate_3_22 : verifies [26, 5, 10, 5, 33, 16] [0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_22
theorem certificate_3_23 : verifies [30, 5, 11, 5, 33, 16] [0, 1, 0, 2, 0, 2, 0, 1, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_23
theorem certificate_3_28 : verifies [18, 13, 10, 6, 33, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_28
theorem certificate_3_29 : verifies [22, 13, 11, 6, 33, 16] [0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_29
theorem certificate_3_31 : verifies [30, 13, 11, 7, 33, 16] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_31
theorem certificate_3_51 : verifies [62, 1, 9, 5, 33, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_51
theorem certificate_3_53 : verifies [54, 5, 11, 4, 33, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_53
theorem certificate_3_54 : verifies [58, 5, 10, 5, 33, 17] [0, 1, 0, 2, 0, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_54
theorem certificate_3_55 : verifies [62, 5, 11, 5, 33, 17] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_55
theorem certificate_3_60 : verifies [50, 13, 10, 6, 33, 17] [0, 1, 2, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_60
theorem certificate_3_61 : verifies [54, 13, 11, 6, 33, 17] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_61
theorem certificate_3_63 : verifies [62, 13, 11, 7, 33, 17] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_63
theorem certificate_3_85 : verifies [22, 21, 11, 4, 35, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_85
theorem certificate_3_86 : verifies [26, 21, 10, 5, 35, 16] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_86
theorem certificate_3_87 : verifies [30, 21, 11, 5, 35, 16] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_87
theorem certificate_3_95 : verifies [30, 29, 11, 7, 35, 16] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_95
theorem certificate_3_102 : verifies [42, 21, 10, 5, 34, 17] [0, 1, 0, 2, 0, 1, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_102
theorem certificate_3_103 : verifies [46, 21, 11, 5, 34, 17] [0, 1, 0, 1, 2, 0, 1, 2, 0, 1, 0, 1, 2, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_103
theorem certificate_3_111 : verifies [46, 29, 11, 7, 34, 17] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_111
theorem certificate_3_119 : verifies [62, 21, 11, 5, 35, 17] [0, 1, 0, 1, 2, 0, 1, 0, 1, 2, 0, 1, 0, 1, 2, 0, 1, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_119
theorem certificate_3_125 : verifies [54, 29, 11, 6, 35, 17] [0, 1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_125
theorem certificate_3_127 : verifies [62, 29, 11, 7, 35, 17] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_127
theorem certificate_3_255 : verifies [62, 61, 11, 7, 35, 19] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_255
theorem certificate_3_273 : verifies [22, 1, 25, 4, 37, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_273
theorem certificate_3_274 : verifies [26, 1, 24, 5, 37, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_274
theorem certificate_3_275 : verifies [30, 1, 25, 5, 37, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_275
theorem certificate_3_278 : verifies [26, 5, 26, 5, 37, 16] [0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_278
theorem certificate_3_279 : verifies [30, 5, 27, 5, 37, 16] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_279
theorem certificate_3_280 : verifies [18, 9, 24, 6, 37, 16] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_280
theorem certificate_3_281 : verifies [22, 9, 25, 6, 37, 16] [0, 1, 2, 0, 1, 2, 0, 1, 2, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_281
theorem certificate_3_282 : verifies [26, 9, 24, 7, 37, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_282
theorem certificate_3_283 : verifies [30, 9, 25, 7, 37, 16] [0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_283
theorem certificate_3_286 : verifies [26, 13, 26, 7, 37, 16] [0, 2, 1, 2, 0, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_286
theorem certificate_3_287 : verifies [30, 13, 27, 7, 37, 16] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_287
theorem certificate_3_291 : verifies [46, 1, 25, 5, 36, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_291
theorem certificate_3_294 : verifies [42, 5, 26, 5, 36, 17] [0, 1, 0, 1, 2, 0, 1, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_294
theorem certificate_3_295 : verifies [46, 5, 27, 5, 36, 17] [0, 1, 0, 1, 2, 0, 2, 1, 2, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_295
theorem certificate_3_296 : verifies [34, 9, 24, 6, 36, 17] [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_296
theorem certificate_3_297 : verifies [38, 9, 25, 6, 36, 17] [0, 1, 0, 1, 2, 0, 1, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_297
theorem certificate_3_298 : verifies [42, 9, 24, 7, 36, 17] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_298
theorem certificate_3_299 : verifies [46, 9, 25, 7, 36, 17] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_299
theorem certificate_3_302 : verifies [42, 13, 26, 7, 36, 17] [0, 2, 1, 2, 0, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_302
theorem certificate_3_303 : verifies [46, 13, 27, 7, 36, 17] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_303
theorem certificate_3_307 : verifies [62, 1, 25, 5, 37, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_307
theorem certificate_3_309 : verifies [54, 5, 27, 4, 37, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_309
theorem certificate_3_310 : verifies [58, 5, 26, 5, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_310
theorem certificate_3_311 : verifies [62, 5, 27, 5, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_311
theorem certificate_3_313 : verifies [54, 9, 25, 6, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_313
theorem certificate_3_314 : verifies [58, 9, 24, 7, 37, 17] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_314
theorem certificate_3_315 : verifies [62, 9, 25, 7, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_315
theorem certificate_3_316 : verifies [50, 13, 26, 6, 37, 17] [0, 1, 2, 0, 2, 1] 12 = true := by decide +kernel
#print axioms certificate_3_316
theorem certificate_3_317 : verifies [54, 13, 27, 6, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_317
theorem certificate_3_318 : verifies [58, 13, 26, 7, 37, 17] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_318
theorem certificate_3_319 : verifies [62, 13, 27, 7, 37, 17] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_319
theorem certificate_3_341 : verifies [22, 21, 27, 4, 39, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_341
theorem certificate_3_342 : verifies [26, 21, 26, 5, 39, 16] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_342
theorem certificate_3_343 : verifies [30, 21, 27, 5, 39, 16] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_343
theorem certificate_3_346 : verifies [26, 25, 24, 7, 39, 16] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_346
theorem certificate_3_347 : verifies [30, 25, 25, 7, 39, 16] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_347
theorem certificate_3_351 : verifies [30, 29, 27, 7, 39, 16] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_351
theorem certificate_3_358 : verifies [42, 21, 26, 5, 38, 17] [0, 1, 0, 1, 2, 1, 0, 2, 0, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_358
theorem certificate_3_359 : verifies [46, 21, 27, 5, 38, 17] [0, 1, 0, 2, 0, 2, 1, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_359
theorem certificate_3_361 : verifies [38, 25, 25, 6, 38, 17] [0, 1, 2, 0, 2, 1, 0, 1, 2, 0, 2, 1] 12 = true := by decide +kernel
#print axioms certificate_3_361
theorem certificate_3_362 : verifies [42, 25, 24, 7, 38, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_362
theorem certificate_3_363 : verifies [46, 25, 25, 7, 38, 17] [0, 1, 0, 2, 1, 0, 2, 1, 0, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_363
theorem certificate_3_365 : verifies [38, 29, 27, 6, 38, 17] [0, 1, 0, 2, 0, 2, 1, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_365
theorem certificate_3_366 : verifies [42, 29, 26, 7, 38, 17] [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_366
theorem certificate_3_367 : verifies [46, 29, 27, 7, 38, 17] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_367
theorem certificate_3_375 : verifies [62, 21, 27, 5, 39, 17] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_375
theorem certificate_3_378 : verifies [58, 25, 24, 7, 39, 17] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_378
theorem certificate_3_379 : verifies [62, 25, 25, 7, 39, 17] [0, 2, 1, 2, 0, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_379
theorem certificate_3_381 : verifies [54, 29, 27, 6, 39, 17] [0, 1, 0, 1, 2, 0, 2, 1, 2, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_381
theorem certificate_3_382 : verifies [58, 29, 26, 7, 39, 17] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_382
theorem certificate_3_383 : verifies [62, 29, 27, 7, 39, 17] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_383
theorem certificate_3_426 : verifies [42, 41, 24, 7, 36, 19] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_426
theorem certificate_3_427 : verifies [46, 41, 25, 7, 36, 19] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_427
theorem certificate_3_431 : verifies [46, 45, 27, 7, 36, 19] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_431
theorem certificate_3_443 : verifies [62, 41, 25, 7, 37, 19] [0, 1, 2, 1, 0, 1, 2, 1] 20 = true := by decide +kernel
#print axioms certificate_3_443
theorem certificate_3_446 : verifies [58, 45, 26, 7, 37, 19] [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_446
theorem certificate_3_447 : verifies [62, 45, 27, 7, 37, 19] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_447
theorem certificate_3_511 : verifies [62, 61, 27, 7, 39, 19] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_511
theorem certificate_3_819 : verifies [62, 1, 57, 5, 37, 21] [0, 1, 0, 1, 0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_819
theorem certificate_3_822 : verifies [58, 5, 58, 5, 37, 21] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_822
theorem certificate_3_823 : verifies [62, 5, 59, 5, 37, 21] [0, 1, 0, 2, 0, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_823
theorem certificate_3_825 : verifies [54, 9, 57, 6, 37, 21] [0, 1, 2, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_825
theorem certificate_3_826 : verifies [58, 9, 56, 7, 37, 21] [0, 1, 0, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_826
theorem certificate_3_827 : verifies [62, 9, 57, 7, 37, 21] [0, 1, 2, 1, 0, 1, 2, 1] 12 = true := by decide +kernel
#print axioms certificate_3_827
theorem certificate_3_830 : verifies [58, 13, 58, 7, 37, 21] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_830
theorem certificate_3_831 : verifies [62, 13, 59, 7, 37, 21] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_831
theorem certificate_3_851 : verifies [30, 17, 57, 5, 39, 20] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_851
theorem certificate_3_854 : verifies [26, 21, 58, 5, 39, 20] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_854
theorem certificate_3_855 : verifies [30, 21, 59, 5, 39, 20] [0, 2, 0, 2, 0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_855
theorem certificate_3_859 : verifies [30, 25, 57, 7, 39, 20] [0, 2, 0, 2, 0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_859
theorem certificate_3_863 : verifies [30, 29, 59, 7, 39, 20] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_863
theorem certificate_3_869 : verifies [38, 21, 59, 4, 38, 21] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_869
theorem certificate_3_870 : verifies [42, 21, 58, 5, 38, 21] [1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_870
theorem certificate_3_871 : verifies [46, 21, 59, 5, 38, 21] [0, 1, 0, 2, 0, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_871
theorem certificate_3_874 : verifies [42, 25, 56, 7, 38, 21] [0, 1, 0, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_874
theorem certificate_3_875 : verifies [46, 25, 57, 7, 38, 21] [1, 2, 1, 2, 1, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_875
theorem certificate_3_879 : verifies [46, 29, 59, 7, 38, 21] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_879
theorem certificate_3_885 : verifies [54, 21, 59, 4, 39, 21] [0, 1, 0, 1, 0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_885
theorem certificate_3_886 : verifies [58, 21, 58, 5, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_886
theorem certificate_3_887 : verifies [62, 21, 59, 5, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_887
theorem certificate_3_889 : verifies [54, 25, 57, 6, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_889
theorem certificate_3_890 : verifies [58, 25, 56, 7, 39, 21] [0, 1, 0, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_890
theorem certificate_3_891 : verifies [62, 25, 57, 7, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_891
theorem certificate_3_893 : verifies [54, 29, 59, 6, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_893
theorem certificate_3_894 : verifies [58, 29, 58, 7, 39, 21] [1, 2, 1, 2, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_894
theorem certificate_3_895 : verifies [62, 29, 59, 7, 39, 21] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_895
theorem certificate_3_1013 : verifies [54, 53, 59, 4, 39, 23] [0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_1013
theorem certificate_3_1014 : verifies [58, 53, 58, 5, 39, 23] [0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1014
theorem certificate_3_1015 : verifies [62, 53, 59, 5, 39, 23] [0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1015
theorem certificate_3_1018 : verifies [58, 57, 56, 7, 39, 23] [0, 2, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_1018
theorem certificate_3_1019 : verifies [62, 57, 57, 7, 39, 23] [0, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1019
theorem certificate_3_1023 : verifies [62, 61, 59, 7, 39, 23] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_1023
theorem certificate_3_1639 : verifies [46, 21, 43, 21, 42, 21] [0, 1, 0, 1, 2, 1, 2, 0, 1, 2, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1639
theorem certificate_3_1641 : verifies [38, 25, 41, 22, 42, 21] [0, 1, 2, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1641
theorem certificate_3_1643 : verifies [46, 25, 41, 23, 42, 21] [0, 1, 2, 1, 0, 2, 0, 1, 2, 1, 0, 2] 20 = true := by decide +kernel
#print axioms certificate_3_1643
theorem certificate_3_1647 : verifies [46, 29, 43, 23, 42, 21] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_1647
theorem certificate_3_1659 : verifies [62, 25, 41, 23, 43, 21] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 2, 1] 12 = true := by decide +kernel
#print axioms certificate_3_1659
theorem certificate_3_1661 : verifies [54, 29, 43, 22, 43, 21] [0, 1, 2, 1, 2, 0, 1, 2, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1661
theorem certificate_3_1662 : verifies [58, 29, 42, 23, 43, 21] [0, 1, 2, 1, 2, 0, 1, 2, 1, 2] 20 = true := by decide +kernel
#print axioms certificate_3_1662
theorem certificate_3_1663 : verifies [62, 29, 43, 23, 43, 21] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_1663
theorem certificate_3_1791 : verifies [62, 61, 43, 23, 43, 23] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_1791
theorem certificate_3_1911 : verifies [62, 21, 59, 21, 47, 21] [0, 1, 0, 2, 0, 1, 0, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1911
theorem certificate_3_1915 : verifies [62, 25, 57, 23, 47, 21] [0, 1, 2, 1, 0, 1, 2, 1] 20 = true := by decide +kernel
#print axioms certificate_3_1915
theorem certificate_3_1918 : verifies [58, 29, 58, 23, 47, 21] [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1, 2] 12 = true := by decide +kernel
#print axioms certificate_3_1918
theorem certificate_3_1919 : verifies [62, 29, 59, 23, 47, 21] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_1919
theorem certificate_3_1983 : verifies [62, 45, 59, 23, 45, 23] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_1983
theorem certificate_3_2047 : verifies [62, 61, 59, 23, 47, 23] [0, 1, 0, 1] 12 = true := by decide +kernel
#print axioms certificate_3_2047
theorem certificate_3_4095 : verifies [62, 61, 59, 55, 47, 31] [0, 1, 0, 1] 20 = true := by decide +kernel
#print axioms certificate_3_4095
end Local
