import Init
set_option autoImplicit false
namespace Tap
def index (i j : Nat) : Nat := (if i = 0 then 0 else if i = 1 then 4 else if i = 2 then 7 else 9) + (j-i-1)
def bit (w i j : Nat) : Nat := (w >>> (index (min i j) (max i j))) &&& 1
def moved (w j a b : Nat) : Nat :=
  if a == j && b == j+1 then 1
  else if a == j then bit w a b ^^^ bit w (a+1) b
  else if b == j then bit w a b ^^^ bit w a (b+1)
  else if a == j+1 then bit w j b
  else if b == j+1 then bit w a j
  else bit w a b
def step (w j : Nat) : Nat :=
  if bit w j (j+1) == 0 then w else
  moved w j 0 1 + 2 * moved w j 0 2 + 4 * moved w j 0 3 + 8 * moved w j 0 4 +
  16 * moved w j 1 2 + 32 * moved w j 1 3 + 64 * moved w j 1 4 +
  128 * moved w j 2 3 + 256 * moved w j 2 4 + 512 * moved w j 3 4

-- Source 5d8f17bba9da225080683094fd9cdc2752afdbbfa7534f5a70707c43b3d2bacd
theorem s0 : bit 404 0 1 = 0 ∧ step 404 0 = 404 := by decide +kernel
theorem s1 : bit 404 1 2 = 1 ∧ step 404 1 = 116 := by decide +kernel
theorem s2 : bit 404 2 3 = 1 ∧ step 404 2 = 946 := by decide +kernel
theorem s3 : bit 404 3 4 = 0 ∧ step 404 3 = 404 := by decide +kernel
theorem s4 : bit 405 0 1 = 1 ∧ step 405 0 = 423 := by decide +kernel
theorem s5 : bit 412 0 1 = 0 ∧ step 412 0 = 412 := by decide +kernel
theorem s6 : bit 412 1 2 = 1 ∧ step 412 1 = 124 := by decide +kernel
theorem s7 : bit 412 2 3 = 1 ∧ step 412 2 = 954 := by decide +kernel
theorem s8 : bit 412 3 4 = 0 ∧ step 412 3 = 412 := by decide +kernel
theorem s9 : bit 472 2 3 = 1 ∧ step 472 2 = 1016 := by decide +kernel
theorem s10 : bit 476 2 3 = 1 ∧ step 476 2 = 1018 := by decide +kernel
theorem s11 : bit 488 0 1 = 0 ∧ step 488 0 = 488 := by decide +kernel
theorem s12 : bit 488 1 2 = 0 ∧ step 488 1 = 488 := by decide +kernel
theorem s13 : bit 488 2 3 = 1 ∧ step 488 2 = 984 := by decide +kernel
theorem s14 : bit 488 3 4 = 0 ∧ step 488 3 = 488 := by decide +kernel
theorem s15 : bit 500 1 2 = 1 ∧ step 500 1 = 404 := by decide +kernel
theorem s16 : bit 502 1 2 = 1 ∧ step 502 1 = 405 := by decide +kernel
theorem s17 : bit 508 1 2 = 1 ∧ step 508 1 = 412 := by decide +kernel
theorem s18 : bit 596 2 3 = 0 ∧ step 596 2 = 596 := by decide +kernel
theorem s19 : bit 632 3 4 = 1 ∧ step 632 3 = 596 := by decide +kernel
theorem s20 : bit 651 1 2 = 0 ∧ step 651 1 = 651 := by decide +kernel
theorem s21 : bit 651 3 4 = 1 ∧ step 651 3 = 903 := by decide +kernel
theorem s22 : bit 657 0 1 = 1 ∧ step 657 0 = 643 := by decide +kernel
theorem s23 : bit 657 1 2 = 1 ∧ step 657 1 = 563 := by decide +kernel
theorem s24 : bit 657 2 3 = 1 ∧ step 657 2 = 433 := by decide +kernel
theorem s25 : bit 657 3 4 = 1 ∧ step 657 3 = 913 := by decide +kernel
theorem s26 : bit 665 0 1 = 1 ∧ step 665 0 = 715 := by decide +kernel
theorem s27 : bit 665 1 2 = 1 ∧ step 665 1 = 571 := by decide +kernel
theorem s28 : bit 665 2 3 = 1 ∧ step 665 2 = 441 := by decide +kernel
theorem s29 : bit 665 3 4 = 1 ∧ step 665 3 = 917 := by decide +kernel
theorem s30 : bit 678 0 1 = 0 ∧ step 678 0 = 678 := by decide +kernel
theorem s31 : bit 678 1 2 = 0 ∧ step 678 1 = 678 := by decide +kernel
theorem s32 : bit 678 2 3 = 1 ∧ step 678 2 = 404 := by decide +kernel
theorem s33 : bit 678 3 4 = 1 ∧ step 678 3 = 1006 := by decide +kernel
theorem s34 : bit 689 3 4 = 1 ∧ step 689 3 = 1009 := by decide +kernel
theorem s35 : bit 690 1 2 = 1 ∧ step 690 1 = 657 := by decide +kernel
theorem s36 : bit 691 3 4 = 1 ∧ step 691 3 = 1011 := by decide +kernel
theorem s37 : bit 698 1 2 = 1 ∧ step 698 1 = 665 := by decide +kernel
theorem s38 : bit 721 0 1 = 1 ∧ step 721 0 = 651 := by decide +kernel
theorem s39 : bit 722 2 3 = 1 ∧ step 722 2 = 502 := by decide +kernel
theorem s40 : bit 726 2 3 = 1 ∧ step 726 2 = 500 := by decide +kernel
theorem s41 : bit 734 2 3 = 1 ∧ step 734 2 = 508 := by decide +kernel
theorem s42 : bit 744 0 1 = 0 ∧ step 744 0 = 744 := by decide +kernel
theorem s43 : bit 744 1 2 = 0 ∧ step 744 1 = 744 := by decide +kernel
theorem s44 : bit 744 2 3 = 1 ∧ step 744 2 = 472 := by decide +kernel
theorem s45 : bit 744 3 4 = 1 ∧ step 744 3 = 964 := by decide +kernel
theorem s46 : bit 750 0 1 = 0 ∧ step 750 0 = 750 := by decide +kernel
theorem s47 : bit 750 1 2 = 0 ∧ step 750 1 = 750 := by decide +kernel
theorem s48 : bit 750 2 3 = 1 ∧ step 750 2 = 476 := by decide +kernel
theorem s49 : bit 750 3 4 = 1 ∧ step 750 3 = 970 := by decide +kernel
theorem s50 : bit 756 2 3 = 1 ∧ step 756 2 = 482 := by decide +kernel
theorem s51 : bit 760 1 2 = 1 ∧ step 760 1 = 984 := by decide +kernel
theorem s52 : bit 760 2 3 = 1 ∧ step 760 2 = 488 := by decide +kernel
theorem s53 : bit 786 0 1 = 0 ∧ step 786 0 = 786 := by decide +kernel
theorem s54 : bit 787 0 1 = 1 ∧ step 787 0 = 785 := by decide +kernel
theorem s55 : bit 807 2 3 = 0 ∧ step 807 2 = 807 := by decide +kernel
theorem s56 : bit 824 3 4 = 1 ∧ step 824 3 = 756 := by decide +kernel
theorem s57 : bit 849 1 2 = 1 ∧ step 849 1 = 787 := by decide +kernel
theorem s58 : bit 849 2 3 = 0 ∧ step 849 2 = 849 := by decide +kernel
theorem s59 : bit 851 1 2 = 1 ∧ step 851 1 = 786 := by decide +kernel
theorem s60 : bit 851 2 3 = 0 ∧ step 851 2 = 851 := by decide +kernel
theorem s61 : bit 882 3 4 = 1 ∧ step 882 3 = 722 := by decide +kernel
theorem s62 : bit 886 3 4 = 1 ∧ step 886 3 = 734 := by decide +kernel
theorem s63 : bit 903 2 3 = 1 ∧ step 903 2 = 645 := by decide +kernel
theorem s64 : bit 913 2 3 = 1 ∧ step 913 2 = 689 := by decide +kernel
theorem s65 : bit 916 2 3 = 1 ∧ step 916 2 = 690 := by decide +kernel
theorem s66 : bit 917 2 3 = 1 ∧ step 917 2 = 691 := by decide +kernel
theorem s67 : bit 920 0 1 = 0 ∧ step 920 0 = 920 := by decide +kernel
theorem s68 : bit 920 1 2 = 1 ∧ step 920 1 = 632 := by decide +kernel
theorem s69 : bit 921 0 1 = 1 ∧ step 921 0 = 971 := by decide +kernel
theorem s70 : bit 924 2 3 = 1 ∧ step 924 2 = 698 := by decide +kernel
theorem s71 : bit 946 1 2 = 1 ∧ step 946 1 = 721 := by decide +kernel
theorem s72 : bit 946 2 3 = 1 ∧ step 946 2 = 678 := by decide +kernel
theorem s73 : bit 946 3 4 = 1 ∧ step 946 3 = 882 := by decide +kernel
theorem s74 : bit 954 3 4 = 1 ∧ step 954 3 = 886 := by decide +kernel
theorem s75 : bit 971 1 2 = 0 ∧ step 971 1 = 971 := by decide +kernel
theorem s76 : bit 971 3 4 = 1 ∧ step 971 3 = 807 := by decide +kernel
theorem s77 : bit 984 0 1 = 0 ∧ step 984 0 = 984 := by decide +kernel
theorem s78 : bit 984 1 2 = 1 ∧ step 984 1 = 824 := by decide +kernel
theorem s79 : bit 984 2 3 = 1 ∧ step 984 2 = 760 := by decide +kernel
theorem s80 : bit 1009 3 4 = 1 ∧ step 1009 3 = 849 := by decide +kernel
theorem s81 : bit 1011 3 4 = 1 ∧ step 1011 3 = 851 := by decide +kernel
theorem s82 : bit 1016 1 2 = 1 ∧ step 1016 1 = 920 := by decide +kernel
theorem s83 : bit 1016 2 3 = 1 ∧ step 1016 2 = 744 := by decide +kernel
theorem s84 : bit 1018 1 2 = 1 ∧ step 1018 1 = 921 := by decide +kernel
theorem s85 : bit 1018 2 3 = 1 ∧ step 1018 2 = 750 := by decide +kernel
theorem g0 : ((4278251535 : Nat) ^^^ 4294967295) = 16715760 := by decide +kernel
theorem g1 : ((4042264335 : Nat) ^^^ 4294967295) = 252702960 := by decide +kernel
theorem g2 : ((252645135 : Nat) ^^^ 4294967295) = 4042322160 := by decide +kernel
theorem g3 : ((2863311530 : Nat) ^^^ 4294967295) = 1431655765 := by decide +kernel
theorem g4 : ((3435973836 : Nat) ^^^ 4294967295) = 858993459 := by decide +kernel
theorem g5 : ((4278251535 : Nat) &&& 4042264335) = 4026531855 := by decide +kernel
theorem g6 : ((4026531855 : Nat) &&& 252645135) = 15 := by decide +kernel
theorem g7 : ((16715760 : Nat) &&& 252702960) = 983280 := by decide +kernel
theorem g8 : ((983280 : Nat) &&& 4042322160) = 240 := by decide +kernel
theorem g9 : ((16715760 : Nat) &&& 4042264335) = 15732480 := by decide +kernel
theorem g10 : ((15732480 : Nat) &&& 252645135) = 3840 := by decide +kernel
theorem g11 : ((4278251535 : Nat) &&& 252702960) = 251719680 := by decide +kernel
theorem g12 : ((251719680 : Nat) &&& 4042322160) = 61440 := by decide +kernel
theorem g13 : ((16715760 : Nat) &&& 252702960) = 983280 := by decide +kernel
theorem g14 : ((983280 : Nat) &&& 252645135) = 983040 := by decide +kernel
theorem g15 : ((16715760 : Nat) &&& 4042264335) = 15732480 := by decide +kernel
theorem g16 : ((15732480 : Nat) &&& 4042322160) = 15728640 := by decide +kernel
theorem g17 : ((4278251535 : Nat) &&& 252702960) = 251719680 := by decide +kernel
theorem g18 : ((251719680 : Nat) &&& 252645135) = 251658240 := by decide +kernel
theorem g19 : ((4278251535 : Nat) &&& 4042264335) = 4026531855 := by decide +kernel
theorem g20 : ((4026531855 : Nat) &&& 4042322160) = 4026531840 := by decide +kernel
theorem g21 : ((1431655765 : Nat) &&& 858993459) = 286331153 := by decide +kernel
theorem g22 : ((2863311530 : Nat) &&& 858993459) = 572662306 := by decide +kernel
theorem g23 : ((1431655765 : Nat) &&& 3435973836) = 1145324612 := by decide +kernel
theorem g24 : ((2863311530 : Nat) &&& 3435973836) = 2290649224 := by decide +kernel
theorem g25 : ((4294967295 : Nat) ^^^ 4294967295) = 0 := by decide +kernel
theorem g26 : ((61440 : Nat) ^^^ 251658240) = 251719680 := by decide +kernel
theorem g27 : ((240 : Nat) ^^^ 983040) = 983280 := by decide +kernel
theorem g28 : ((15 : Nat) ^^^ 240) = 255 := by decide +kernel
theorem g29 : ((255 : Nat) ^^^ 983040) = 983295 := by decide +kernel
theorem g30 : ((983295 : Nat) ^^^ 4026531840) = 4027515135 := by decide +kernel
theorem g31 : ((240 : Nat) ^^^ 3840) = 4080 := by decide +kernel
theorem g32 : ((4080 : Nat) ^^^ 61440) = 65520 := by decide +kernel
theorem g33 : ((65520 : Nat) ^^^ 15728640) = 15794160 := by decide +kernel
theorem g34 : ((15794160 : Nat) ^^^ 4026531840) = 4042326000 := by decide +kernel
theorem g35 : ((15 : Nat) ^^^ 61440) = 61455 := by decide +kernel
theorem g36 : ((61455 : Nat) ^^^ 251658240) = 251719695 := by decide +kernel
theorem g37 : ((251719695 : Nat) ^^^ 4026531840) = 4278251535 := by decide +kernel
theorem g38 : ((240 : Nat) ^^^ 3840) = 4080 := by decide +kernel
theorem g39 : ((4080 : Nat) ^^^ 983040) = 987120 := by decide +kernel
theorem g40 : ((987120 : Nat) ^^^ 15728640) = 16715760 := by decide +kernel
theorem g41 : ((240 : Nat) ^^^ 3840) = 4080 := by decide +kernel
theorem g42 : ((4080 : Nat) ^^^ 15728640) = 15732720 := by decide +kernel
theorem g43 : ((15 : Nat) ^^^ 240) = 255 := by decide +kernel
theorem g44 : ((255 : Nat) ^^^ 3840) = 4095 := by decide +kernel
theorem g45 : ((4095 : Nat) ^^^ 61440) = 65535 := by decide +kernel
theorem g46 : ((65535 : Nat) ^^^ 983040) = 1048575 := by decide +kernel
theorem g47 : ((1048575 : Nat) ^^^ 15728640) = 16777215 := by decide +kernel
theorem g48 : ((16777215 : Nat) ^^^ 251658240) = 268435455 := by decide +kernel
theorem g49 : ((268435455 : Nat) ^^^ 4026531840) = 4294967295 := by decide +kernel
theorem g50 : ((15 : Nat) ^^^ 3840) = 3855 := by decide +kernel
theorem g51 : ((3855 : Nat) ^^^ 4026531840) = 4026535695 := by decide +kernel
theorem g52 : ((240 : Nat) ^^^ 61440) = 61680 := by decide +kernel
theorem g53 : ((61680 : Nat) ^^^ 983040) = 1044720 := by decide +kernel
theorem g54 : ((1044720 : Nat) ^^^ 15728640) = 16773360 := by decide +kernel
theorem g55 : ((16773360 : Nat) ^^^ 251658240) = 268431600 := by decide +kernel
theorem g56 : ((286331153 : Nat) &&& 251719680) = 16781312 := by decide +kernel
theorem g57 : ((251719680 : Nat) &&& 4278251535) = 251719680 := by decide +kernel
theorem g58 : ((983280 : Nat) ^^^ 251719680) = 252702960 := by decide +kernel
theorem g59 : ((286331153 : Nat) &&& 252702960) = 16846864 := by decide +kernel
theorem g60 : ((251719680 : Nat) &&& 16715760) = 0 := by decide +kernel
theorem g61 : ((4027515135 : Nat) ^^^ 0) = 4027515135 := by decide +kernel
theorem g62 : ((286331153 : Nat) &&& 4027515135) = 268501009 := by decide +kernel
theorem g63 : ((251719680 : Nat) &&& 15732720) = 0 := by decide +kernel
theorem g64 : ((4042326000 : Nat) ^^^ 0) = 4042326000 := by decide +kernel
theorem g65 : ((286331153 : Nat) &&& 4042326000) = 269488400 := by decide +kernel
theorem g66 : ((983280 : Nat) ^^^ 4278251535) = 4279234815 := by decide +kernel
theorem g67 : ((251719680 : Nat) &&& 4279234815) = 251719680 := by decide +kernel
theorem g68 : ((4278251535 : Nat) ^^^ 251719680) = 4026531855 := by decide +kernel
theorem g69 : ((286331153 : Nat) &&& 4026531855) = 268435457 := by decide +kernel
theorem g70 : ((4027515135 : Nat) ^^^ 16715760) = 4042264335 := by decide +kernel
theorem g71 : ((251719680 : Nat) &&& 4042264335) = 0 := by decide +kernel
theorem g72 : ((16715760 : Nat) ^^^ 0) = 16715760 := by decide +kernel
theorem g73 : ((286331153 : Nat) &&& 16715760) = 1114384 := by decide +kernel
theorem g74 : ((4042326000 : Nat) ^^^ 15732720) = 4026593280 := by decide +kernel
theorem g75 : ((251719680 : Nat) &&& 4026593280) = 61440 := by decide +kernel
theorem g76 : ((15732720 : Nat) ^^^ 61440) = 15794160 := by decide +kernel
theorem g77 : ((286331153 : Nat) &&& 15794160) = 1052944 := by decide +kernel
theorem g78 : ((286331153 : Nat) &&& 4294967295) = 286331153 := by decide +kernel
theorem g79 : ((286331153 : Nat) &&& 4026535695) = 268435713 := by decide +kernel
theorem g80 : ((286331153 : Nat) &&& 268431600) = 17895440 := by decide +kernel
theorem g81 : ((286331153 : Nat) &&& 251719680) = 16781312 := by decide +kernel
theorem g82 : ((4278251535 : Nat) &&& 983280) = 0 := by decide +kernel
theorem g83 : ((251719680 : Nat) ^^^ 0) = 251719680 := by decide +kernel
theorem g84 : ((572662306 : Nat) &&& 251719680) = 33562624 := by decide +kernel
theorem g85 : ((251719680 : Nat) ^^^ 983280) = 252702960 := by decide +kernel
theorem g86 : ((4278251535 : Nat) &&& 252702960) = 251719680 := by decide +kernel
theorem g87 : ((983280 : Nat) ^^^ 251719680) = 252702960 := by decide +kernel
theorem g88 : ((572662306 : Nat) &&& 252702960) = 33693728 := by decide +kernel
theorem g89 : ((572662306 : Nat) &&& 4027515135) = 537002018 := by decide +kernel
theorem g90 : ((572662306 : Nat) &&& 4042326000) = 538976800 := by decide +kernel
theorem g91 : ((572662306 : Nat) &&& 4278251535) = 570433538 := by decide +kernel
theorem g92 : ((4278251535 : Nat) &&& 4294967295) = 4278251535 := by decide +kernel
theorem g93 : ((16715760 : Nat) ^^^ 4278251535) = 4294967295 := by decide +kernel
theorem g94 : ((572662306 : Nat) &&& 4294967295) = 572662306 := by decide +kernel
theorem g95 : ((4278251535 : Nat) &&& 4026535695) = 4026531855 := by decide +kernel
theorem g96 : ((15732720 : Nat) ^^^ 4026531855) = 4042264575 := by decide +kernel
theorem g97 : ((572662306 : Nat) &&& 4042264575) = 538968610 := by decide +kernel
theorem g98 : ((16715760 : Nat) ^^^ 4294967295) = 4278251535 := by decide +kernel
theorem g99 : ((4278251535 : Nat) &&& 4278251535) = 4278251535 := by decide +kernel
theorem g100 : ((4294967295 : Nat) ^^^ 4278251535) = 16715760 := by decide +kernel
theorem g101 : ((572662306 : Nat) &&& 16715760) = 2228768 := by decide +kernel
theorem g102 : ((15732720 : Nat) ^^^ 4026535695) = 4042260735 := by decide +kernel
theorem g103 : ((4278251535 : Nat) &&& 4042260735) = 4026531855 := by decide +kernel
theorem g104 : ((4026535695 : Nat) ^^^ 4026531855) = 3840 := by decide +kernel
theorem g105 : ((572662306 : Nat) &&& 3840) = 512 := by decide +kernel
theorem g106 : ((572662306 : Nat) &&& 268431600) = 35790880 := by decide +kernel
theorem g107 : ((572662306 : Nat) &&& 4278251535) = 570433538 := by decide +kernel
theorem g108 : ((1145324612 : Nat) &&& 251719680) = 67125248 := by decide +kernel
theorem g109 : ((4294967295 : Nat) &&& 4027515135) = 4027515135 := by decide +kernel
theorem g110 : ((983280 : Nat) ^^^ 4027515135) = 4026531855 := by decide +kernel
theorem g111 : ((1145324612 : Nat) &&& 4026531855) = 1073741828 := by decide +kernel
theorem g112 : ((983280 : Nat) ^^^ 4027515135) = 4026531855 := by decide +kernel
theorem g113 : ((4294967295 : Nat) &&& 4026531855) = 4026531855 := by decide +kernel
theorem g114 : ((4027515135 : Nat) ^^^ 4026531855) = 983280 := by decide +kernel
theorem g115 : ((1145324612 : Nat) &&& 983280) = 262208 := by decide +kernel
theorem g116 : ((1145324612 : Nat) &&& 4042326000) = 1077953600 := by decide +kernel
theorem g117 : ((4294967295 : Nat) &&& 16715760) = 16715760 := by decide +kernel
theorem g118 : ((4278251535 : Nat) ^^^ 16715760) = 4294967295 := by decide +kernel
theorem g119 : ((1145324612 : Nat) &&& 4294967295) = 1145324612 := by decide +kernel
theorem g120 : ((4278251535 : Nat) ^^^ 16715760) = 4294967295 := by decide +kernel
theorem g121 : ((4294967295 : Nat) &&& 4294967295) = 4294967295 := by decide +kernel
theorem g122 : ((16715760 : Nat) ^^^ 4294967295) = 4278251535 := by decide +kernel
theorem g123 : ((1145324612 : Nat) &&& 4278251535) = 1140867076 := by decide +kernel
theorem g124 : ((1145324612 : Nat) &&& 15732720) = 4195392 := by decide +kernel
theorem g125 : ((1145324612 : Nat) &&& 4294967295) = 1145324612 := by decide +kernel
theorem g126 : ((4294967295 : Nat) &&& 268431600) = 268431600 := by decide +kernel
theorem g127 : ((4026535695 : Nat) ^^^ 268431600) = 4294967295 := by decide +kernel
theorem g128 : ((1145324612 : Nat) &&& 4294967295) = 1145324612 := by decide +kernel
theorem g129 : ((4026535695 : Nat) ^^^ 268431600) = 4294967295 := by decide +kernel
theorem g130 : ((4294967295 : Nat) &&& 4294967295) = 4294967295 := by decide +kernel
theorem g131 : ((268431600 : Nat) ^^^ 4294967295) = 4026535695 := by decide +kernel
theorem g132 : ((1145324612 : Nat) &&& 4026535695) = 1073742852 := by decide +kernel
theorem g133 : ((1145324612 : Nat) &&& 4294967295) = 1145324612 := by decide +kernel
theorem g134 : ((2290649224 : Nat) &&& 251719680) = 134250496 := by decide +kernel
theorem g135 : ((2290649224 : Nat) &&& 983280) = 524416 := by decide +kernel
theorem g136 : ((268431600 : Nat) &&& 4042326000) = 15790320 := by decide +kernel
theorem g137 : ((4027515135 : Nat) ^^^ 15790320) = 4043304975 := by decide +kernel
theorem g138 : ((2290649224 : Nat) &&& 4043304975) = 2156429320 := by decide +kernel
theorem g139 : ((4027515135 : Nat) ^^^ 4042326000) = 16776975 := by decide +kernel
theorem g140 : ((268431600 : Nat) &&& 16776975) = 16773120 := by decide +kernel
theorem g141 : ((4042326000 : Nat) ^^^ 16773120) = 4027518960 := by decide +kernel
theorem g142 : ((2290649224 : Nat) &&& 4027518960) = 2148010112 := by decide +kernel
theorem g143 : ((2290649224 : Nat) &&& 4278251535) = 2281734152 := by decide +kernel
theorem g144 : ((268431600 : Nat) &&& 15732720) = 15728880 := by decide +kernel
theorem g145 : ((16715760 : Nat) ^^^ 15728880) = 986880 := by decide +kernel
theorem g146 : ((2290649224 : Nat) &&& 986880) = 526336 := by decide +kernel
theorem g147 : ((16715760 : Nat) ^^^ 15732720) = 983040 := by decide +kernel
theorem g148 : ((268431600 : Nat) &&& 983040) = 983040 := by decide +kernel
theorem g149 : ((15732720 : Nat) ^^^ 983040) = 16715760 := by decide +kernel
theorem g150 : ((2290649224 : Nat) &&& 16715760) = 8915072 := by decide +kernel
theorem g151 : ((268431600 : Nat) &&& 4026535695) = 0 := by decide +kernel
theorem g152 : ((4294967295 : Nat) ^^^ 0) = 4294967295 := by decide +kernel
theorem g153 : ((2290649224 : Nat) &&& 4294967295) = 2290649224 := by decide +kernel
theorem g154 : ((4294967295 : Nat) ^^^ 4026535695) = 268431600 := by decide +kernel
theorem g155 : ((268431600 : Nat) &&& 268431600) = 268431600 := by decide +kernel
theorem g156 : ((4026535695 : Nat) ^^^ 268431600) = 4294967295 := by decide +kernel
theorem g157 : ((2290649224 : Nat) &&& 4294967295) = 2290649224 := by decide +kernel
theorem g158 : ((2290649224 : Nat) &&& 268431600) = 143163520 := by decide +kernel
theorem g159 : ((2290649224 : Nat) &&& 268431600) = 143163520 := by decide +kernel
theorem g160 : ((16781312 : Nat) ^^^ 33562624) = 50343936 := by decide +kernel
theorem g161 : ((50343936 : Nat) ^^^ 67125248) = 117469184 := by decide +kernel
theorem g162 : ((117469184 : Nat) ^^^ 134250496) = 251719680 := by decide +kernel
theorem g163 : ((16846864 : Nat) ^^^ 33693728) = 50540592 := by decide +kernel
theorem g164 : ((50540592 : Nat) ^^^ 1073741828) = 1124282420 := by decide +kernel
theorem g165 : ((1124282420 : Nat) ^^^ 524416) = 1124806836 := by decide +kernel
theorem g166 : ((268501009 : Nat) ^^^ 537002018) = 805503027 := by decide +kernel
theorem g167 : ((805503027 : Nat) ^^^ 262208) = 805765235 := by decide +kernel
theorem g168 : ((805765235 : Nat) ^^^ 2156429320) = 2962194555 := by decide +kernel
theorem g169 : ((269488400 : Nat) ^^^ 538976800) = 808465200 := by decide +kernel
theorem g170 : ((808465200 : Nat) ^^^ 1077953600) = 1886418800 := by decide +kernel
theorem g171 : ((1886418800 : Nat) ^^^ 2148010112) = 4034428912 := by decide +kernel
theorem g172 : ((268435457 : Nat) ^^^ 570433538) = 838868995 := by decide +kernel
theorem g173 : ((838868995 : Nat) ^^^ 1145324612) = 1984193607 := by decide +kernel
theorem g174 : ((1984193607 : Nat) ^^^ 2281734152) = 4265927759 := by decide +kernel
theorem g175 : ((1114384 : Nat) ^^^ 572662306) = 573776690 := by decide +kernel
theorem g176 : ((573776690 : Nat) ^^^ 1140867076) = 1714643766 := by decide +kernel
theorem g177 : ((1714643766 : Nat) ^^^ 526336) = 1715170102 := by decide +kernel
theorem g178 : ((1052944 : Nat) ^^^ 538968610) = 540021554 := by decide +kernel
theorem g179 : ((540021554 : Nat) ^^^ 4195392) = 544216946 := by decide +kernel
theorem g180 : ((544216946 : Nat) ^^^ 8915072) = 553132018 := by decide +kernel
theorem g181 : ((286331153 : Nat) ^^^ 2228768) = 288559921 := by decide +kernel
theorem g182 : ((288559921 : Nat) ^^^ 1145324612) = 1433884533 := by decide +kernel
theorem g183 : ((1433884533 : Nat) ^^^ 2290649224) = 3724533757 := by decide +kernel
theorem g184 : ((268435713 : Nat) ^^^ 512) = 268436225 := by decide +kernel
theorem g185 : ((268436225 : Nat) ^^^ 1145324612) = 1413760837 := by decide +kernel
theorem g186 : ((1413760837 : Nat) ^^^ 2290649224) = 3704410061 := by decide +kernel
theorem g187 : ((17895440 : Nat) ^^^ 35790880) = 53686320 := by decide +kernel
theorem g188 : ((53686320 : Nat) ^^^ 1073742852) = 1127429172 := by decide +kernel
theorem g189 : ((1127429172 : Nat) ^^^ 143163520) = 1270592692 := by decide +kernel
theorem g190 : ((16781312 : Nat) ^^^ 570433538) = 587214850 := by decide +kernel
theorem g191 : ((587214850 : Nat) ^^^ 1145324612) = 1732539462 := by decide +kernel
theorem g192 : ((1732539462 : Nat) ^^^ 143163520) = 1875702982 := by decide +kernel
#print axioms s0
#print axioms g0
end Tap
