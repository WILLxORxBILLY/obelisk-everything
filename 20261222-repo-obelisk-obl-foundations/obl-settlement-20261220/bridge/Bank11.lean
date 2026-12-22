import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S5756ca80367bf67c88420f3390a061d446d518d9c4306143f32267979a1c5798
def v3_0 : Nat := 10
def v4_0 : Nat := 9
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S5756ca80367bf67c88420f3390a061d446d518d9c4306143f32267979a1c5798
namespace S591dda7a10bb6c0f621fc88265c6c56b80148d4d53106bbe0bed977435c2d453
def v3_0 : Nat := 511
def v4_0 : Nat := 255
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 511
theorem j0 : covers 511 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 511 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 511 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 511 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 511 [v3_0] [v4_0] = false := by decide +kernel
end S591dda7a10bb6c0f621fc88265c6c56b80148d4d53106bbe0bed977435c2d453
namespace S5947f2730bb918e5fec2f2a8bdc2721f60fbc0d71c648a9ca6f9083a4f2a26ba
def v3_0 : Nat := 31
def v4_0 : Nat := 25
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 31 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S5947f2730bb918e5fec2f2a8bdc2721f60fbc0d71c648a9ca6f9083a4f2a26ba
namespace S5e64b826724ac7215ed04f8f4f9098689a05acb08ca2c44abffa4e912b0ff419
def v3_0 : Nat := 22
def v4_0 : Nat := 13
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S5e64b826724ac7215ed04f8f4f9098689a05acb08ca2c44abffa4e912b0ff419
namespace S623522c1338ea4aa5cc378f3d4e89eeb58248f77ecd39d30efa6cd313f510244
def v3_0 : Nat := 0
def v4_0 : Nat := 15
def v5_0 : Nat := 15
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v6_0
theorem j1 : (force 15 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v6_0] [v4_0] = true := by decide +kernel
def v15_0 : Nat := v7_0
theorem j6 : (force 15 [v6_0] 0 (v15_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j7 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 15 [v6_0] [v5_0] = true := by decide +kernel
def v21_0 : Nat := v7_0
theorem j11 : (force 15 [v6_0] 0 (v21_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j12 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
theorem j14 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S623522c1338ea4aa5cc378f3d4e89eeb58248f77ecd39d30efa6cd313f510244
namespace S62820ab9d705a910d2cc657ed552450bf815a9f2ef10d3990734f17f14a5fca2
def v3_0 : Nat := 2
def v4_0 : Nat := 1
def v5_0 : Nat := 2
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 3
theorem j0 : covers 3 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ v4_0)
theorem j2 : (force 3 [v6_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := v5_0
theorem j4 : (force 3 [v6_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v6_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := (v7_0 ^^^ v3_0)
theorem j8 : (force 3 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v21_0 : Nat := (v7_0 ^^^ v5_0)
theorem j10 : (force 3 [v6_0] 0 (v21_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j11 : covers 3 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
def v26_0 : Nat := v3_0
theorem j14 : (force 3 [v6_0] 0 (v26_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j15 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
def v29_0 : Nat := (v7_0 ^^^ v4_0)
theorem j16 : (force 3 [v6_0] 0 (v29_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j17 : covers 3 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S62820ab9d705a910d2cc657ed552450bf815a9f2ef10d3990734f17f14a5fca2
namespace S6c7eba172cf48726909224395c712b401740ad0fe1817a5c19628ac1c75992d8
def v3_0 : Nat := 5
def v4_0 : Nat := 7
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S6c7eba172cf48726909224395c712b401740ad0fe1817a5c19628ac1c75992d8
namespace S6e0790eceb32f6d4e6d6686a71a9b9954e65077bca769b738b15f5d6a58b5905
def v3_0 : Nat := 0xfff
def v4_0 : Nat := 0x7ff
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 0xfff
theorem j0 : covers 0xfff [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 0xfff [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 0xfff [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 0xfff [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 0xfff [v3_0] [v4_0] = false := by decide +kernel
end S6e0790eceb32f6d4e6d6686a71a9b9954e65077bca769b738b15f5d6a58b5905
namespace S746f026492ea0322ed9a5585e84cd8de2c81505ef993132ad71bb484fa32986b
def v3_0 : Nat := 10
def v4_0 : Nat := 12
def v5_0 : Nat := 15
def v6_0 : Nat := 8
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v7_0] [v5_0] = true := by decide +kernel
def v20_0 : Nat := v8_0
theorem j11 : (force 15 [v7_0] 0 (v20_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j12 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
theorem j14 : covers 15 [v6_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j16 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j18 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v31_0 : Nat := (v3_0 &&& v4_0)
theorem j21 : (force 15 [v7_0] 0 (v31_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j22 : covers 15 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 15 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j24 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S746f026492ea0322ed9a5585e84cd8de2c81505ef993132ad71bb484fa32986b
namespace S748414ffeb28d934aff7d9fee22dfecd09281b11e8800215297c051a8f7f66ce
def v3_0 : Nat := 4
def v4_0 : Nat := 8
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S748414ffeb28d934aff7d9fee22dfecd09281b11e8800215297c051a8f7f66ce
