import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace U100S29c49829a9d482115f5f15304edcaf6b4746e7c16318019206b1aa044aeb04bc
def v4_0 : Nat := 7
def v5_0 : Nat := 5
def v6_0 : Nat := 1
def v7_0 : Nat := 1
theorem j0 : covers 7 [v4_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 7 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end U100S29c49829a9d482115f5f15304edcaf6b4746e7c16318019206b1aa044aeb04bc
namespace U101S84e450fb84dd4f694d891fe260b5ef480fb9b8407cf3640f466d82225803f622
def v6_0 : Nat := 0
def v7_0 : Nat := 2
theorem j0 : covers 3 [v6_0] [v7_0] = false := by decide +kernel
end U101S84e450fb84dd4f694d891fe260b5ef480fb9b8407cf3640f466d82225803f622
namespace U102S69c9883da2f11976ccbd6501b23391f6e0c74f07abce7999070ead5b2d7572c7
def v7_0 : Nat := 3
def v8_0 : Nat := 2
def v9_0 : Nat := 1
def v9_1 : Nat := 0
def v9_2 : Nat := 2
def v9_3 : Nat := 1
def v9_4 : Nat := 1
def v9_5 : Nat := 3
def v9_6 : Nat := 1
def v9_7 : Nat := 3
def v9_8 : Nat := 0
def v9_9 : Nat := 0
def v9_10 : Nat := 0
def v9_11 : Nat := 1
def v9_12 : Nat := 0
def v9_13 : Nat := 0
def v9_14 : Nat := 3
def v9_15 : Nat := 3
def v9_16 : Nat := 3
def v9_17 : Nat := 1
def v9_18 : Nat := 1
def v9_19 : Nat := 3
def v9_20 : Nat := 2
def v9_21 : Nat := 3
def v9_22 : Nat := 1
def v9_23 : Nat := 2
def v9_24 : Nat := 0
def v9_25 : Nat := 3
def v9_26 : Nat := 3
def v9_27 : Nat := 3
def v11_0 : Nat := 2
theorem j0 : covers 3 [v7_0] [v11_0] = false := by decide +kernel
theorem j1 : covers 3 [v7_0,v8_0] [v11_0] = true := by decide +kernel
theorem j2 : covers 3 [v9_0,v9_1,v9_2,v9_3,v9_4,v9_5,v9_6,v9_7,v9_8,v9_9,v9_10,v9_11,v9_12,v9_13,v9_14,v9_15,v9_16,v9_17,v9_18,v9_19,v9_20,v9_21,v9_22,v9_23,v9_24,v9_25,v9_26,v9_27] [v11_0] = true := by decide +kernel
end U102S69c9883da2f11976ccbd6501b23391f6e0c74f07abce7999070ead5b2d7572c7
namespace U103Sbabce5b7a7cfb2fa16213c3ca94e934bb3302206dba5700dacb8e9d5ef72fb9e
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 5
theorem j0 : covers 7 [v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 7 [v6_0] [v7_0] = true := by decide +kernel
end U103Sbabce5b7a7cfb2fa16213c3ca94e934bb3302206dba5700dacb8e9d5ef72fb9e
namespace U104Seb3a29da09be29c9decf8fe7f321d054706ebecbcfa30d9de7b504779f4c1a5b
def v4_0 : Nat := 3
def v5_0 : Nat := 1
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
end U104Seb3a29da09be29c9decf8fe7f321d054706ebecbcfa30d9de7b504779f4c1a5b
namespace U105S90362b7e28e3d6e79af6776e9f8361cc195091d8d9e47f810cff8291f5a9c597
def v4_0 : Nat := 0
def v5_0 : Nat := 10
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v7_1 : Nat := 12
theorem j0 : covers 15 [v4_0] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0,v6_0] [v7_0,v7_1] = true := by decide +kernel
end U105S90362b7e28e3d6e79af6776e9f8361cc195091d8d9e47f810cff8291f5a9c597
namespace U106S294351c7dbe99455db8af0115d6044092d38197f18d53df345c5a33923ba01f8
def v5_0 : Nat := 0
def v6_0 : Nat := 2
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
end U106S294351c7dbe99455db8af0115d6044092d38197f18d53df345c5a33923ba01f8
namespace U107Se053efb95d705930ef7b7389f8ae26c4b7f62d78cef9bb0c7b8a90da4b8af195
def v4_0 : Nat := 4
def v5_0 : Nat := 2
def v6_0 : Nat := 6
theorem j0 : covers 7 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0] [v6_0] = true := by decide +kernel
end U107Se053efb95d705930ef7b7389f8ae26c4b7f62d78cef9bb0c7b8a90da4b8af195
namespace U108S8e19a998bb582840b6698279bd34292ad83271a36c8d5476dcdd2fd2240b1d4d
def v4_0 : Nat := 9
def v4_1 : Nat := 9
def v4_2 : Nat := 18
def v4_3 : Nat := 27
def v4_4 : Nat := 27
def v4_5 : Nat := 27
def v4_6 : Nat := 27
def v4_7 : Nat := 36
def v5_0 : Nat := 56
def v6_0 : Nat := 36
def v6_1 : Nat := 9
def v7_0 : Nat := 28
def v7_1 : Nat := 17
def v7_2 : Nat := 40
theorem j0 : covers 63 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7] [v6_0,v6_1] = true := by decide +kernel
theorem j1 : covers 63 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7] [v7_0,v7_1,v7_2] = false := by decide +kernel
theorem j2 : covers 63 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v5_0] [v7_0,v7_1,v7_2] = true := by decide +kernel
end U108S8e19a998bb582840b6698279bd34292ad83271a36c8d5476dcdd2fd2240b1d4d
namespace U109Sdf092f0455861b54e4c3e119d4b8e7235e7f3add2defa8ef31029a01f53a5e77
def v6_0 : Nat := 3
def v7_0 : Nat := 1
theorem j0 : covers 3 [v6_0] [v7_0] = false := by decide +kernel
end U109Sdf092f0455861b54e4c3e119d4b8e7235e7f3add2defa8ef31029a01f53a5e77
namespace U110S64e51e33cd3bd48ebb4ec0a450bf6a2995112604de2f442d83d823ee58517db3
def v6_0 : Nat := 0
def v6_1 : Nat := 0
def v6_2 : Nat := 0
def v6_3 : Nat := 0
def v6_4 : Nat := 0
def v6_5 : Nat := 3
def v7_0 : Nat := 0
def v7_1 : Nat := 0
def v7_2 : Nat := 0
def v7_3 : Nat := 3
def v8_0 : Nat := 0
def v8_1 : Nat := 0
def v8_2 : Nat := 0
def v8_3 : Nat := 0
def v8_4 : Nat := 0
def v8_5 : Nat := 2
theorem j0 : covers 3 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v7_0,v7_1,v7_2,v7_3] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5] = false := by decide +kernel
end U110S64e51e33cd3bd48ebb4ec0a450bf6a2995112604de2f442d83d823ee58517db3
namespace U111S08b97f8229ba51304d06fec97c15bd0d47f275f7913ee014304520b4fd576dff
def v3_0 : Nat := 2
def v3_1 : Nat := 3
def v3_2 : Nat := 4
def v4_0 : Nat := 1
def v4_1 : Nat := 6
def v5_0 : Nat := 3
def v5_1 : Nat := 4
def v6_0 : Nat := 3
def v6_1 : Nat := 5
def v6_2 : Nat := 6
theorem j0 : covers 7 [v3_0,v3_1,v3_2,v4_0,v4_1] [v5_0,v5_1] = true := by decide +kernel
theorem j1 : covers 7 [v5_0,v5_1] [v6_0,v6_1,v6_2] = false := by decide +kernel
end U111S08b97f8229ba51304d06fec97c15bd0d47f275f7913ee014304520b4fd576dff
namespace U112S6fa82eee03341a101ef10fa283e719d4513808cfa65cc2f088ad55fc832ebbac
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0] [v7_0] = true := by decide +kernel
end U112S6fa82eee03341a101ef10fa283e719d4513808cfa65cc2f088ad55fc832ebbac
namespace U113Sfb349d2f83bc66c54dce6c06a55c5743295272df84572047d6e7100a27041375
def v4_0 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 1
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v6_0] [v5_0] = true := by decide +kernel
end U113Sfb349d2f83bc66c54dce6c06a55c5743295272df84572047d6e7100a27041375
namespace U114Sec88810c744653ae3b0fa56712a34d7d880707acef4e46e49b76690d891799c7
def v7_0 : Nat := 0
def v8_0 : Nat := 3
def v9_0 : Nat := 1
def v10_0 : Nat := 5
def v10_1 : Nat := 2
theorem j0 : covers 7 [v7_0] [v10_0,v10_1] = false := by decide +kernel
theorem j1 : covers 7 [v7_0,v8_0] [v10_0,v10_1] = false := by decide +kernel
theorem j2 : covers 7 [v7_0,v8_0,v9_0] [v10_0,v10_1] = true := by decide +kernel
end U114Sec88810c744653ae3b0fa56712a34d7d880707acef4e46e49b76690d891799c7
namespace U115Sb6321ec2ceaab05022e4e04da8c29b3a6822814787e82527c92b3a125540cad6
def v4_0 : Nat := 0
def v5_0 : Nat := 3
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end U115Sb6321ec2ceaab05022e4e04da8c29b3a6822814787e82527c92b3a125540cad6
namespace U116S7d3da20d171b22e8961ea31240c58af2e971142fa36849928d55b88b1cfef1ad
def v5_0 : Nat := 240
def v6_0 : Nat := 204
def v7_0 : Nat := 170
def v8_0 : Nat := 150
theorem j0 : covers 255 [v5_0,v6_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 255 [v5_0,v7_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 255 [v6_0,v7_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 255 [v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end U116S7d3da20d171b22e8961ea31240c58af2e971142fa36849928d55b88b1cfef1ad
namespace U117Sc73f1ad040118c9f95ef5b09f9ce23e63e18e7df51406ec91a4f7b5f9e74fab8
def v3_0 : Nat := 240
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 150
theorem j0 : covers 255 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 255 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 255 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end U117Sc73f1ad040118c9f95ef5b09f9ce23e63e18e7df51406ec91a4f7b5f9e74fab8
namespace U118S27d6fea1081467f1fe74fe54df42b7c9a98f49ec3ec6a4ae01d905dca0acc3b4
def v3_0 : Nat := 0
def v4_0 : Nat := 6
def v5_0 : Nat := 4
def v6_0 : Nat := 5
theorem j0 : covers 7 [v3_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 7 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 7 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end U118S27d6fea1081467f1fe74fe54df42b7c9a98f49ec3ec6a4ae01d905dca0acc3b4
namespace U119S26af85ddd84f4a43f0040a168b7d40d26a294f0d9ae68d5aff0ad10ef799ba94
def v5_0 : Nat := 3
def v6_0 : Nat := 2
def v7_0 : Nat := 2
def v7_1 : Nat := 4
theorem j0 : covers 7 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 7 [v5_0,v6_0] [v7_0,v7_1] = true := by decide +kernel
end U119S26af85ddd84f4a43f0040a168b7d40d26a294f0d9ae68d5aff0ad10ef799ba94
namespace U120S7cb7a0404b9465a7c601296dbaa08713266e2a507e29b1b600a90f87671646b5
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 6
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
end U120S7cb7a0404b9465a7c601296dbaa08713266e2a507e29b1b600a90f87671646b5
namespace U121Sa464e9cc50b49c0028e6054b534ccb2d05e2e10faeb35bb85c32530598dc2795
def v4_0 : Nat := 0
def v4_1 : Nat := 3
def v5_0 : Nat := 0
def v5_1 : Nat := 0
def v5_2 : Nat := 2
def v5_3 : Nat := 1
def v6_0 : Nat := 1
theorem j0 : covers 3 [v4_0,v4_1] [v5_0,v5_1,v5_2,v5_3] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v4_1,v6_0] [v5_0,v5_1,v5_2,v5_3] = true := by decide +kernel
end U121Sa464e9cc50b49c0028e6054b534ccb2d05e2e10faeb35bb85c32530598dc2795
namespace U122Sc4a83e3a92c34b38dd26a6002a383c80272132a8be78ea2b6c25964380e01b69
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 1
def v5_1 : Nat := 3
def v5_2 : Nat := 7
def v5_3 : Nat := 14
def v5_4 : Nat := 0
def v5_5 : Nat := 10
def v5_6 : Nat := 3
def v5_7 : Nat := 8
def v5_8 : Nat := 10
def v5_9 : Nat := 2
def v5_10 : Nat := 13
def v5_11 : Nat := 14
def v5_12 : Nat := 12
def v5_13 : Nat := 1
def v5_14 : Nat := 13
def v5_15 : Nat := 2
def v5_16 : Nat := 15
theorem j0 : covers 15 [v3_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7,v5_8,v5_9,v5_10,v5_11,v5_12,v5_13,v5_14,v5_15,v5_16] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7,v5_8,v5_9,v5_10,v5_11,v5_12,v5_13,v5_14,v5_15,v5_16] = false := by decide +kernel
theorem j2 : covers 15 [v3_0,v4_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7,v5_8,v5_9,v5_10,v5_11,v5_12,v5_13,v5_14,v5_15,v5_16] = true := by decide +kernel
end U122Sc4a83e3a92c34b38dd26a6002a383c80272132a8be78ea2b6c25964380e01b69
namespace U123Sd0de67dc62e39a0fcaf0ff5d19497ca67536deea58180ba83db5b085e6c0de97
def v5_0 : Nat := 3
def v5_1 : Nat := 0
def v5_2 : Nat := 3
def v5_3 : Nat := 3
def v5_4 : Nat := 0
def v5_5 : Nat := 3
def v6_0 : Nat := 3
def v6_1 : Nat := 0
def v6_2 : Nat := 3
def v6_3 : Nat := 3
def v6_4 : Nat := 0
def v6_5 : Nat := 3
def v7_0 : Nat := 0
def v7_1 : Nat := 0
def v7_2 : Nat := 0
def v7_3 : Nat := 2
def v7_4 : Nat := 0
def v7_5 : Nat := 2
def v8_0 : Nat := 2
theorem j0 : covers 3 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] [v8_0] = false := by decide +kernel
theorem j1 : covers 3 [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5] [v8_0] = true := by decide +kernel
end U123Sd0de67dc62e39a0fcaf0ff5d19497ca67536deea58180ba83db5b085e6c0de97
namespace U124S0023457545a885218425ae689b5c0a8376756e9d873c7aabd5b4175327ba7533
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v6_0] [v5_0] = true := by decide +kernel
end U124S0023457545a885218425ae689b5c0a8376756e9d873c7aabd5b4175327ba7533
namespace U125S95854df7475cd5a03ef8e076f4b0e2600528a846fc71599576237568410d9ba1
def v5_0 : Nat := 10
def v6_0 : Nat := 12
def v7_0 : Nat := 10
theorem j0 : covers 15 [v5_0] [v7_0] = true := by decide +kernel
theorem j1 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 15 [v6_0,v5_0] [v7_0] = true := by decide +kernel
end U125S95854df7475cd5a03ef8e076f4b0e2600528a846fc71599576237568410d9ba1
namespace U126S7fe388a52b27dddddc34a98b6d3162d2387d034dc4f967e6e4881bc0d4e5b2f6
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end U126S7fe388a52b27dddddc34a98b6d3162d2387d034dc4f967e6e4881bc0d4e5b2f6
namespace U127Sfde6c9abc98c17745c6fd31237edc1502664fea747cbfbddca845b42f851f47e
def v3_0 : Nat := 4
def v4_0 : Nat := 7
def v5_0 : Nat := 2
def v6_0 : Nat := 6
theorem j0 : covers 7 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 7 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end U127Sfde6c9abc98c17745c6fd31237edc1502664fea747cbfbddca845b42f851f47e
namespace U128S70770518175df96eab71ed3b3985823f29d4c635b0edd5443099336c627120ce
def v4_0 : Nat := 12
def v4_1 : Nat := 48
def v5_0 : Nat := 60
def v6_0 : Nat := 1
def v6_1 : Nat := 50
def v7_0 : Nat := 51
def v8_0 : Nat := 62
def v9_0 : Nat := 2
def v10_0 : Nat := 0
theorem j0 : covers 63 [v4_0,v4_1] [v5_0] = true := by decide +kernel
theorem j1 : covers 63 [v4_0,v4_1] [v7_0] = true := by decide +kernel
theorem j2 : covers 63 [v4_0,v4_1] [v6_0,v6_1] = false := by decide +kernel
theorem j3 : covers 63 [v4_0,v4_1] [v8_0] = false := by decide +kernel
theorem j4 : covers 63 [v4_0,v4_1,v9_0] [v6_0,v6_1] = true := by decide +kernel
theorem j5 : covers 63 [v4_0,v4_1,v9_0] [v10_0] = true := by decide +kernel
theorem j6 : covers 63 [v4_0,v4_1,v9_0] [v8_0] = true := by decide +kernel
end U128S70770518175df96eab71ed3b3985823f29d4c635b0edd5443099336c627120ce
namespace U129Sdf95f36b0c68b3768c11fc42428af7ff9714ccec55dadf88dc923055a43bb785
def v5_0 : Nat := 240
def v6_0 : Nat := 204
def v7_0 : Nat := 170
def v8_0 : Nat := 150
theorem j0 : covers 255 [v5_0,v6_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 255 [v5_0,v7_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 255 [v6_0,v7_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 255 [v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end U129Sdf95f36b0c68b3768c11fc42428af7ff9714ccec55dadf88dc923055a43bb785
namespace U130S799f88beed369baff55da731a009939514aa1a222402363016297b0f154a4664
def v4_0 : Nat := 4
def v5_0 : Nat := 2
def v6_0 : Nat := 2
def v6_1 : Nat := 4
theorem j0 : covers 7 [v4_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
end U130S799f88beed369baff55da731a009939514aa1a222402363016297b0f154a4664
namespace U131Scb5b1e73174a402be91c7e7f8ee2070723d95952f7de8c661bc6b46556dab615
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 9
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
end U131Scb5b1e73174a402be91c7e7f8ee2070723d95952f7de8c661bc6b46556dab615
namespace U132S186ecca6554935308768d0f8e77f6aa6ac5d04026840201171a16678aa50aaf2
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 10
def v6_1 : Nat := 12
theorem j0 : covers 15 [v4_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v5_0] [v5_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v6_0,v6_1] = false := by decide +kernel
theorem j3 : covers 15 [v5_0] [v6_0,v6_1] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
end U132S186ecca6554935308768d0f8e77f6aa6ac5d04026840201171a16678aa50aaf2
namespace U134S68f78bb6f2744f5d73549c685e8176c59ed00f2ff608a3229cba9dd5fd13f161
def v4_0 : Nat := 7
def v5_0 : Nat := 7
def v6_0 : Nat := 2
def v6_1 : Nat := 4
def v7_0 : Nat := 1
def v7_1 : Nat := 2
theorem j0 : covers 7 [v4_0,v5_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0,v7_0,v7_1] [v6_0,v6_1] = true := by decide +kernel
end U134S68f78bb6f2744f5d73549c685e8176c59ed00f2ff608a3229cba9dd5fd13f161
namespace U135Sf8d20dd2811bc087defe1fedfbba58fbac97a9945f763bde4ba246076f8aa917
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := 0
def v9_0 : Nat := 0
def v10_0 : Nat := 2
def v11_0 : Nat := 0
def v11_1 : Nat := 2
theorem j0 : covers 3 [v6_0,v7_0,v8_0,v9_0] [v11_0,v11_1] = false := by decide +kernel
theorem j1 : covers 3 [v10_0] [v11_0,v11_1] = true := by decide +kernel
end U135Sf8d20dd2811bc087defe1fedfbba58fbac97a9945f763bde4ba246076f8aa917
namespace U137Sc981d62d6a51fdde48890bd9c809acedf33a122a24ea05e789dfe5893519bf3e
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 10
def v6_1 : Nat := 12
theorem j0 : covers 15 [v4_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
end U137Sc981d62d6a51fdde48890bd9c809acedf33a122a24ea05e789dfe5893519bf3e
namespace U138Seb87398f3a97443d858d445dbad90c8ecc284ad1830359556e4edb51d912f435
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 3
def v7_1 : Nat := 1
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v7_0,v7_1] [v6_0] = true := by decide +kernel
end U138Seb87398f3a97443d858d445dbad90c8ecc284ad1830359556e4edb51d912f435
namespace U139S24d2295057dd63c35908591cff82a71d40988ff29bb90f4c86f77f0c9f8c8148
def v4_0 : Nat := 0xff0
def v5_0 : Nat := 0x6666
def v6_0 : Nat := 0xf000
def v7_0 : Nat := 0x8888
def v8_0 : Nat := 0x6996
theorem j0 : covers 0xffff [v4_0,v5_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v6_0,v7_0] [v8_0] = false := by decide +kernel
end U139S24d2295057dd63c35908591cff82a71d40988ff29bb90f4c86f77f0c9f8c8148
namespace U140S1b5252f84748b4a4a3a21a24381ac9cae01fd7c5370cc645745467cfc969151f
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 6
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
end U140S1b5252f84748b4a4a3a21a24381ac9cae01fd7c5370cc645745467cfc969151f
namespace U141S9f0e31bfb20eb09c9988dbc151e2017506bbeee6a7e145e151b62bff3c556929
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 6
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
end U141S9f0e31bfb20eb09c9988dbc151e2017506bbeee6a7e145e151b62bff3c556929
namespace U142Saa351e33e01ca6cf0792365ce15162b47cb69c4ea8c7051fe6face5a5b66baae
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v3_0,v4_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v3_0,v4_0,v5_0] [v7_0] = true := by decide +kernel
end U142Saa351e33e01ca6cf0792365ce15162b47cb69c4ea8c7051fe6face5a5b66baae
namespace U143S693fdb792e5681f81a7f7c486d82d4a93ece4c92526cff8c646fb4c64aaddbc9
def v4_0 : Nat := 7
def v4_1 : Nat := 8
def v5_0 : Nat := 12
def v5_1 : Nat := 7
def v6_0 : Nat := 2
def v6_1 : Nat := 13
def v6_2 : Nat := 2
def v7_0 : Nat := 10
def v7_1 : Nat := 12
theorem j0 : covers 15 [v4_0,v4_1,v5_0,v5_1] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v4_1,v5_0,v5_1,v6_0,v6_1,v6_2] [v7_0,v7_1] = true := by decide +kernel
end U143S693fdb792e5681f81a7f7c486d82d4a93ece4c92526cff8c646fb4c64aaddbc9
namespace U144Sa00280210d93b13dcf433cc5d0d24c4424e94879f9d57a7c367ab63c2ccc5ed2
def v6_0 : Nat := 0
def v7_0 : Nat := 2
def v8_0 : Nat := 2
theorem j0 : covers 3 [v6_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 3 [v6_0,v7_0] [v8_0] = true := by decide +kernel
end U144Sa00280210d93b13dcf433cc5d0d24c4424e94879f9d57a7c367ab63c2ccc5ed2
namespace U145S5061f3be17b3b276d4d866bc34d5d4bb8db4f81c7e2a4e263947342ea29bbf08
def v5_0 : Nat := 0
def v6_0 : Nat := 6
def v7_0 : Nat := 4
def v8_0 : Nat := 2
theorem j0 : covers 7 [v5_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 7 [v6_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 7 [v6_0,v7_0] [v8_0] = true := by decide +kernel
end U145S5061f3be17b3b276d4d866bc34d5d4bb8db4f81c7e2a4e263947342ea29bbf08
namespace U146S86d750dd97f9fabf16734d313e7a0cb642c7e165a022c1df1e670268fa36e017
def v6_0 : Nat := 240
def v7_0 : Nat := 204
def v8_0 : Nat := 170
def v9_0 : Nat := 172
theorem j0 : covers 255 [v6_0,v7_0] [v9_0] = false := by decide +kernel
theorem j1 : covers 255 [v6_0,v8_0] [v9_0] = false := by decide +kernel
theorem j2 : covers 255 [v7_0,v8_0] [v9_0] = false := by decide +kernel
theorem j3 : covers 255 [v6_0,v7_0,v8_0] [v9_0] = true := by decide +kernel
end U146S86d750dd97f9fabf16734d313e7a0cb642c7e165a022c1df1e670268fa36e017
namespace U147S3a54358f67ba94fab80f89ac3b63d696281edade48d937d6285938f0fd47e3a0
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := 12
def v8_0 : Nat := 10
def v8_1 : Nat := 12
theorem j0 : covers 15 [v5_0] [v7_0] = true := by decide +kernel
theorem j1 : covers 15 [v5_0] [v8_0,v8_1] = false := by decide +kernel
theorem j2 : covers 15 [v5_0,v6_0] [v8_0,v8_1] = true := by decide +kernel
end U147S3a54358f67ba94fab80f89ac3b63d696281edade48d937d6285938f0fd47e3a0
namespace U148S7fa88a431f33ec951bb5db47ce9f39bbd6d7c2388681da0161644f9fb88ced25
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v5_1 : Nat := 12
def v6_0 : Nat := 10
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v5_1] [v6_0] = true := by decide +kernel
end U148S7fa88a431f33ec951bb5db47ce9f39bbd6d7c2388681da0161644f9fb88ced25
namespace U149Sc38ca69b0e74a2e56c7ffe665b864d58c6788cece5e59a15808329b79b915768
def v4_0 : Nat := 3
def v5_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
end U149Sc38ca69b0e74a2e56c7ffe665b864d58c6788cece5e59a15808329b79b915768
namespace U150S724d09d82889fc5af1d61096254a18ba4e1d71e58b8ee831f6e3f9ae442e720d
def v4_0 : Nat := 0
def v4_1 : Nat := 0
def v4_2 : Nat := 3
def v4_3 : Nat := 12
def v4_4 : Nat := 0
def v4_5 : Nat := 3
def v4_6 : Nat := 15
def v4_7 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 0
def v6_1 : Nat := 5
def v6_2 : Nat := 2
def v6_3 : Nat := 13
def v6_4 : Nat := 2
def v6_5 : Nat := 8
theorem j0 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v5_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = true := by decide +kernel
end U150S724d09d82889fc5af1d61096254a18ba4e1d71e58b8ee831f6e3f9ae442e720d
namespace U62S63bd3f3ec3cd9788c6883c7b95dbec9f09455c036f72898c13205ce3a389691f
def v4_0 : Nat := 240
def v5_0 : Nat := 204
def v6_0 : Nat := 150
def v7_0 : Nat := 170
theorem j0 : covers 255 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end U62S63bd3f3ec3cd9788c6883c7b95dbec9f09455c036f72898c13205ce3a389691f
namespace U63Sa0a9c944909730398e2a8c370dc4e7a15b8f6d3ef0d6d849c9fcf0619e3b9fa6
def v5_0 : Nat := 0
def v5_1 : Nat := 0
def v5_2 : Nat := 0
def v5_3 : Nat := 3
def v6_0 : Nat := 1
def v7_0 : Nat := 2
theorem j0 : covers 3 [v5_0,v5_1,v5_2,v5_3] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v5_1,v5_2,v5_3,v6_0] [v7_0] = true := by decide +kernel
end U63Sa0a9c944909730398e2a8c370dc4e7a15b8f6d3ef0d6d849c9fcf0619e3b9fa6
namespace U64S2b8efb0e99f01bfcb80eb1291d2190694805d9eba7844ac9a4571f546ccbd5d3
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v6_1 : Nat := 2
def v7_0 : Nat := 1
theorem j0 : covers 3 [v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0,v6_1] [v7_0] = true := by decide +kernel
end U64S2b8efb0e99f01bfcb80eb1291d2190694805d9eba7844ac9a4571f546ccbd5d3
namespace U65S953f6ed612cdf92fbb2b7a7f01b8a8ff009395d0da763ab63aee98f32cc86da3
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
end U65S953f6ed612cdf92fbb2b7a7f01b8a8ff009395d0da763ab63aee98f32cc86da3
namespace U66S4ac78ddfc526c36f9ea3c83453a57afb8895508e6ae6fa3eff21ac3626ae2e82
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v7_0] [v6_0] = true := by decide +kernel
end U66S4ac78ddfc526c36f9ea3c83453a57afb8895508e6ae6fa3eff21ac3626ae2e82
namespace U68S58609a340c7490df99b83d35b37e467800ef68dd9a58921cbe7ea4409ce447a8
def v4_0 : Nat := 0
def v5_0 : Nat := 1
def v6_0 : Nat := 0
def v6_1 : Nat := 1
theorem j0 : covers 3 [v4_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
end U68S58609a340c7490df99b83d35b37e467800ef68dd9a58921cbe7ea4409ce447a8
namespace U69S00067a2c0daabda3259d4324a7c79f5b89431be87a6c468ee255952015aa996a
def v9_0 : Nat := 11
def v10_0 : Nat := 7
def v11_0 : Nat := 3
theorem j0 : covers 15 [v9_0] [v11_0] = false := by decide +kernel
theorem j1 : covers 15 [v10_0] [v11_0] = false := by decide +kernel
theorem j2 : covers 15 [v9_0,v10_0] [v11_0] = true := by decide +kernel
end U69S00067a2c0daabda3259d4324a7c79f5b89431be87a6c468ee255952015aa996a
namespace U70S7617b224c373ab01a9b8ea59c669ab7da81be9cae2e4ffade34412825397a944
def v5_0 : Nat := 1
def v6_0 : Nat := 2
def v7_0 : Nat := 3
def v7_1 : Nat := 4
theorem j0 : covers 15 [v5_0,v6_0] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v6_0,v7_0,v7_1] [v7_0,v7_1] = true := by decide +kernel
end U70S7617b224c373ab01a9b8ea59c669ab7da81be9cae2e4ffade34412825397a944
namespace U71S7ab21e3d173b4b467c37b4cfb55d0fb50c308ebf887f4e3673c6471f97451f63
def v4_0 : Nat := 4
def v5_0 : Nat := 4
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 7 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end U71S7ab21e3d173b4b467c37b4cfb55d0fb50c308ebf887f4e3673c6471f97451f63
namespace U72S952ce11910cec1134dcc8fd51be706dd2731b3d20d145be46aec885cb1ebdc07
def v4_0 : Nat := 0
def v4_1 : Nat := 21
def v4_2 : Nat := 63
def v4_3 : Nat := 63
def v4_4 : Nat := 63
def v4_5 : Nat := 42
def v5_0 : Nat := 12
def v5_1 : Nat := 48
def v6_0 : Nat := 12
def v6_1 : Nat := 0
def v6_2 : Nat := 60
def v6_3 : Nat := 60
def v6_4 : Nat := 51
def v6_5 : Nat := 60
def v6_6 : Nat := 3
theorem j0 : covers 63 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5] [v5_0,v5_1] = false := by decide +kernel
theorem j1 : covers 63 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6] [v5_0,v5_1] = true := by decide +kernel
end U72S952ce11910cec1134dcc8fd51be706dd2731b3d20d145be46aec885cb1ebdc07
namespace U73S787c9eede84cf9d5a36127314c12d778f4c43a5bae653ecc55a1384cd037b6ec
def v5_0 : Nat := 3
def v6_0 : Nat := 3
def v6_1 : Nat := 0
def v6_2 : Nat := 0
def v6_3 : Nat := 3
def v6_4 : Nat := 3
def v7_0 : Nat := 1
def v8_0 : Nat := 3
def v8_1 : Nat := 0
def v8_2 : Nat := 0
def v8_3 : Nat := 0
def v8_4 : Nat := 3
def v8_5 : Nat := 0
def v8_6 : Nat := 3
def v8_7 : Nat := 0
def v8_8 : Nat := 1
theorem j0 : covers 3 [v5_0,v6_0,v6_1,v6_2,v6_3,v6_4] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8] = true := by decide +kernel
end U73S787c9eede84cf9d5a36127314c12d778f4c43a5bae653ecc55a1384cd037b6ec
namespace U74Sfe861e6e586837dd2cb0b2daa835298a7f8f7b77597960b225f450c4d0a4aebe
def v6_0 : Nat := 0
def v6_1 : Nat := 0
def v6_2 : Nat := 0
def v6_3 : Nat := 7
def v6_4 : Nat := 0
def v6_5 : Nat := 7
def v6_6 : Nat := 7
def v6_7 : Nat := 0
def v6_8 : Nat := 0
def v6_9 : Nat := 7
def v6_10 : Nat := 0
def v6_11 : Nat := 0
def v6_12 : Nat := 7
def v6_13 : Nat := 7
def v6_14 : Nat := 7
def v6_15 : Nat := 0
def v6_16 : Nat := 7
def v6_17 : Nat := 0
def v6_18 : Nat := 0
def v6_19 : Nat := 0
def v6_20 : Nat := 7
def v7_0 : Nat := 6
def v7_1 : Nat := 7
def v7_2 : Nat := 4
def v7_3 : Nat := 5
def v7_4 : Nat := 4
def v7_5 : Nat := 1
def v7_6 : Nat := 3
def v7_7 : Nat := 6
def v7_8 : Nat := 2
def v7_9 : Nat := 7
def v7_10 : Nat := 3
def v7_11 : Nat := 3
def v7_12 : Nat := 3
def v7_13 : Nat := 1
def v7_14 : Nat := 2
def v7_15 : Nat := 4
def v7_16 : Nat := 7
def v7_17 : Nat := 7
def v7_18 : Nat := 7
def v7_19 : Nat := 7
def v7_20 : Nat := 7
def v8_0 : Nat := 2
def v8_1 : Nat := 4
def v8_2 : Nat := 2
def v8_3 : Nat := 3
def v8_4 : Nat := 4
def v8_5 : Nat := 7
theorem j0 : covers 7 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v6_15,v6_16,v6_17,v6_18,v6_19,v6_20] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5] = false := by decide +kernel
theorem j1 : covers 7 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v6_15,v6_16,v6_17,v6_18,v6_19,v6_20,v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v7_6,v7_7,v7_8,v7_9,v7_10,v7_11,v7_12,v7_13,v7_14,v7_15,v7_16,v7_17,v7_18,v7_19,v7_20] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5] = true := by decide +kernel
end U74Sfe861e6e586837dd2cb0b2daa835298a7f8f7b77597960b225f450c4d0a4aebe
namespace U75Sddefef7083b0cd4b6f4b7b1da2fad5c0aeb92562bdb518bfc1e2dae7d4e3f515
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
end U75Sddefef7083b0cd4b6f4b7b1da2fad5c0aeb92562bdb518bfc1e2dae7d4e3f515
namespace U76S2f53a9728fe35cf6fb945d48f08a42cb5736a2187ac05eae8b9bc1f9f16d793c
def v5_0 : Nat := 3
def v6_0 : Nat := 0
def v6_1 : Nat := 3
def v7_0 : Nat := 3
def v8_0 : Nat := 2
def v9_0 : Nat := 1
def v9_1 : Nat := 2
theorem j0 : covers 3 [v5_0,v6_0,v6_1,v7_0] [v9_0,v9_1] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0,v6_1,v7_0,v8_0] [v9_0,v9_1] = true := by decide +kernel
end U76S2f53a9728fe35cf6fb945d48f08a42cb5736a2187ac05eae8b9bc1f9f16d793c
namespace U77S9601f3bace54ada83f357b9f665e03843ee0e25f8c0ff80fd62408d70daa8890
def v6_0 : Nat := 3
def v7_0 : Nat := 3
def v8_0 : Nat := 0
def v9_0 : Nat := 0
def v10_0 : Nat := 3
def v11_0 : Nat := 3
def v12_0 : Nat := 2
def v13_0 : Nat := 1
theorem j0 : covers 3 [v6_0,v7_0,v8_0,v9_0,v10_0,v11_0] [v13_0] = false := by decide +kernel
theorem j1 : covers 3 [v6_0,v7_0,v8_0,v9_0,v10_0,v11_0,v12_0] [v13_0] = true := by decide +kernel
end U77S9601f3bace54ada83f357b9f665e03843ee0e25f8c0ff80fd62408d70daa8890
namespace U78S86c85314928f33127b432f3e48499f875c63077cf2222618c586427f43773d40
def v7_0 : Nat := 4
def v7_1 : Nat := 0
def v7_2 : Nat := 3
def v7_3 : Nat := 0
def v7_4 : Nat := 7
def v8_0 : Nat := 4
def v8_1 : Nat := 0
def v8_2 : Nat := 3
def v8_3 : Nat := 0
def v8_4 : Nat := 7
def v9_0 : Nat := 4
def v9_1 : Nat := 4
def v9_2 : Nat := 7
def v9_3 : Nat := 7
def v10_0 : Nat := 4
def v10_1 : Nat := 4
def v10_2 : Nat := 7
def v10_3 : Nat := 7
def v11_0 : Nat := 6
def v12_0 : Nat := 3
theorem j0 : covers 7 [v7_0,v7_1,v7_2,v7_3,v7_4,v8_0,v8_1,v8_2,v8_3,v8_4,v9_0,v9_1,v9_2,v9_3,v10_0,v10_1,v10_2,v10_3] [v11_0] = false := by decide +kernel
theorem j1 : covers 7 [v7_0,v7_1,v7_2,v7_3,v7_4,v8_0,v8_1,v8_2,v8_3,v8_4,v9_0,v9_1,v9_2,v9_3,v10_0,v10_1,v10_2,v10_3] [v12_0] = true := by decide +kernel
end U78S86c85314928f33127b432f3e48499f875c63077cf2222618c586427f43773d40
namespace U79S4c2268b01bb10d16038e7a5ab931532103b545bf1b68f1ffab6aade2e22c2b68
def v5_0 : Nat := 1
def v6_0 : Nat := 1
def v7_0 : Nat := 10
def v7_1 : Nat := 12
theorem j0 : covers 15 [v5_0] [v6_0] = true := by decide +kernel
theorem j1 : covers 15 [v5_0] [v7_0,v7_1] = false := by decide +kernel
end U79S4c2268b01bb10d16038e7a5ab931532103b545bf1b68f1ffab6aade2e22c2b68
namespace U80S6edcc2ef763e803016983fc9a8734ca1f566eea3957b09aa25714a299deded94
def v4_0 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v6_0] [v5_0] = true := by decide +kernel
end U80S6edcc2ef763e803016983fc9a8734ca1f566eea3957b09aa25714a299deded94
namespace U81S3c00210f4d48f40899b31bb96c721db7684f9a588c0a96dffcb606c31c08dcd7
def v4_0 : Nat := 0
def v5_0 : Nat := 1
theorem j0 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
end U81S3c00210f4d48f40899b31bb96c721db7684f9a588c0a96dffcb606c31c08dcd7
namespace U82S419c6cc5ffe71a6c8062db45ce62514e614bc6b6711c2ef1d76d7073bc435c22
def v6_0 : Nat := 0
def v6_1 : Nat := 0
def v6_2 : Nat := 0
def v6_3 : Nat := 0
def v6_4 : Nat := 0
def v6_5 : Nat := 0
def v6_6 : Nat := 3
def v6_7 : Nat := 0
def v6_8 : Nat := 3
def v7_0 : Nat := 0
def v7_1 : Nat := 0
def v7_2 : Nat := 0
def v7_3 : Nat := 0
def v7_4 : Nat := 0
def v7_5 : Nat := 0
def v7_6 : Nat := 3
def v7_7 : Nat := 0
def v7_8 : Nat := 0
def v7_9 : Nat := 3
def v7_10 : Nat := 3
def v8_0 : Nat := 3
def v8_1 : Nat := 0
def v8_2 : Nat := 3
def v8_3 : Nat := 0
def v8_4 : Nat := 0
def v8_5 : Nat := 0
def v8_6 : Nat := 3
def v8_7 : Nat := 3
def v8_8 : Nat := 3
def v8_9 : Nat := 3
def v9_0 : Nat := 3
def v9_1 : Nat := 0
def v9_2 : Nat := 1
def v9_3 : Nat := 0
def v9_4 : Nat := 1
def v9_5 : Nat := 1
def v9_6 : Nat := 3
def v9_7 : Nat := 3
def v10_0 : Nat := 2
theorem j0 : covers 3 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v7_6,v7_7,v7_8,v7_9,v7_10,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9] [v10_0] = false := by decide +kernel
theorem j1 : covers 3 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v7_6,v7_7,v7_8,v7_9,v7_10,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v9_0,v9_1,v9_2,v9_3,v9_4,v9_5,v9_6,v9_7] [v10_0] = true := by decide +kernel
end U82S419c6cc5ffe71a6c8062db45ce62514e614bc6b6711c2ef1d76d7073bc435c22
namespace U83S852c799068e297c94c56d4dcf8a80d2ee653d27f11bbf61fc05db3e9485385a9
def v4_0 : Nat := 0
def v4_1 : Nat := 0
def v4_2 : Nat := 3
def v5_0 : Nat := 3
def v5_1 : Nat := 3
def v6_0 : Nat := 1
theorem j0 : covers 3 [v4_0,v4_1,v4_2,v5_0,v5_1] [v6_0] = false := by decide +kernel
end U83S852c799068e297c94c56d4dcf8a80d2ee653d27f11bbf61fc05db3e9485385a9
namespace U84Sac083a579cf72290f9302dae9eea70bc577aeee29e4dfe792dc82588ff2b6e5d
def v8_0 : Nat := 15
def v9_0 : Nat := 0x3f0
def v10_0 : Nat := 341
def v10_1 : Nat := 614
def v10_2 : Nat := 120
def v10_3 : Nat := 896
theorem j0 : covers 0x3ff [v8_0] [v9_0] = true := by decide +kernel
theorem j1 : covers 0x3ff [v9_0] [v8_0] = true := by decide +kernel
theorem j2 : covers 0x3ff [v8_0] [v10_0,v10_1,v10_2,v10_3] = false := by decide +kernel
theorem j3 : covers 0x3ff [v10_0,v10_1,v10_2,v10_3] [v8_0] = true := by decide +kernel
theorem j4 : covers 0x3ff [v10_0,v10_1,v10_2,v10_3] [v9_0] = true := by decide +kernel
end U84Sac083a579cf72290f9302dae9eea70bc577aeee29e4dfe792dc82588ff2b6e5d
namespace U85Sc0ecd8836ca94df1457a574eff3267d5134294dbe113cb7e55fee42fc138cdf8
def v5_0 : Nat := 15
def v6_0 : Nat := 10
def v7_0 : Nat := 12
def v8_0 : Nat := 7
theorem j0 : covers 15 [v5_0,v6_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v7_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end U85Sc0ecd8836ca94df1457a574eff3267d5134294dbe113cb7e55fee42fc138cdf8
namespace U86Safc40ba5983e182f1a82d27dd8dc7123fe2de2655bf4ba4cc4b9a6f117c224d1
def v4_0 : Nat := 4
def v5_0 : Nat := 2
def v6_0 : Nat := 2
def v6_1 : Nat := 4
theorem j0 : covers 7 [v4_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
end U86Safc40ba5983e182f1a82d27dd8dc7123fe2de2655bf4ba4cc4b9a6f117c224d1
namespace U87S4b992b81f0bc8681d069009e1ec67718e7e5f431e3c3511770943562f501b8ea
def v4_0 : Nat := 3
def v4_1 : Nat := 1
def v5_0 : Nat := 0
def v5_1 : Nat := 0
def v5_2 : Nat := 3
def v6_0 : Nat := 3
def v6_1 : Nat := 1
def v7_0 : Nat := 1
def v7_1 : Nat := 2
theorem j0 : covers 3 [v5_0,v5_1,v5_2] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v5_1,v5_2,v6_0,v6_1] [v7_0,v7_1] = true := by decide +kernel
theorem j2 : covers 3 [v4_0,v4_1] [v7_0,v7_1] = true := by decide +kernel
end U87S4b992b81f0bc8681d069009e1ec67718e7e5f431e3c3511770943562f501b8ea
namespace U88S077a7169268e9560e7821d3e9712fa00b7c211b0d7fd06b8f06bc6727faefb4f
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v7_0] [v6_0] = true := by decide +kernel
end U88S077a7169268e9560e7821d3e9712fa00b7c211b0d7fd06b8f06bc6727faefb4f
namespace U89S4dbdad9b5af0b0149008fb935ef852328d77e0bd751aee54d1fef626c550d035
def v5_0 : Nat := 0
def v6_0 : Nat := 0
def v7_0 : Nat := 1
def v7_1 : Nat := 1
def v7_2 : Nat := 1
def v7_3 : Nat := 1
def v7_4 : Nat := 0
def v7_5 : Nat := 1
def v7_6 : Nat := 0
def v7_7 : Nat := 0
def v7_8 : Nat := 1
def v7_9 : Nat := 0
def v7_10 : Nat := 1
def v7_11 : Nat := 1
def v8_0 : Nat := 2
theorem j0 : covers 3 [v5_0,v6_0] [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v7_6,v7_7,v7_8,v7_9,v7_10,v7_11] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0] [v8_0] = false := by decide +kernel
end U89S4dbdad9b5af0b0149008fb935ef852328d77e0bd751aee54d1fef626c550d035
namespace U90S7948924ccacb8a8152531d9f34973de2d5dfc8814737f6f57cd3f49ebb7fd489
def v6_0 : Nat := 4
def v6_1 : Nat := 8
def v7_0 : Nat := 6
def v8_0 : Nat := 10
theorem j0 : covers 15 [v6_0,v6_1] [v7_0] = false := by decide +kernel
theorem j1 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 15 [v6_0,v6_1,v8_0] [v7_0] = true := by decide +kernel
end U90S7948924ccacb8a8152531d9f34973de2d5dfc8814737f6f57cd3f49ebb7fd489
namespace U91S403e082ffc39e965c38c6b940595372e6392047dbc9b8e00b5b2cbdf0b92954e
def v4_0 : Nat := 0
def v4_1 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 1
theorem j0 : covers 3 [v4_0,v4_1] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v4_1,v5_0] [v6_0] = true := by decide +kernel
end U91S403e082ffc39e965c38c6b940595372e6392047dbc9b8e00b5b2cbdf0b92954e
namespace U92S2f8bc5661f322510005a8ab6f17d9a28383e9e8805b9f63920472a09f0dde4e0
def v6_0 : Nat := 3
def v7_0 : Nat := 3
def v8_0 : Nat := 3
def v9_0 : Nat := 3
def v10_0 : Nat := 3
def v10_1 : Nat := 2
def v10_2 : Nat := 1
def v10_3 : Nat := 3
theorem j0 : covers 3 [v6_0,v7_0,v8_0,v9_0] [v10_0,v10_1,v10_2,v10_3] = false := by decide +kernel
end U92S2f8bc5661f322510005a8ab6f17d9a28383e9e8805b9f63920472a09f0dde4e0
namespace U93S89c39677241531d95ab4120e2d32cbfa72f375068ed4c6325f1903aeb1d9373f
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := 3
def v9_0 : Nat := 2
def v10_0 : Nat := 2
theorem j0 : covers 3 [v6_0,v7_0,v8_0] [v10_0] = false := by decide +kernel
theorem j1 : covers 3 [v9_0] [v10_0] = true := by decide +kernel
end U93S89c39677241531d95ab4120e2d32cbfa72f375068ed4c6325f1903aeb1d9373f
namespace U94S897836c50f1bc9186241b2fd339ba79640f891605f595a21b752672c219fcf7b
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 1
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v7_0] [v6_0] = true := by decide +kernel
end U94S897836c50f1bc9186241b2fd339ba79640f891605f595a21b752672c219fcf7b
namespace U95S847dbc5e687a3bd40f3d3399c5fe231a655c24b078738454bc8001800b131d51
def v6_0 : Nat := 10
def v7_0 : Nat := 12
def v8_0 : Nat := 3
theorem j0 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 15 [v6_0,v8_0] [v7_0] = true := by decide +kernel
end U95S847dbc5e687a3bd40f3d3399c5fe231a655c24b078738454bc8001800b131d51
namespace U96Se771c71a52cfcf905159395772ebebea5c10f1407818ce2dd77bd9fbcfafd9c6
def v4_0 : Nat := 3
def v5_0 : Nat := 3
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := 3
def v9_0 : Nat := 3
def v11_0 : Nat := 2
def v12_0 : Nat := 2
theorem j0 : covers 3 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v11_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v12_0] [v11_0] = true := by decide +kernel
end U96Se771c71a52cfcf905159395772ebebea5c10f1407818ce2dd77bd9fbcfafd9c6
namespace U97Sf604bba54a6c934f2c0d720217d6547fb4be07d1365e2f79ede07557a60fd702
def v3_0 : Nat := 12
def v4_0 : Nat := 10
theorem j0 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end U97Sf604bba54a6c934f2c0d720217d6547fb4be07d1365e2f79ede07557a60fd702
namespace U98S275aacecf0443c2b50b69e3292ae8abd7fd84f60a29018dcb49a256b8e292269
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 2
theorem j0 : covers 3 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0,v5_0] [v6_0] = true := by decide +kernel
end U98S275aacecf0443c2b50b69e3292ae8abd7fd84f60a29018dcb49a256b8e292269
namespace U99S627836239e1429142a8deb56e6508ff992596158951326ba921e64ef1c56f6e2
def v5_0 : Nat := 3
def v6_0 : Nat := 2
def v7_0 : Nat := 2
theorem j0 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0] [v7_0] = true := by decide +kernel
end U99S627836239e1429142a8deb56e6508ff992596158951326ba921e64ef1c56f6e2
namespace Sc65579e755ba8d5ff37c6545c6b72eeaa441a22fd9c10a7a8dcb13e835c562fb
def v4_0 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 4
def v6_1 : Nat := 1
def v7_0 : Nat := (v4_0 &&& v4_0)
def v8_0 : Nat := (7 ^^^ v7_0)
def v9_0 : Nat := (v4_0 &&& v5_0)
def v10_0 : Nat := (v4_0 ^^^ v9_0)
theorem j0 : covers 7 [v7_0] [v6_0,v6_1] = false := by decide +kernel
theorem j1 : covers 7 [v7_0,v5_0] [v6_0,v6_1] = true := by decide +kernel
theorem j2 : covers 7 [v10_0,v9_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v8_0] = false := by decide +kernel
end Sc65579e755ba8d5ff37c6545c6b72eeaa441a22fd9c10a7a8dcb13e835c562fb
namespace Sce30b75d0225f440a239fe94b12448fd9cd9280cfac0d2ed9d441ce53a90f78d
def v5_0 : Nat := 0
def v6_0 : Nat := 2
def v7_0 : Nat := 1
theorem j0 : covers 3 [v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v6_0] [v7_0] = true := by decide +kernel
end Sce30b75d0225f440a239fe94b12448fd9cd9280cfac0d2ed9d441ce53a90f78d
namespace Sef285dd87a8f0d92820ad8dd7e9fc8694f613942736c0f51046803120b9fedd9
def v4_0 : Nat := 0xff0
def v4_1 : Nat := 0xf000
def v5_0 : Nat := 0x3c3c
def v5_1 : Nat := 0xc0c0
def v6_0 : Nat := 0x6666
def v6_1 : Nat := 0x8888
def v7_0 : Nat := 0x55aa
def v7_1 : Nat := 0xaa00
def v8_0 : Nat := 0xff00
def v9_0 : Nat := 0xaaaa
def v9_1 : Nat := 0xcccc
def v9_2 : Nat := 0xf0f0
def v9_3 : Nat := 0xff00
theorem j0 : covers 0xffff [v4_0,v4_1,v5_0,v5_1,v6_0,v6_1,v7_0,v7_1] [v9_0,v9_1,v9_2,v9_3] = false := by decide +kernel
theorem j1 : covers 0xffff [v4_0,v4_1,v5_0,v5_1,v6_0,v6_1,v7_0,v7_1,v8_0] [v9_0,v9_1,v9_2,v9_3] = true := by decide +kernel
end Sef285dd87a8f0d92820ad8dd7e9fc8694f613942736c0f51046803120b9fedd9
namespace Sebf83535a55b91a689bd000c9ceb9cd7e644e9fefd8cbee823364cb13daa306e
def v4_0 : Nat := 12
def v5_0 : Nat := 1
def v6_0 : Nat := 10
def v7_0 : Nat := 10
def v7_1 : Nat := 12
theorem j0 : covers 15 [v4_0] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v7_0,v7_1] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v6_0] [v7_0,v7_1] = true := by decide +kernel
end Sebf83535a55b91a689bd000c9ceb9cd7e644e9fefd8cbee823364cb13daa306e
namespace S56db32826f9335322079372b34406eb413faef71bacc80f9848a155c9d26811d
def v5_0 : Nat := 10
def v6_0 : Nat := 12
def v7_0 : Nat := 6
def v7_1 : Nat := 8
theorem j0 : covers 15 [v6_0] [v7_0,v7_1] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v6_0] [v7_0,v7_1] = true := by decide +kernel
end S56db32826f9335322079372b34406eb413faef71bacc80f9848a155c9d26811d
namespace S0cf8e5123c2a40766189972f67f88c6e50cc079b62d9946a7d49ca24ae392ad2
def v5_0 : Nat := 3
def v6_0 : Nat := 10
def v7_0 : Nat := 2
theorem j0 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v6_0] [v7_0] = true := by decide +kernel
end S0cf8e5123c2a40766189972f67f88c6e50cc079b62d9946a7d49ca24ae392ad2
namespace S84b1ea6823bb1d5e0741fe9e0604b14342f440ab3728760b3cf350c051a0d982
def v4_0 : Nat := 0
def v5_0 : Nat := 10
theorem j0 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
end S84b1ea6823bb1d5e0741fe9e0604b14342f440ab3728760b3cf350c051a0d982
namespace Sa5dafc80e82825c9ae94efcb4d911c0220bf54709979d3eba6f9cd6c215be920
def v5_0 : Nat := 0
def v5_1 : Nat := 0
def v5_2 : Nat := 0
def v5_3 : Nat := 7
def v6_0 : Nat := 1
def v7_0 : Nat := 1
theorem j0 : covers 7 [v5_0,v5_1,v5_2,v5_3] [v7_0] = false := by decide +kernel
theorem j1 : covers 7 [v6_0] [v7_0] = true := by decide +kernel
end Sa5dafc80e82825c9ae94efcb4d911c0220bf54709979d3eba6f9cd6c215be920
namespace S84bb6d962871f0b6edeca14d3671b45f7aefdda5f8b62b36132775570bc34a37
def v8_0 : Nat := 6
def v9_0 : Nat := 15
def v9_1 : Nat := 9
def v10_0 : Nat := 3
def v10_1 : Nat := 1
def v10_2 : Nat := 8
def v11_0 : Nat := 10
def v11_1 : Nat := 12
theorem j0 : covers 15 [v8_0] [v9_0,v9_1] = true := by decide +kernel
theorem j1 : covers 15 [v8_0,v9_0,v9_1] [v11_0,v11_1] = false := by decide +kernel
theorem j2 : covers 15 [v8_0,v10_0,v10_1,v10_2] [v11_0,v11_1] = true := by decide +kernel
end S84bb6d962871f0b6edeca14d3671b45f7aefdda5f8b62b36132775570bc34a37
namespace S0d033a1c10f8901720b65bdbe5a2951e47da34ed339cc48e61d17a5f8883dd75
def v6_0 : Nat := 5
def v7_0 : Nat := 19
def v8_0 : Nat := 7
def v9_0 : Nat := 3
theorem j0 : covers 31 [v6_0] [v9_0] = false := by decide +kernel
theorem j1 : covers 31 [v7_0] [v9_0] = false := by decide +kernel
theorem j2 : covers 31 [v8_0] [v9_0] = false := by decide +kernel
theorem j3 : covers 31 [v7_0,v8_0] [v9_0] = true := by decide +kernel
end S0d033a1c10f8901720b65bdbe5a2951e47da34ed339cc48e61d17a5f8883dd75
namespace Sa73306edb2d70f64bd099af9d7771b43a21e495c70568fab0dda7832ba8b708d
def v4_0 : Nat := 4
def v5_0 : Nat := 4
def v6_0 : Nat := 6
def v7_0 : Nat := 6
theorem j0 : covers 7 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end Sa73306edb2d70f64bd099af9d7771b43a21e495c70568fab0dda7832ba8b708d
namespace S8c06ec979d2b1172eee71485964807c51c28c6e4fced96543dbf64d5dddd34bd
def v4_0 : Nat := 6
def v5_0 : Nat := 4
theorem j0 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
end S8c06ec979d2b1172eee71485964807c51c28c6e4fced96543dbf64d5dddd34bd
namespace Sb2dc01e9bac71112dc11aa01c2f826800346fd6adad222175fec3ee508e3f583
def v5_0 : Nat := 3
def v6_0 : Nat := 3
def v7_0 : Nat := 2
def v8_0 : Nat := 1
theorem j0 : covers 3 [v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 3 [v5_0,v8_0] [v7_0] = true := by decide +kernel
end Sb2dc01e9bac71112dc11aa01c2f826800346fd6adad222175fec3ee508e3f583
