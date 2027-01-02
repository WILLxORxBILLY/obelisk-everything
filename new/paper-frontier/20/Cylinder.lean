import Std
namespace SignedCylinder
theorem sign (x y u v b c : Bool) :
  (true ^^ ((x && v) ^^ (y && u)) ^^ (b && ((x || y) ^^ (!(x ^^ y))))
    ^^ (c && ((u || v) ^^ (!(u ^^ v))))) =
  (true ^^ (((x ^^ y) && u) ^^ ((u ^^ v) && x))
    ^^ (b && (!( !(x ^^ y) && x))) ^^ (c && (!( !(u ^^ v) && u)))) := by
  cases x <;> cases y <;> cases u <;> cases v <;> cases b <;> cases c <;> decide
theorem stripe (x y side : Bool) (h : x ≠ y) :
  (x ^^ (if side then y else x)) = side := by
  revert h
  cases x <;> cases y <;> cases side <;> decide
theorem noOdd (n : Int) : 2*n ≠ 1 := by omega
#print axioms sign
#print axioms stripe
#print axioms noOdd
theorem edge0 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge0
theorem edge7 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge7
theorem edge18 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge18
theorem edge22 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge22
theorem edge26 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge26
theorem edge32 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge32
theorem edge223 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge223
theorem edge225 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge225
theorem edge228 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge228
theorem edge239 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge239
theorem edge240 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge240
theorem edge250 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge250
theorem edge251 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge251
theorem edge491 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge491
theorem edge492 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge492
theorem edge503 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge503
theorem edge504 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge504
theorem edge511 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge511
theorem edge514 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge514
theorem edge516 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge516
theorem edge557 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge557
theorem edge569 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge569
theorem edge572 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge572
theorem edge573 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge573
theorem edge578 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge578
theorem edge582 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge582
theorem edge584 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge584
theorem edge650 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge650
theorem edge651 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge651
theorem edge655 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge655
theorem edge656 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge656
theorem edge658 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge658
theorem edge660 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge660
theorem edge661 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge661
theorem edge666 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge666
theorem edge673 : ((-1) + (1) + (1) + (-1) : Int) = 0 := by decide
#print axioms edge673
theorem edge677 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge677
theorem edge679 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge679
theorem edge803 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge803
theorem edge810 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge810
theorem edge814 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge814
theorem edge815 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge815
theorem edge826 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge826
theorem edge828 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge828
theorem edge836 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge836
theorem edge1080 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1080
theorem edge1081 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1081
theorem edge1083 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1083
theorem edge1086 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1086
theorem edge1087 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1087
theorem edge1096 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1096
theorem edge1098 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1098
theorem edge1100 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1100
theorem edge1104 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1104
theorem edge1110 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1110
theorem edge1115 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1115
theorem edge1117 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1117
theorem edge1120 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1120
theorem edge1123 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1123
theorem edge1126 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1126
theorem edge1130 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1130
theorem edge1134 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1134
theorem edge1216 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1216
theorem edge1222 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1222
theorem edge1269 : ((1) + (-1) + (-1) + (1) : Int) = 0 := by decide
#print axioms edge1269
theorem edge1271 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1271
theorem edge1275 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1275
theorem edge1282 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1282
theorem edge1413 : ((1) + (-1) + (-1) + (1) : Int) = 0 := by decide
#print axioms edge1413
theorem edge1414 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1414
theorem edge1417 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1417
theorem edge1419 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1419
theorem edge1422 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1422
theorem edge1429 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1429
theorem edge1434 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1434
theorem edge1538 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1538
theorem edge1543 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1543
theorem edge1546 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1546
theorem edge1558 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1558
theorem edge1560 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1560
theorem edge1562 : ((-1) + (-1) + (1) + (1) : Int) = 0 := by decide
#print axioms edge1562
theorem edge1570 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1570
theorem edge1574 : ((-1) + (-1) + (1) + (1) : Int) = 0 := by decide
#print axioms edge1574
theorem edge1576 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1576
theorem edge1580 : ((1) + (1) + (-1) + (-1) : Int) = 0 := by decide
#print axioms edge1580
theorem edge1771 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1771
theorem edge1776 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1776
theorem edge1777 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1777
theorem edge1779 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1779
theorem edge1786 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1786
theorem edge1953 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1953
theorem edge1954 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1954
theorem edge1957 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1957
theorem edge1959 : ((1) + (-1) + (-1) + (1) : Int) = 0 := by decide
#print axioms edge1959
theorem edge1963 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1963
theorem edge1965 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1965
theorem edge1972 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge1972
theorem edge1991 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1991
theorem edge1994 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1994
theorem edge1996 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge1996
theorem edge2003 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2003
theorem edge2087 : ((-1) + (1) + (1) + (-1) : Int) = 0 := by decide
#print axioms edge2087
theorem edge2096 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2096
theorem edge2097 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2097
theorem edge2175 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2175
theorem edge2176 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2176
theorem edge2182 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2182
theorem edge2184 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2184
theorem edge2185 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2185
theorem edge2189 : ((-1) + (1) + (1) + (-1) : Int) = 0 := by decide
#print axioms edge2189
theorem edge2262 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2262
theorem edge2279 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2279
theorem edge2283 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2283
theorem edge2288 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2288
theorem edge2305 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2305
theorem edge2309 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2309
theorem edge2310 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2310
theorem edge2316 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2316
theorem edge2317 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2317
theorem edge2321 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2321
theorem edge2336 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2336
theorem edge2356 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2356
theorem edge2359 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2359
theorem edge2361 : ((-1) + (1) + (-1) + (1) : Int) = 0 := by decide
#print axioms edge2361
theorem edge2415 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2415
theorem edge2420 : ((-1) + (1) + (-1) + (1) : Int) = 0 := by decide
#print axioms edge2420
theorem edge2455 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2455
theorem edge2458 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2458
theorem edge2464 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2464
theorem edge2467 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2467
theorem edge2477 : ((1) + (-1) : Int) = 0 := by decide
#print axioms edge2477
theorem edge2479 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2479
theorem edge2504 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2504
theorem edge2505 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2505
theorem edge2508 : ((-1) + (1) : Int) = 0 := by decide
#print axioms edge2508
theorem odd : ((-1) + (0) + (0) + (0) + (0) + (1) + (0) + (0) + (-1) + (-1) + (0) + (0) + (-1) + (-1) + (0) + (0) + (0) + (0) + (0) + (0) + (0) + (0) + (0) + (0) + (1) + (0) + (-1) + (0) + (0) + (1) + (-1) + (-1) + (1) + (1) + (-1) + (-1) + (1) + (1) + (-1) + (0) + (0) + (1) + (-1) + (1) + (-1) + (0) + (0) + (0) + (1) + (-1) + (1) + (1) + (-1) + (1) + (0) + (0) + (1) + (1) + (-1) + (1) + (0) + (0) + (0) + (1) + (-1) + (1) + (1) + (0) + (1) + (1) + (-1) + (-1) + (-1) : Int) = 1 := by decide
#print axioms odd
theorem allLabels : (17 ^^^ 64 ^^^ 64 ^^^ 4098 ^^^ 16384 ^^^ 1048579 ^^^ 0 ^^^ 0 ^^^ 1 ^^^ 1 ^^^ 16384 ^^^ 1048576 ^^^ 1 ^^^ 1 ^^^ 4 ^^^ 0 ^^^ 4 ^^^ 0 ^^^ 8 ^^^ 8 ^^^ 8 ^^^ 8 ^^^ 0 ^^^ 16 ^^^ 1 ^^^ 0 ^^^ 1 ^^^ 0 ^^^ 0 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 65 ^^^ 65 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 0 ^^^ 0 ^^^ 1 ^^^ 513 ^^^ 513 ^^^ 1025 ^^^ 4096 ^^^ 8192 ^^^ 8192 ^^^ 32769 ^^^ 32769 ^^^ 1 ^^^ 1 ^^^ 4609 ^^^ 4609 ^^^ 0 ^^^ 1049600 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 1 ^^^ 12288 ^^^ 12288 ^^^ 0 ^^^ 524289 ^^^ 1 ^^^ 1 ^^^ 16385 ^^^ 540672 ^^^ 1 ^^^ 1048577 ^^^ 65537 ^^^ 65537 ^^^ 1 : Nat) = 1 := by decide
#print axioms allLabels
theorem code0 : 1 < 2 := by decide
#print axioms code0
theorem code1 : 2 < 3 := by decide
#print axioms code1
theorem code2 : 3 < 4 := by decide
#print axioms code2
theorem code3 : 4 < 5 := by decide
#print axioms code3
theorem code4 : 5 < 6 := by decide
#print axioms code4
theorem code5 : 6 < 7 := by decide
#print axioms code5
theorem code6 : 7 < 8 := by decide
#print axioms code6
theorem code7 : 8 < 9 := by decide
#print axioms code7
theorem code8 : 9 < 10 := by decide
#print axioms code8
theorem code9 : 10 < 11 := by decide
#print axioms code9
theorem code10 : 11 < 12 := by decide
#print axioms code10
theorem code11 : 12 < 13 := by decide
#print axioms code11
theorem code12 : 13 < 14 := by decide
#print axioms code12
theorem code13 : 14 < 15 := by decide
#print axioms code13
theorem code14 : 15 < 16 := by decide
#print axioms code14
theorem code15 : 16 < 17 := by decide
#print axioms code15
theorem code16 : 17 < 18 := by decide
#print axioms code16
theorem code17 : 18 < 19 := by decide
#print axioms code17
theorem code18 : 19 < 20 := by decide
#print axioms code18
theorem code19 : 20 < 21 := by decide
#print axioms code19
theorem code20 : 21 < 22 := by decide
#print axioms code20
theorem code21 : 22 < 23 := by decide
#print axioms code21
theorem code22 : 23 < 24 := by decide
#print axioms code22
theorem code23 : 24 < 25 := by decide
#print axioms code23
theorem code24 : 25 < 26 := by decide
#print axioms code24
theorem code25 : 26 < 27 := by decide
#print axioms code25
theorem code26 : 27 < 28 := by decide
#print axioms code26
theorem code27 : 28 < 29 := by decide
#print axioms code27
theorem code28 : 29 < 30 := by decide
#print axioms code28
theorem code29 : 30 < 31 := by decide
#print axioms code29
theorem code30 : 31 < 32 := by decide
#print axioms code30
theorem code31 : 32 < 33 := by decide
#print axioms code31
theorem code32 : 33 < 34 := by decide
#print axioms code32
theorem code33 : 34 < 35 := by decide
#print axioms code33
theorem code34 : 35 < 36 := by decide
#print axioms code34
theorem code35 : 36 < 37 := by decide
#print axioms code35
theorem code36 : 37 < 38 := by decide
#print axioms code36
theorem code37 : 38 < 39 := by decide
#print axioms code37
theorem code38 : 39 < 40 := by decide
#print axioms code38
theorem code39 : 40 < 41 := by decide
#print axioms code39
theorem code40 : 41 < 42 := by decide
#print axioms code40
theorem code41 : 42 < 43 := by decide
#print axioms code41
theorem code42 : 43 < 44 := by decide
#print axioms code42
theorem code43 : 44 < 45 := by decide
#print axioms code43
theorem code44 : 45 < 46 := by decide
#print axioms code44
theorem code45 : 46 < 47 := by decide
#print axioms code45
theorem code46 : 47 < 48 := by decide
#print axioms code46
theorem code47 : 48 < 49 := by decide
#print axioms code47
theorem code48 : 49 < 50 := by decide
#print axioms code48
theorem code49 : 50 < 51 := by decide
#print axioms code49
theorem code50 : 51 < 52 := by decide
#print axioms code50
theorem code51 : 52 < 53 := by decide
#print axioms code51
theorem code52 : 53 < 54 := by decide
#print axioms code52
theorem code53 : 54 < 55 := by decide
#print axioms code53
theorem code54 : 55 < 56 := by decide
#print axioms code54
theorem code55 : 56 < 57 := by decide
#print axioms code55
theorem code56 : 57 < 58 := by decide
#print axioms code56
theorem code57 : 58 < 59 := by decide
#print axioms code57
theorem code58 : 59 < 60 := by decide
#print axioms code58
theorem code59 : 60 < 61 := by decide
#print axioms code59
theorem code60 : 61 < 62 := by decide
#print axioms code60
theorem code61 : 62 < 63 := by decide
#print axioms code61
theorem code62 : 63 < 64 := by decide
#print axioms code62
theorem code63 : 64 < 65 := by decide
#print axioms code63
theorem code64 : 65 < 66 := by decide
#print axioms code64
theorem code65 : 66 < 67 := by decide
#print axioms code65
theorem code66 : 67 < 68 := by decide
#print axioms code66
theorem code67 : 68 < 69 := by decide
#print axioms code67
theorem code68 : 69 < 70 := by decide
#print axioms code68
theorem code69 : 70 < 71 := by decide
#print axioms code69
theorem code70 : 71 < 72 := by decide
#print axioms code70
theorem code71 : 72 < 73 := by decide
#print axioms code71
theorem code72 : 73 < 74 := by decide
#print axioms code72
theorem code73 : 74 < 75 := by decide
#print axioms code73
theorem code74 : 75 < 76 := by decide
#print axioms code74
theorem code75 : 76 < 77 := by decide
#print axioms code75
theorem code76 : 77 < 78 := by decide
#print axioms code76
theorem code77 : 78 < 79 := by decide
#print axioms code77
theorem code78 : 79 < 80 := by decide
#print axioms code78
theorem code79 : 80 < 81 := by decide
#print axioms code79
theorem code80 : 81 < 82 := by decide
#print axioms code80
theorem code81 : 82 < 83 := by decide
#print axioms code81
theorem code82 : 83 < 84 := by decide
#print axioms code82
theorem code83 : 84 < 85 := by decide
#print axioms code83
theorem code84 : 85 < 86 := by decide
#print axioms code84
theorem code85 : 86 < 87 := by decide
#print axioms code85
theorem code86 : 87 < 88 := by decide
#print axioms code86
theorem code87 : 88 < 89 := by decide
#print axioms code87
theorem code88 : 89 < 90 := by decide
#print axioms code88
theorem code89 : 90 < 91 := by decide
#print axioms code89
theorem code90 : 91 < 92 := by decide
#print axioms code90
theorem code91 : 92 < 93 := by decide
#print axioms code91
theorem code92 : 93 < 94 := by decide
#print axioms code92
theorem code93 : 94 < 95 := by decide
#print axioms code93
theorem code94 : 95 < 96 := by decide
#print axioms code94
theorem code95 : 96 < 97 := by decide
#print axioms code95
theorem code96 : 97 < 98 := by decide
#print axioms code96
theorem code97 : 98 < 99 := by decide
#print axioms code97
theorem code98 : 99 < 100 := by decide
#print axioms code98
theorem code99 : 100 < 101 := by decide
#print axioms code99
theorem code100 : 101 < 102 := by decide
#print axioms code100
theorem code101 : 102 < 103 := by decide
#print axioms code101
theorem code102 : 103 < 104 := by decide
#print axioms code102
theorem code103 : 104 < 105 := by decide
#print axioms code103
theorem code104 : 105 < 106 := by decide
#print axioms code104
theorem code105 : 106 < 107 := by decide
#print axioms code105
theorem code106 : 107 < 108 := by decide
#print axioms code106
theorem code107 : 108 < 109 := by decide
#print axioms code107
theorem code108 : 109 < 110 := by decide
#print axioms code108
theorem code109 : 110 < 111 := by decide
#print axioms code109
theorem code110 : 111 < 112 := by decide
#print axioms code110
theorem code111 : 112 < 113 := by decide
#print axioms code111
theorem code112 : 113 < 114 := by decide
#print axioms code112
theorem code113 : 114 < 115 := by decide
#print axioms code113
theorem code114 : 115 < 116 := by decide
#print axioms code114
theorem code115 : 116 < 117 := by decide
#print axioms code115
theorem code116 : 117 < 118 := by decide
#print axioms code116
theorem code117 : 118 < 119 := by decide
#print axioms code117
theorem code118 : 119 < 120 := by decide
#print axioms code118
theorem code119 : 120 < 121 := by decide
#print axioms code119
theorem code120 : 121 < 122 := by decide
#print axioms code120
theorem code121 : 122 < 123 := by decide
#print axioms code121
theorem code122 : 123 < 124 := by decide
#print axioms code122
theorem code123 : 124 < 125 := by decide
#print axioms code123
theorem code124 : 125 < 126 := by decide
#print axioms code124
theorem code125 : 126 < 127 := by decide
#print axioms code125
theorem code126 : 127 < 128 := by decide
#print axioms code126
theorem code127 : 128 < 129 := by decide
#print axioms code127
theorem code128 : 129 < 130 := by decide
#print axioms code128
theorem code129 : 130 < 131 := by decide
#print axioms code129
theorem code130 : 131 < 132 := by decide
#print axioms code130
theorem code131 : 132 < 133 := by decide
#print axioms code131
theorem code132 : 133 < 134 := by decide
#print axioms code132
theorem code133 : 134 < 135 := by decide
#print axioms code133
theorem code134 : 135 < 136 := by decide
#print axioms code134
theorem code135 : 136 < 137 := by decide
#print axioms code135
theorem code136 : 137 < 138 := by decide
#print axioms code136
theorem code137 : 138 < 139 := by decide
#print axioms code137
theorem code138 : 139 < 140 := by decide
#print axioms code138
theorem code139 : 140 < 141 := by decide
#print axioms code139
theorem code140 : 141 < 142 := by decide
#print axioms code140
theorem code141 : 142 < 143 := by decide
#print axioms code141
theorem code142 : 143 < 144 := by decide
#print axioms code142
theorem code143 : 144 < 145 := by decide
#print axioms code143
theorem code144 : 145 < 146 := by decide
#print axioms code144
theorem code145 : 146 < 147 := by decide
#print axioms code145
theorem code146 : 147 < 148 := by decide
#print axioms code146
theorem code147 : 148 < 149 := by decide
#print axioms code147
theorem code148 : 149 < 150 := by decide
#print axioms code148
theorem code149 : 150 < 151 := by decide
#print axioms code149
theorem code150 : 151 < 152 := by decide
#print axioms code150
theorem code151 : 152 < 153 := by decide
#print axioms code151
theorem code152 : 153 < 154 := by decide
#print axioms code152
theorem code153 : 154 < 155 := by decide
#print axioms code153
theorem code154 : 155 < 156 := by decide
#print axioms code154
theorem code155 : 156 < 157 := by decide
#print axioms code155
theorem code156 : 157 < 158 := by decide
#print axioms code156
theorem code157 : 158 < 159 := by decide
#print axioms code157
theorem code158 : 159 < 160 := by decide
#print axioms code158
theorem code159 : 160 < 161 := by decide
#print axioms code159
theorem code160 : 161 < 162 := by decide
#print axioms code160
theorem code161 : 162 < 163 := by decide
#print axioms code161
theorem code162 : 163 < 164 := by decide
#print axioms code162
theorem code163 : 164 < 165 := by decide
#print axioms code163
theorem code164 : 165 < 166 := by decide
#print axioms code164
theorem code165 : 166 < 167 := by decide
#print axioms code165
theorem code166 : 167 < 168 := by decide
#print axioms code166
theorem code167 : 168 < 169 := by decide
#print axioms code167
theorem code168 : 169 < 170 := by decide
#print axioms code168
theorem code169 : 170 < 171 := by decide
#print axioms code169
theorem code170 : 171 < 172 := by decide
#print axioms code170
theorem code171 : 172 < 173 := by decide
#print axioms code171
theorem code172 : 173 < 174 := by decide
#print axioms code172
theorem code173 : 174 < 175 := by decide
#print axioms code173
theorem code174 : 175 < 176 := by decide
#print axioms code174
theorem code175 : 176 < 177 := by decide
#print axioms code175
theorem code176 : 177 < 178 := by decide
#print axioms code176
theorem code177 : 178 < 179 := by decide
#print axioms code177
theorem code178 : 179 < 180 := by decide
#print axioms code178
theorem code179 : 180 < 181 := by decide
#print axioms code179
theorem code180 : 181 < 182 := by decide
#print axioms code180
theorem code181 : 182 < 183 := by decide
#print axioms code181
theorem code182 : 183 < 184 := by decide
#print axioms code182
theorem code183 : 184 < 185 := by decide
#print axioms code183
theorem code184 : 185 < 186 := by decide
#print axioms code184
theorem code185 : 186 < 187 := by decide
#print axioms code185
theorem code186 : 187 < 188 := by decide
#print axioms code186
theorem code187 : 188 < 189 := by decide
#print axioms code187
theorem code188 : 189 < 190 := by decide
#print axioms code188
theorem code189 : 190 < 191 := by decide
#print axioms code189
theorem code190 : 191 < 192 := by decide
#print axioms code190
theorem code191 : 192 < 193 := by decide
#print axioms code191
theorem code192 : 193 < 194 := by decide
#print axioms code192
theorem code193 : 194 < 195 := by decide
#print axioms code193
theorem code194 : 195 < 196 := by decide
#print axioms code194
theorem code195 : 196 < 197 := by decide
#print axioms code195
theorem code196 : 197 < 198 := by decide
#print axioms code196
theorem code197 : 198 < 199 := by decide
#print axioms code197
theorem code198 : 199 < 200 := by decide
#print axioms code198
theorem code199 : 200 < 201 := by decide
#print axioms code199
theorem code200 : 201 < 202 := by decide
#print axioms code200
theorem code201 : 202 < 203 := by decide
#print axioms code201
theorem code202 : 203 < 204 := by decide
#print axioms code202
theorem code203 : 204 < 205 := by decide
#print axioms code203
theorem code204 : 205 < 206 := by decide
#print axioms code204
theorem code205 : 206 < 207 := by decide
#print axioms code205
theorem code206 : 207 < 208 := by decide
#print axioms code206
theorem code207 : 208 < 209 := by decide
#print axioms code207
theorem code208 : 209 < 210 := by decide
#print axioms code208
theorem code209 : 210 < 211 := by decide
#print axioms code209
theorem code210 : 211 < 212 := by decide
#print axioms code210
theorem code211 : 212 < 213 := by decide
#print axioms code211
theorem code212 : 213 < 214 := by decide
#print axioms code212
theorem code213 : 214 < 215 := by decide
#print axioms code213
theorem code214 : 215 < 216 := by decide
#print axioms code214
theorem code215 : 216 < 217 := by decide
#print axioms code215
theorem code216 : 217 < 218 := by decide
#print axioms code216
theorem code217 : 218 < 219 := by decide
#print axioms code217
theorem code218 : 219 < 220 := by decide
#print axioms code218
theorem code219 : 220 < 221 := by decide
#print axioms code219
theorem code220 : 221 < 222 := by decide
#print axioms code220
theorem code221 : 222 < 223 := by decide
#print axioms code221
theorem code222 : 223 < 224 := by decide
#print axioms code222
theorem code223 : 224 < 225 := by decide
#print axioms code223
theorem code224 : 225 < 226 := by decide
#print axioms code224
theorem code225 : 226 < 227 := by decide
#print axioms code225
theorem code226 : 227 < 228 := by decide
#print axioms code226
theorem code227 : 228 < 229 := by decide
#print axioms code227
theorem code228 : 229 < 230 := by decide
#print axioms code228
theorem code229 : 230 < 231 := by decide
#print axioms code229
theorem code230 : 231 < 232 := by decide
#print axioms code230
theorem code231 : 232 < 233 := by decide
#print axioms code231
theorem code232 : 233 < 234 := by decide
#print axioms code232
theorem code233 : 234 < 235 := by decide
#print axioms code233
theorem code234 : 235 < 236 := by decide
#print axioms code234
theorem code235 : 236 < 237 := by decide
#print axioms code235
theorem code236 : 237 < 238 := by decide
#print axioms code236
theorem code237 : 238 < 239 := by decide
#print axioms code237
theorem code238 : 239 < 240 := by decide
#print axioms code238
theorem code239 : 240 < 241 := by decide
#print axioms code239
theorem code240 : 241 < 242 := by decide
#print axioms code240
theorem code241 : 242 < 243 := by decide
#print axioms code241
theorem code242 : 243 < 244 := by decide
#print axioms code242
theorem code243 : 244 < 245 := by decide
#print axioms code243
theorem code244 : 245 < 246 := by decide
#print axioms code244
theorem code245 : 246 < 247 := by decide
#print axioms code245
theorem code246 : 247 < 248 := by decide
#print axioms code246
theorem code247 : 248 < 249 := by decide
#print axioms code247
theorem code248 : 249 < 250 := by decide
#print axioms code248
theorem code249 : 250 < 251 := by decide
#print axioms code249
theorem code250 : 251 < 252 := by decide
#print axioms code250
theorem code251 : 252 < 253 := by decide
#print axioms code251
theorem code252 : 253 < 254 := by decide
#print axioms code252
end SignedCylinder
