import Obelisk
namespace Cut48
set_option maxHeartbeats 5000000
def p16v1 : List Nat := [0x0,0x0,0x0,0x2000000,0x2000000,0x4200000,0x8000000,0x2000000,0x0,0x2000000,0x2000000,0x0,0x0,0x3000000,0x2040000,0x0,0x1000000,0x400000,0x204000,0x2000000,0x0,0x2040020,0x2020000,0x0,0x12000,0x4686698,0x2000020,0x40]
theorem p16v1_0 : ((p16v1[3]!) &&& 0x2000000) = 0x2000000 := by decide +kernel
#print axioms p16v1_0
def p17v1 : List Nat := [0xa10000,0x0,0x0,0x0,0x0,0x810000,0x8220000,0x0,0x0,0x200000,0x2410000,0x420000,0x420000,0x6000000,0x80000,0x0,0x2500421,0x3081840,0x100000,0x824000,0x4050000,0x2000241,0x1811c00,0x480021,0x420000,0x232400,0x102000,0x40]
theorem p17v1_0 : ((p17v1[0]!) &&& 0x10000) = 0x10000 := by decide +kernel
#print axioms p17v1_0
def p18v1 : List Nat := [0x2000000,0x0,0x0,0x0,0x0,0x4550000,0x9020000,0x0,0x0,0x2a20000,0x1400000,0xc00000,0xc00000,0x0,0xc00000,0x0,0x4900020,0x3280240,0x500020,0xa220000,0x4050020,0x80a0200,0x45c20,0x4015a00,0xa020440,0x10a0201,0x910020,0x1280040]
theorem p18v1_0 : ((p18v1[0]!) &&& 0x2000000) = 0x2000000 := by decide +kernel
#print axioms p18v1_0
def p28v1 : List Nat := [0x1100000,0x0,0x0,0x2220000,0x0,0x42110000,0x90640000,0x0,0x21010000,0x10a0000,0x40000,0x10020000,0x10020000,0x50800000,0xa0100000,0x21010000,0x2148120,0x98081a08,0x11210440,0x26820200,0x40014021,0x8840048,0x90000040,0x40282000,0x94048301,0x48090028,0x41080000,0x2220000,0x41463840,0x8c100,0x16902020,0x1424040]
theorem p28v1_0 : ((p28v1[0]!) &&& 0x23f0000) = 0x100000 := by decide +kernel
#print axioms p28v1_0
theorem p28v1_1 : ((p28v1[0]! ^^^ p28v1[3]! ^^^ p28v1[5]! ^^^ p28v1[6]! ^^^ p28v1[8]! ^^^ p28v1[10]!) &&& 0x23f0000) = 0x20000 := by decide +kernel
#print axioms p28v1_1
theorem p28v1_2 : ((p28v1[8]!) &&& 0x23f0000) = 0x10000 := by decide +kernel
#print axioms p28v1_2
theorem p28v1_3 : ((p28v1[10]!) &&& 0x23f0000) = 0x40000 := by decide +kernel
#print axioms p28v1_3
theorem p28v1_4 : ((p28v1[0]! ^^^ p28v1[5]! ^^^ p28v1[8]!) &&& 0x23f0000) = 0x2000000 := by decide +kernel
#print axioms p28v1_4
theorem p28v1_5 : ((p28v1[0]! ^^^ p28v1[3]! ^^^ p28v1[5]! ^^^ p28v1[6]! ^^^ p28v1[8]! ^^^ p28v1[9]! ^^^ p28v1[10]!) &&& 0x23f0000) = 0x80000 := by decide +kernel
#print axioms p28v1_5
theorem p28v1_6 : ((p28v1[6]! ^^^ p28v1[10]!) &&& 0x23f0000) = 0x200000 := by decide +kernel
#print axioms p28v1_6
def p28v2 : List Nat := [0x1010000,0x0,0x0,0x20220000,0x0,0x24110000,0x99040000,0x0,0x1000000,0x1080000,0x8010000,0x12120000,0x12120000,0x50a00000,0x500000,0x1000000,0x20040421,0x99601808,0x11210040,0x6000200,0x62405820,0x10062008,0x91124000,0x42002000,0x80468341,0x28981800,0x20080020,0x12020440,0x8663840,0x86110028,0x902000,0x21420040]
theorem p28v2_0 : ((p28v2[0]! ^^^ p28v2[8]!) &&& 0x91f0000) = 0x10000 := by decide +kernel
#print axioms p28v2_0
theorem p28v2_1 : ((p28v2[3]!) &&& 0x91f0000) = 0x20000 := by decide +kernel
#print axioms p28v2_1
theorem p28v2_2 : ((p28v2[0]! ^^^ p28v2[5]! ^^^ p28v2[8]!) &&& 0x91f0000) = 0x100000 := by decide +kernel
#print axioms p28v2_2
theorem p28v2_3 : ((p28v2[0]! ^^^ p28v2[6]! ^^^ p28v2[10]!) &&& 0x91f0000) = 0x40000 := by decide +kernel
#print axioms p28v2_3
theorem p28v2_4 : ((p28v2[8]!) &&& 0x91f0000) = 0x1000000 := by decide +kernel
#print axioms p28v2_4
theorem p28v2_5 : ((p28v2[8]! ^^^ p28v2[9]!) &&& 0x91f0000) = 0x80000 := by decide +kernel
#print axioms p28v2_5
theorem p28v2_6 : ((p28v2[0]! ^^^ p28v2[8]! ^^^ p28v2[10]!) &&& 0x91f0000) = 0x8000000 := by decide +kernel
#print axioms p28v2_6
def p28v3 : List Nat := [0x110000,0x0,0x0,0x22000000,0x0,0x66000000,0x9600000,0x0,0x20010000,0x20000,0x8050000,0x2100000,0x2100000,0x200000,0xa0400000,0x20010000,0x22108501,0x1680200,0x400,0x20820000,0x22411801,0x18822040,0x1124040,0x2280000,0x14420040,0x60911828,0x61000020,0x10200440,0x49200000,0x8619c128,0x16000020,0x20004000]
theorem p28v3_0 : ((p28v3[8]!) &&& 0x6370000) = 0x10000 := by decide +kernel
#print axioms p28v3_0
theorem p28v3_1 : ((p28v3[3]!) &&& 0x6370000) = 0x2000000 := by decide +kernel
#print axioms p28v3_1
theorem p28v3_2 : ((p28v3[3]! ^^^ p28v3[5]!) &&& 0x6370000) = 0x4000000 := by decide +kernel
#print axioms p28v3_2
theorem p28v3_3 : ((p28v3[6]!) &&& 0x6370000) = 0x200000 := by decide +kernel
#print axioms p28v3_3
theorem p28v3_4 : ((p28v3[0]! ^^^ p28v3[8]!) &&& 0x6370000) = 0x100000 := by decide +kernel
#print axioms p28v3_4
theorem p28v3_5 : ((p28v3[9]!) &&& 0x6370000) = 0x20000 := by decide +kernel
#print axioms p28v3_5
theorem p28v3_6 : ((p28v3[8]! ^^^ p28v3[10]!) &&& 0x6370000) = 0x40000 := by decide +kernel
#print axioms p28v3_6
def p28v4 : List Nat := [0x100000,0x0,0x0,0x22000000,0x0,0x4880000,0x99660000,0x0,0x20010000,0x0,0xa050000,0x100000,0x100000,0x0,0xa0100000,0x20010000,0x64108500,0x98400040,0x11600440,0x4000020,0x46415801,0x89840040,0x11160040,0x22200020,0x90640040,0x40900408,0x20190020,0x90220440,0x49460040,0x8481c108,0x12110000,0x29224040]
theorem p28v4_0 : ((p28v4[0]!) &&& 0x221f0000) = 0x100000 := by decide +kernel
#print axioms p28v4_0
theorem p28v4_1 : ((p28v4[0]! ^^^ p28v4[3]! ^^^ p28v4[14]!) &&& 0x221f0000) = 0x2000000 := by decide +kernel
#print axioms p28v4_1
theorem p28v4_2 : ((p28v4[5]!) &&& 0x221f0000) = 0x80000 := by decide +kernel
#print axioms p28v4_2
theorem p28v4_3 : ((p28v4[3]! ^^^ p28v4[6]! ^^^ p28v4[8]! ^^^ p28v4[10]!) &&& 0x221f0000) = 0x20000 := by decide +kernel
#print axioms p28v4_3
theorem p28v4_4 : ((p28v4[0]! ^^^ p28v4[8]! ^^^ p28v4[14]!) &&& 0x221f0000) = 0x10000 := by decide +kernel
#print axioms p28v4_4
theorem p28v4_5 : ((p28v4[3]! ^^^ p28v4[8]! ^^^ p28v4[10]!) &&& 0x221f0000) = 0x40000 := by decide +kernel
#print axioms p28v4_5
theorem p28v4_6 : ((p28v4[0]! ^^^ p28v4[14]!) &&& 0x221f0000) = 0x20000000 := by decide +kernel
#print axioms p28v4_6
def p28v5 : List Nat := [0x1000000,0x0,0x0,0x20220000,0x0,0x46990000,0x9020000,0x0,0x1000000,0x10a0000,0xa010000,0x10120000,0x10120000,0x50800000,0x0,0x1000000,0x66040420,0x481a48,0x410000,0x22820220,0x6401820,0x81000008,0x81160000,0x62082020,0x4608341,0x8990420,0x61110020,0x92000440,0x8003800,0x84890008,0x4812020,0x28600000]
theorem p28v5_0 : ((p28v5[0]!) &&& 0x1bb0000) = 0x1000000 := by decide +kernel
#print axioms p28v5_0
theorem p28v5_1 : ((p28v5[0]! ^^^ p28v5[6]!) &&& 0x1bb0000) = 0x20000 := by decide +kernel
#print axioms p28v5_1
theorem p28v5_2 : ((p28v5[10]!) &&& 0x1bb0000) = 0x10000 := by decide +kernel
#print axioms p28v5_2
theorem p28v5_3 : ((p28v5[0]! ^^^ p28v5[3]! ^^^ p28v5[6]!) &&& 0x1bb0000) = 0x200000 := by decide +kernel
#print axioms p28v5_3
theorem p28v5_4 : ((p28v5[6]! ^^^ p28v5[9]!) &&& 0x1bb0000) = 0x80000 := by decide +kernel
#print axioms p28v5_4
theorem p28v5_5 : ((p28v5[0]! ^^^ p28v5[6]! ^^^ p28v5[11]!) &&& 0x1bb0000) = 0x100000 := by decide +kernel
#print axioms p28v5_5
theorem p28v5_6 : ((p28v5[0]! ^^^ p28v5[5]! ^^^ p28v5[9]! ^^^ p28v5[10]! ^^^ p28v5[11]!) &&& 0x1bb0000) = 0x800000 := by decide +kernel
#print axioms p28v5_6
def p28v6 : List Nat := [0x1110000,0x0,0x0,0x2220000,0x0,0x20990000,0x620000,0x0,0x21010000,0x1080000,0x2040000,0x12020000,0x12020000,0x50a00000,0xa0400000,0x21010000,0x44148121,0x1201848,0x410400,0x2000220,0x24010021,0x99822048,0x80044040,0x60202020,0x10228301,0x68081c08,0x110000,0x82200000,0x41203800,0x290c120,0x12812000,0x8604000]
theorem p28v6_0 : ((p28v6[8]!) &&& 0xdf0000) = 0x10000 := by decide +kernel
#print axioms p28v6_0
theorem p28v6_1 : ((p28v6[3]!) &&& 0xdf0000) = 0x20000 := by decide +kernel
#print axioms p28v6_1
theorem p28v6_2 : ((p28v6[9]!) &&& 0xdf0000) = 0x80000 := by decide +kernel
#print axioms p28v6_2
theorem p28v6_3 : ((p28v6[3]! ^^^ p28v6[6]!) &&& 0xdf0000) = 0x400000 := by decide +kernel
#print axioms p28v6_3
theorem p28v6_4 : ((p28v6[0]! ^^^ p28v6[8]!) &&& 0xdf0000) = 0x100000 := by decide +kernel
#print axioms p28v6_4
theorem p28v6_5 : ((p28v6[0]! ^^^ p28v6[5]! ^^^ p28v6[9]!) &&& 0xdf0000) = 0x800000 := by decide +kernel
#print axioms p28v6_5
theorem p28v6_6 : ((p28v6[10]!) &&& 0xdf0000) = 0x40000 := by decide +kernel
#print axioms p28v6_6
def p28v7 : List Nat := [0x10000,0x0,0x0,0x0,0x0,0x62880000,0x90060000,0x0,0x0,0x20000,0x2000000,0x2000000,0x2000000,0x200000,0x500000,0x0,0x46000001,0x99280240,0x11600040,0x24820020,0x64004000,0x91062000,0x10044000,0x20080020,0x84260000,0x20011c20,0x41190000,0x80020000,0x660040,0x2980020,0x4110020,0x9220040]
theorem p28v7_0 : ((p28v7[0]!) &&& 0x23f0000) = 0x10000 := by decide +kernel
#print axioms p28v7_0
theorem p28v7_1 : ((p28v7[5]! ^^^ p28v7[10]!) &&& 0x23f0000) = 0x80000 := by decide +kernel
#print axioms p28v7_1
theorem p28v7_2 : ((p28v7[9]!) &&& 0x23f0000) = 0x20000 := by decide +kernel
#print axioms p28v7_2
theorem p28v7_3 : ((p28v7[6]! ^^^ p28v7[9]!) &&& 0x23f0000) = 0x40000 := by decide +kernel
#print axioms p28v7_3
theorem p28v7_4 : ((p28v7[10]!) &&& 0x23f0000) = 0x2000000 := by decide +kernel
#print axioms p28v7_4
theorem p28v7_5 : ((p28v7[13]!) &&& 0x23f0000) = 0x200000 := by decide +kernel
#print axioms p28v7_5
theorem p28v7_6 : ((p28v7[14]!) &&& 0x23f0000) = 0x100000 := by decide +kernel
#print axioms p28v7_6
def p28v8 : List Nat := [0x11000000,0x0,0x0,0x200000,0x0,0x0,0x8440000,0x0,0x200000,0x4080000,0x0,0x10020000,0x10020000,0x40000000,0x0,0x200000,0x40000,0x88281800,0x8010040,0x20200,0x0,0x88828108,0x11000040,0x200000,0x84400001,0x28000000,0x1000200,0x12260040,0x48401801,0x2000000,0x10002000,0x1220000]
theorem p28v8_0 : ((p28v8[0]!) &&& 0x416e0000) = 0x1000000 := by decide +kernel
#print axioms p28v8_0
theorem p28v8_1 : ((p28v8[3]!) &&& 0x416e0000) = 0x200000 := by decide +kernel
#print axioms p28v8_1
theorem p28v8_2 : ((p28v8[16]!) &&& 0x416e0000) = 0x40000 := by decide +kernel
#print axioms p28v8_2
theorem p28v8_3 : ((p28v8[9]!) &&& 0x416e0000) = 0x80000 := by decide +kernel
#print axioms p28v8_3
theorem p28v8_4 : ((p28v8[11]!) &&& 0x416e0000) = 0x20000 := by decide +kernel
#print axioms p28v8_4
theorem p28v8_5 : ((p28v8[13]!) &&& 0x416e0000) = 0x40000000 := by decide +kernel
#print axioms p28v8_5
theorem p28v8_6 : ((p28v8[6]! ^^^ p28v8[16]!) &&& 0x416e0000) = 0x400000 := by decide +kernel
#print axioms p28v8_6
def p28v9 : List Nat := [0x10100000,0x0,0x0,0x2020000,0x0,0x42110000,0x98200000,0x0,0x21210000,0x5020000,0x40000,0x0,0x0,0x10800000,0xa0100000,0x21210000,0x2108120,0x10200208,0x19200400,0x26800000,0x40014021,0x80068140,0x81000000,0x40082000,0x10448300,0x60090028,0x40080200,0x10040040,0x9062041,0x208c100,0x6900020,0x604040]
theorem p28v9_0 : ((p28v9[0]!) &&& 0x5370000) = 0x100000 := by decide +kernel
#print axioms p28v9_0
theorem p28v9_1 : ((p28v9[3]!) &&& 0x5370000) = 0x20000 := by decide +kernel
#print axioms p28v9_1
theorem p28v9_2 : ((p28v9[0]! ^^^ p28v9[5]!) &&& 0x5370000) = 0x10000 := by decide +kernel
#print axioms p28v9_2
theorem p28v9_3 : ((p28v9[6]!) &&& 0x5370000) = 0x200000 := by decide +kernel
#print axioms p28v9_3
theorem p28v9_4 : ((p28v9[0]! ^^^ p28v9[5]! ^^^ p28v9[6]! ^^^ p28v9[8]!) &&& 0x5370000) = 0x1000000 := by decide +kernel
#print axioms p28v9_4
theorem p28v9_5 : ((p28v9[0]! ^^^ p28v9[3]! ^^^ p28v9[5]! ^^^ p28v9[6]! ^^^ p28v9[8]! ^^^ p28v9[9]!) &&& 0x5370000) = 0x4000000 := by decide +kernel
#print axioms p28v9_5
theorem p28v9_6 : ((p28v9[10]!) &&& 0x5370000) = 0x40000 := by decide +kernel
#print axioms p28v9_6
def p28v10 : List Nat := [0x10010000,0x0,0x0,0x20020000,0x0,0x24110000,0x91400000,0x0,0x1200000,0x5000000,0x8010000,0x2100000,0x2100000,0x10a00000,0x500000,0x1200000,0x20000421,0x11480008,0x19200000,0x6020000,0x62405820,0x9884a100,0x80124040,0x42202000,0x4068340,0x981800,0x21080220,0x240400,0x40262041,0x84110028,0x10900000,0x20600040]
theorem p28v10_0 : ((p28v10[0]!) &&& 0x9730000) = 0x10000 := by decide +kernel
#print axioms p28v10_0
theorem p28v10_1 : ((p28v10[3]!) &&& 0x9730000) = 0x20000 := by decide +kernel
#print axioms p28v10_1
theorem p28v10_2 : ((p28v10[0]! ^^^ p28v10[5]!) &&& 0x9730000) = 0x100000 := by decide +kernel
#print axioms p28v10_2
theorem p28v10_3 : ((p28v10[6]! ^^^ p28v10[9]!) &&& 0x9730000) = 0x400000 := by decide +kernel
#print axioms p28v10_3
theorem p28v10_4 : ((p28v10[8]! ^^^ p28v10[9]!) &&& 0x9730000) = 0x200000 := by decide +kernel
#print axioms p28v10_4
theorem p28v10_5 : ((p28v10[9]!) &&& 0x9730000) = 0x1000000 := by decide +kernel
#print axioms p28v10_5
theorem p28v10_6 : ((p28v10[0]! ^^^ p28v10[10]!) &&& 0x9730000) = 0x8000000 := by decide +kernel
#print axioms p28v10_6
def p28v11 : List Nat := [0x11110000,0x0,0x0,0x22200000,0x0,0x66000000,0x1240000,0x0,0x20210000,0x40a0000,0x8050000,0x12120000,0x12120000,0x40200000,0xa0400000,0x20210000,0x22148501,0x89401a00,0x8010440,0x20800200,0x22411801,0x9000a148,0x10124000,0x2080000,0x90020041,0x48911828,0x60000220,0x2060400,0x1601801,0x8419c128,0x6002020,0x21224000]
theorem p28v11_0 : ((p28v11[3]! ^^^ p28v11[5]! ^^^ p28v11[8]!) &&& 0x3370000) = 0x10000 := by decide +kernel
#print axioms p28v11_0
theorem p28v11_1 : ((p28v11[3]! ^^^ p28v11[5]!) &&& 0x3370000) = 0x200000 := by decide +kernel
#print axioms p28v11_1
theorem p28v11_2 : ((p28v11[5]!) &&& 0x3370000) = 0x2000000 := by decide +kernel
#print axioms p28v11_2
theorem p28v11_3 : ((p28v11[3]! ^^^ p28v11[5]! ^^^ p28v11[8]! ^^^ p28v11[10]!) &&& 0x3370000) = 0x40000 := by decide +kernel
#print axioms p28v11_3
theorem p28v11_4 : ((p28v11[0]! ^^^ p28v11[3]! ^^^ p28v11[5]! ^^^ p28v11[6]! ^^^ p28v11[10]!) &&& 0x3370000) = 0x100000 := by decide +kernel
#print axioms p28v11_4
theorem p28v11_5 : ((p28v11[9]!) &&& 0x3370000) = 0x20000 := by decide +kernel
#print axioms p28v11_5
theorem p28v11_6 : ((p28v11[6]! ^^^ p28v11[8]! ^^^ p28v11[10]!) &&& 0x3370000) = 0x1000000 := by decide +kernel
#print axioms p28v11_6
def p28v12 : List Nat := [0x11100000,0x0,0x0,0x22200000,0x0,0x4880000,0x91220000,0x0,0x20210000,0x4080000,0xa050000,0x10120000,0x10120000,0x40000000,0xa0100000,0x20210000,0x64148500,0x10681840,0x19610400,0x4020220,0x46415801,0x1068148,0x160000,0x22000020,0x14240041,0x68900408,0x21190220,0x82040400,0x1061841,0x8681c108,0x2112000,0x28004040]
theorem p28v12_0 : ((p28v12[0]!) &&& 0xbf0000) = 0x100000 := by decide +kernel
#print axioms p28v12_0
theorem p28v12_1 : ((p28v12[3]!) &&& 0xbf0000) = 0x200000 := by decide +kernel
#print axioms p28v12_1
theorem p28v12_2 : ((p28v12[9]!) &&& 0xbf0000) = 0x80000 := by decide +kernel
#print axioms p28v12_2
theorem p28v12_3 : ((p28v12[3]! ^^^ p28v12[6]!) &&& 0xbf0000) = 0x20000 := by decide +kernel
#print axioms p28v12_3
theorem p28v12_4 : ((p28v12[3]! ^^^ p28v12[8]!) &&& 0xbf0000) = 0x10000 := by decide +kernel
#print axioms p28v12_4
theorem p28v12_5 : ((p28v12[5]! ^^^ p28v12[9]!) &&& 0xbf0000) = 0x800000 := by decide +kernel
#print axioms p28v12_5
theorem p28v12_6 : ((p28v12[3]! ^^^ p28v12[8]! ^^^ p28v12[10]!) &&& 0xbf0000) = 0x40000 := by decide +kernel
#print axioms p28v12_6
def p28v13 : List Nat := [0x10000000,0x0,0x0,0x20020000,0x0,0x46990000,0x1460000,0x0,0x1200000,0x5020000,0xa010000,0x100000,0x100000,0x10800000,0x0,0x1200000,0x66000420,0x88600248,0x8400040,0x22800020,0x6401820,0x9828100,0x90160040,0x62282020,0x80208340,0x20990420,0x60110220,0x80260400,0x40402001,0x86890008,0x14810020,0x29420000]
theorem p28v13_0 : ((p28v13[0]!) &&& 0x112f0000) = 0x10000000 := by decide +kernel
#print axioms p28v13_0
theorem p28v13_1 : ((p28v13[3]!) &&& 0x112f0000) = 0x20000 := by decide +kernel
#print axioms p28v13_1
theorem p28v13_2 : ((p28v13[10]!) &&& 0x112f0000) = 0x10000 := by decide +kernel
#print axioms p28v13_2
theorem p28v13_3 : ((p28v13[6]! ^^^ p28v13[9]!) &&& 0x112f0000) = 0x40000 := by decide +kernel
#print axioms p28v13_3
theorem p28v13_4 : ((p28v13[3]! ^^^ p28v13[8]! ^^^ p28v13[9]!) &&& 0x112f0000) = 0x200000 := by decide +kernel
#print axioms p28v13_4
theorem p28v13_5 : ((p28v13[3]! ^^^ p28v13[9]!) &&& 0x112f0000) = 0x1000000 := by decide +kernel
#print axioms p28v13_5
theorem p28v13_6 : ((p28v13[5]! ^^^ p28v13[10]!) &&& 0x112f0000) = 0x80000 := by decide +kernel
#print axioms p28v13_6
def p28v14 : List Nat := [0x10110000,0x0,0x0,0x2020000,0x0,0x20990000,0x8260000,0x0,0x21210000,0x5000000,0x2040000,0x2000000,0x2000000,0x10a00000,0xa0400000,0x21210000,0x44108121,0x89080048,0x8400440,0x2020020,0x24010021,0x1100a140,0x91044000,0x60002020,0x94628300,0x40081c08,0x1110200,0x90060040,0x9602001,0x90c120,0x2810000,0x9424000]
theorem p28v14_0 : ((p28v14[3]! ^^^ p28v14[6]! ^^^ p28v14[8]! ^^^ p28v14[9]! ^^^ p28v14[10]!) &&& 0x13f0000) = 0x10000 := by decide +kernel
#print axioms p28v14_0
theorem p28v14_1 : ((p28v14[3]!) &&& 0x13f0000) = 0x20000 := by decide +kernel
#print axioms p28v14_1
theorem p28v14_2 : ((p28v14[0]! ^^^ p28v14[5]!) &&& 0x13f0000) = 0x80000 := by decide +kernel
#print axioms p28v14_2
theorem p28v14_3 : ((p28v14[10]!) &&& 0x13f0000) = 0x40000 := by decide +kernel
#print axioms p28v14_3
theorem p28v14_4 : ((p28v14[0]! ^^^ p28v14[3]! ^^^ p28v14[6]! ^^^ p28v14[8]! ^^^ p28v14[9]! ^^^ p28v14[10]!) &&& 0x13f0000) = 0x100000 := by decide +kernel
#print axioms p28v14_4
theorem p28v14_5 : ((p28v14[9]!) &&& 0x13f0000) = 0x1000000 := by decide +kernel
#print axioms p28v14_5
theorem p28v14_6 : ((p28v14[3]! ^^^ p28v14[6]! ^^^ p28v14[10]!) &&& 0x13f0000) = 0x200000 := by decide +kernel
#print axioms p28v14_6
def p28v15 : List Nat := [0x11010000,0x0,0x0,0x200000,0x0,0x62880000,0x98420000,0x0,0x200000,0x40a0000,0x2000000,0x12020000,0x12020000,0x40200000,0x500000,0x200000,0x46040001,0x11001a40,0x19610000,0x24800220,0x64004000,0x1984a108,0x1044040,0x20280020,0x660001,0x8011c20,0x40190200,0x92240040,0x48261841,0x980020,0x14112020,0x8000040]
theorem p28v15_0 : ((p28v15[0]!) &&& 0x2eb0000) = 0x10000 := by decide +kernel
#print axioms p28v15_0
theorem p28v15_1 : ((p28v15[3]!) &&& 0x2eb0000) = 0x200000 := by decide +kernel
#print axioms p28v15_1
theorem p28v15_2 : ((p28v15[9]! ^^^ p28v15[10]! ^^^ p28v15[11]!) &&& 0x2eb0000) = 0x80000 := by decide +kernel
#print axioms p28v15_2
theorem p28v15_3 : ((p28v15[10]! ^^^ p28v15[11]!) &&& 0x2eb0000) = 0x20000 := by decide +kernel
#print axioms p28v15_3
theorem p28v15_4 : ((p28v15[6]! ^^^ p28v15[10]! ^^^ p28v15[11]!) &&& 0x2eb0000) = 0x400000 := by decide +kernel
#print axioms p28v15_4
theorem p28v15_5 : ((p28v15[10]!) &&& 0x2eb0000) = 0x2000000 := by decide +kernel
#print axioms p28v15_5
theorem p28v15_6 : ((p28v15[5]! ^^^ p28v15[9]! ^^^ p28v15[11]!) &&& 0x2eb0000) = 0x800000 := by decide +kernel
#print axioms p28v15_6
def p29v1 : List Nat := [0x0,0x0,0x0,0x490000,0x0,0x4200000,0x9000000,0x0,0x0,0x40000,0x0,0x0,0x0,0x200000,0x8000000,0x0,0x1040008,0x1100000,0x2e10200,0x8200008,0x8020000,0x20c2020,0x40008,0x4040000,0x8030040,0x8240000,0x800020,0x3184040]
theorem p29v1_0 : ((p29v1[3]!) &&& 0x10000) = 0x10000 := by decide +kernel
#print axioms p29v1_0
def p190v1 : List Nat := [0x11000,0x66200,0x882200,0x28000,0x28000,0x882200,0x66200,0x11000,0x81070000,0x24d90066,0x1d2000,0x18260000,0x5a7c0081,0x5aa00466,0xa5580042,0x70018,0x42808781,0xc300895a,0x3c009d42,0x105624,0x18085600,0x18003800,0x5200,0x81012224,0x824100,0x33000,0x44200,0x343800,0x343800,0x44200,0x33000,0x824100]
theorem p190v1_0 : ((p190v1[0]! ^^^ p190v1[8]!) &&& 0x1f202) = 0x1000 := by decide +kernel
#print axioms p190v1_0
theorem p190v1_1 : ((p190v1[2]! ^^^ p190v1[8]! ^^^ p190v1[10]!) &&& 0x1f202) = 0x200 := by decide +kernel
#print axioms p190v1_1
theorem p190v1_2 : ((p190v1[1]! ^^^ p190v1[2]!) &&& 0x1f202) = 0x4000 := by decide +kernel
#print axioms p190v1_2
theorem p190v1_3 : ((p190v1[3]!) &&& 0x1f202) = 0x8000 := by decide +kernel
#print axioms p190v1_3
theorem p190v1_4 : ((p190v1[8]!) &&& 0x1f202) = 0x10000 := by decide +kernel
#print axioms p190v1_4
theorem p190v1_5 : ((p190v1[8]! ^^^ p190v1[9]!) &&& 0x1f202) = 0x2 := by decide +kernel
#print axioms p190v1_5
theorem p190v1_6 : ((p190v1[8]! ^^^ p190v1[10]!) &&& 0x1f202) = 0x2000 := by decide +kernel
#print axioms p190v1_6
def p190v2 : List Nat := [0x101100,0x222200,0x982600,0x669900,0x669900,0x982600,0x222200,0x101100,0x24878099,0xa5494066,0x202024,0x160018,0x42680099,0x42850466,0x130200,0x600118,0x81806300,0x4240495a,0x202918,0x101224,0x240848a5,0x2404945a,0x29218,0x12124,0x10200,0x23000,0x300300,0x0,0x0,0x300300,0x23000,0x10200]
theorem p190v2_0 : ((p190v2[0]!) &&& 0xf07) = 0x100 := by decide +kernel
#print axioms p190v2_0
theorem p190v2_1 : ((p190v2[1]!) &&& 0xf07) = 0x200 := by decide +kernel
#print axioms p190v2_1
theorem p190v2_2 : ((p190v2[1]! ^^^ p190v2[2]!) &&& 0xf07) = 0x400 := by decide +kernel
#print axioms p190v2_2
theorem p190v2_3 : ((p190v2[0]! ^^^ p190v2[3]!) &&& 0xf07) = 0x800 := by decide +kernel
#print axioms p190v2_3
theorem p190v2_4 : ((p190v2[8]!) &&& 0xf07) = 0x1 := by decide +kernel
#print axioms p190v2_4
theorem p190v2_5 : ((p190v2[9]! ^^^ p190v2[10]!) &&& 0xf07) = 0x2 := by decide +kernel
#print axioms p190v2_5
theorem p190v2_6 : ((p190v2[10]!) &&& 0xf07) = 0x4 := by decide +kernel
#print axioms p190v2_6
def p190v3 : List Nat := [0x110100,0x244000,0x100400,0x641900,0x641900,0x100400,0x244000,0x110100,0xa5808099,0x81904000,0x3d0024,0x18300018,0x18140018,0x18250000,0xa54b0242,0x670100,0xc300e481,0x8140c000,0x3c20b45a,0x4400,0x3c001ea5,0x3c04ac5a,0x2c018,0x81000300,0x834300,0x10000,0x344100,0x343800,0x343800,0x344100,0x10000,0x834300]
theorem p190v3_0 : ((p190v3[0]!) &&& 0x44d05) = 0x100 := by decide +kernel
#print axioms p190v3_0
theorem p190v3_1 : ((p190v3[9]!) &&& 0x44d05) = 0x4000 := by decide +kernel
#print axioms p190v3_1
theorem p190v3_2 : ((p190v3[2]!) &&& 0x44d05) = 0x400 := by decide +kernel
#print axioms p190v3_2
theorem p190v3_3 : ((p190v3[0]! ^^^ p190v3[1]! ^^^ p190v3[3]! ^^^ p190v3[9]!) &&& 0x44d05) = 0x800 := by decide +kernel
#print axioms p190v3_3
theorem p190v3_4 : ((p190v3[8]!) &&& 0x44d05) = 0x1 := by decide +kernel
#print axioms p190v3_4
theorem p190v3_5 : ((p190v3[1]! ^^^ p190v3[9]!) &&& 0x44d05) = 0x40000 := by decide +kernel
#print axioms p190v3_5
theorem p190v3_6 : ((p190v3[1]! ^^^ p190v3[9]! ^^^ p190v3[10]!) &&& 0x44d05) = 0x4 := by decide +kernel
#print axioms p190v3_6
def p190v4 : List Nat := [0x110900,0x220600,0x814200,0x428100,0x428100,0x814200,0x220600,0x110900,0x24848099,0x24494066,0x5a942042,0x5a6c1081,0x18360800,0x18290400,0x920224,0x210118,0x4200a2a5,0x4200505a,0x18001d00,0x18002a00,0x3c005481,0x3c00b842,0xa18,0x4524,0x0,0x30c00,0x300300,0x3c3c00,0x3c3c00,0x300300,0x30c00,0x0]
theorem p190v4_0 : ((p190v4[3]!) &&& 0xf07) = 0x100 := by decide +kernel
#print axioms p190v4_0
theorem p190v4_1 : ((p190v4[2]!) &&& 0xf07) = 0x200 := by decide +kernel
#print axioms p190v4_1
theorem p190v4_2 : ((p190v4[1]! ^^^ p190v4[2]!) &&& 0xf07) = 0x400 := by decide +kernel
#print axioms p190v4_2
theorem p190v4_3 : ((p190v4[0]! ^^^ p190v4[3]!) &&& 0xf07) = 0x800 := by decide +kernel
#print axioms p190v4_3
theorem p190v4_4 : ((p190v4[8]!) &&& 0xf07) = 0x1 := by decide +kernel
#print axioms p190v4_4
theorem p190v4_5 : ((p190v4[10]!) &&& 0xf07) = 0x2 := by decide +kernel
#print axioms p190v4_5
theorem p190v4_6 : ((p190v4[9]! ^^^ p190v4[10]!) &&& 0xf07) = 0x4 := by decide +kernel
#print axioms p190v4_6
def p190v5 : List Nat := [0x101900,0x246400,0x96000,0x400100,0x400100,0x96000,0x246400,0x101900,0xa5838099,0x904000,0x5a890042,0x424a1081,0x424a0881,0x42890066,0xa5ca0266,0x260100,0x802524,0x8100d900,0x24008042,0x18107c24,0x24080281,0x24008042,0x5818,0x81016700,0x824100,0x3c00,0x344100,0x80400,0x80400,0x344100,0x3c00,0x824100]
theorem p190v5_0 : ((p190v5[3]!) &&& 0x6d03) = 0x100 := by decide +kernel
#print axioms p190v5_0
theorem p190v5_1 : ((p190v5[1]! ^^^ p190v5[2]!) &&& 0x6d03) = 0x400 := by decide +kernel
#print axioms p190v5_1
theorem p190v5_2 : ((p190v5[2]! ^^^ p190v5[9]!) &&& 0x6d03) = 0x2000 := by decide +kernel
#print axioms p190v5_2
theorem p190v5_3 : ((p190v5[0]! ^^^ p190v5[3]!) &&& 0x6d03) = 0x800 := by decide +kernel
#print axioms p190v5_3
theorem p190v5_4 : ((p190v5[8]!) &&& 0x6d03) = 0x1 := by decide +kernel
#print axioms p190v5_4
theorem p190v5_5 : ((p190v5[9]!) &&& 0x6d03) = 0x4000 := by decide +kernel
#print axioms p190v5_5
theorem p190v5_6 : ((p190v5[10]!) &&& 0x6d03) = 0x2 := by decide +kernel
#print axioms p190v5_6
def p190v6 : List Nat := [0x11800,0x2400,0x196400,0x241800,0x241800,0x196400,0x2400,0x11800,0x30000,0x81000000,0x5ab40066,0x5a7a1099,0x5a5e0899,0x5aac0066,0x810024,0x410000,0xc380c1a5,0x401900,0x18203418,0x18103824,0x18081c24,0x18042c18,0x29800,0x16400,0x10200,0x13c00,0x0,0x3c3c00,0x3c3c00,0x0,0x13c00,0x10200]
theorem p190v6_0 : ((p190v6[3]!) &&& 0x1034c02) = 0x800 := by decide +kernel
#print axioms p190v6_0
theorem p190v6_1 : ((p190v6[1]!) &&& 0x1034c02) = 0x400 := by decide +kernel
#print axioms p190v6_1
theorem p190v6_2 : ((p190v6[0]! ^^^ p190v6[1]! ^^^ p190v6[2]! ^^^ p190v6[3]!) &&& 0x1034c02) = 0x4000 := by decide +kernel
#print axioms p190v6_2
theorem p190v6_3 : ((p190v6[0]! ^^^ p190v6[3]!) &&& 0x1034c02) = 0x10000 := by decide +kernel
#print axioms p190v6_3
theorem p190v6_4 : ((p190v6[0]! ^^^ p190v6[3]! ^^^ p190v6[8]!) &&& 0x1034c02) = 0x20000 := by decide +kernel
#print axioms p190v6_4
theorem p190v6_5 : ((p190v6[9]!) &&& 0x1034c02) = 0x1000000 := by decide +kernel
#print axioms p190v6_5
theorem p190v6_6 : ((p190v6[10]!) &&& 0x1034c02) = 0x2 := by decide +kernel
#print axioms p190v6_6
def p190v7 : List Nat := [0x800,0x64600,0x914600,0x269800,0x269800,0x914600,0x64600,0x800,0x81040000,0xa5d90066,0x5aa92066,0x425c1099,0x220818,0xc0400,0xa5d90066,0x460018,0x81004624,0xc340905a,0x2420a95a,0x18006e00,0x4a24,0x41418,0x2ca00,0x81004624,0x834300,0x20c00,0x44200,0x80400,0x80400,0x44200,0x20c00,0x834300]
theorem p190v7_0 : ((p190v7[0]!) &&& 0x53a02) = 0x800 := by decide +kernel
#print axioms p190v7_0
theorem p190v7_1 : ((p190v7[1]! ^^^ p190v7[8]!) &&& 0x53a02) = 0x200 := by decide +kernel
#print axioms p190v7_1
theorem p190v7_2 : ((p190v7[1]! ^^^ p190v7[2]! ^^^ p190v7[8]!) &&& 0x53a02) = 0x10000 := by decide +kernel
#print axioms p190v7_2
theorem p190v7_3 : ((p190v7[0]! ^^^ p190v7[3]! ^^^ p190v7[8]!) &&& 0x53a02) = 0x1000 := by decide +kernel
#print axioms p190v7_3
theorem p190v7_4 : ((p190v7[8]!) &&& 0x53a02) = 0x40000 := by decide +kernel
#print axioms p190v7_4
theorem p190v7_5 : ((p190v7[1]! ^^^ p190v7[2]! ^^^ p190v7[8]! ^^^ p190v7[9]!) &&& 0x53a02) = 0x2 := by decide +kernel
#print axioms p190v7_5
theorem p190v7_6 : ((p190v7[9]! ^^^ p190v7[10]!) &&& 0x53a02) = 0x2000 := by decide +kernel
#print axioms p190v7_6
def p190v8 : List Nat := [0x910000,0x622200,0x196400,0x628900,0x628900,0x196400,0x622200,0x910000,0x81e30018,0x24094042,0xa90024,0x521018,0x18760800,0x42140066,0x81530224,0x81e30018,0x4280c7a5,0xc340d95a,0x203000,0x100624,0x240878a5,0x3c04955a,0xc302d95a,0xc3018581,0xc2c100,0xc32000,0x300200,0x201000,0x201000,0x300200,0xc32000,0xc2c100]
theorem p190v8_0 : ((p190v8[0]!) &&& 0x1070e) = 0x10000 := by decide +kernel
#print axioms p190v8_0
theorem p190v8_1 : ((p190v8[1]!) &&& 0x1070e) = 0x200 := by decide +kernel
#print axioms p190v8_1
theorem p190v8_2 : ((p190v8[0]! ^^^ p190v8[2]!) &&& 0x1070e) = 0x400 := by decide +kernel
#print axioms p190v8_2
theorem p190v8_3 : ((p190v8[3]!) &&& 0x1070e) = 0x100 := by decide +kernel
#print axioms p190v8_3
theorem p190v8_4 : ((p190v8[0]! ^^^ p190v8[8]!) &&& 0x1070e) = 0x8 := by decide +kernel
#print axioms p190v8_4
theorem p190v8_5 : ((p190v8[0]! ^^^ p190v8[9]!) &&& 0x1070e) = 0x2 := by decide +kernel
#print axioms p190v8_5
theorem p190v8_6 : ((p190v8[0]! ^^^ p190v8[10]!) &&& 0x1070e) = 0x4 := by decide +kernel
#print axioms p190v8_6
def p190v9 : List Nat := [0x901000,0x644000,0x914600,0x600900,0x600900,0x914600,0x644000,0x901000,0xe40018,0xd04024,0xb42024,0x18741018,0x420a0881,0x18b40400,0x240b0266,0x81e40000,0x4024,0x405000,0x3c20ad42,0x5000,0x3c002ea5,0x2404ad5a,0xc3028b5a,0x4200a7a5,0x408000,0xc01000,0x344000,0x142800,0x142800,0x344000,0xc01000,0x408000]
theorem p190v9_0 : ((p190v9[0]!) &&& 0x730c) = 0x1000 := by decide +kernel
#print axioms p190v9_0
theorem p190v9_1 : ((p190v9[1]!) &&& 0x730c) = 0x4000 := by decide +kernel
#print axioms p190v9_1
theorem p190v9_2 : ((p190v9[1]! ^^^ p190v9[2]!) &&& 0x730c) = 0x200 := by decide +kernel
#print axioms p190v9_2
theorem p190v9_3 : ((p190v9[3]!) &&& 0x730c) = 0x100 := by decide +kernel
#print axioms p190v9_3
theorem p190v9_4 : ((p190v9[8]!) &&& 0x730c) = 0x8 := by decide +kernel
#print axioms p190v9_4
theorem p190v9_5 : ((p190v9[1]! ^^^ p190v9[9]!) &&& 0x730c) = 0x4 := by decide +kernel
#print axioms p190v9_5
theorem p190v9_6 : ((p190v9[1]! ^^^ p190v9[9]! ^^^ p190v9[10]!) &&& 0x730c) = 0x2000 := by decide +kernel
#print axioms p190v9_6
def p190v10 : List Nat := [0x811100,0x400000,0x814200,0x41000,0x41000,0x814200,0x400000,0x811100,0xa5648081,0x81400024,0x892000,0x441000,0x5a1e0899,0x910400,0x81400024,0x81830100,0xc300a4a5,0x81009000,0x1918,0x1400,0x3000,0x18000100,0xc3004b42,0xc300a4a5,0xc3c300,0xc11000,0x100,0x201000,0x201000,0x100,0xc11000,0xc3c300]
theorem p190v10_0 : ((p190v10[0]! ^^^ p190v10[3]!) &&& 0x403305) = 0x100 := by decide +kernel
#print axioms p190v10_0
theorem p190v10_1 : ((p190v10[1]!) &&& 0x403305) = 0x400000 := by decide +kernel
#print axioms p190v10_1
theorem p190v10_2 : ((p190v10[2]!) &&& 0x403305) = 0x200 := by decide +kernel
#print axioms p190v10_2
theorem p190v10_3 : ((p190v10[3]!) &&& 0x403305) = 0x1000 := by decide +kernel
#print axioms p190v10_3
theorem p190v10_4 : ((p190v10[1]! ^^^ p190v10[8]!) &&& 0x403305) = 0x1 := by decide +kernel
#print axioms p190v10_4
theorem p190v10_5 : ((p190v10[1]! ^^^ p190v10[9]!) &&& 0x403305) = 0x4 := by decide +kernel
#print axioms p190v10_5
theorem p190v10_6 : ((p190v10[10]!) &&& 0x403305) = 0x2000 := by decide +kernel
#print axioms p190v10_6
def p190v11 : List Nat := [0x800100,0x466200,0x96000,0x69000,0x69000,0x96000,0x466200,0x800100,0x24638081,0xa5990042,0x940000,0x18621000,0x620818,0x5a310066,0x24180066,0x81840118,0x81802324,0x4200195a,0x3c00845a,0x104224,0x18086600,0x3900,0xc3001942,0x42018681,0x418200,0xc22000,0x44300,0x142800,0x142800,0x44300,0xc22000,0x418200]
theorem p190v11_0 : ((p190v11[0]!) &&& 0x43303) = 0x100 := by decide +kernel
#print axioms p190v11_0
theorem p190v11_1 : ((p190v11[1]! ^^^ p190v11[2]! ^^^ p190v11[10]!) &&& 0x43303) = 0x200 := by decide +kernel
#print axioms p190v11_1
theorem p190v11_2 : ((p190v11[2]!) &&& 0x43303) = 0x2000 := by decide +kernel
#print axioms p190v11_2
theorem p190v11_3 : ((p190v11[3]! ^^^ p190v11[10]!) &&& 0x43303) = 0x1000 := by decide +kernel
#print axioms p190v11_3
theorem p190v11_4 : ((p190v11[8]!) &&& 0x43303) = 0x1 := by decide +kernel
#print axioms p190v11_4
theorem p190v11_5 : ((p190v11[9]!) &&& 0x43303) = 0x2 := by decide +kernel
#print axioms p190v11_5
theorem p190v11_6 : ((p190v11[10]!) &&& 0x43303) = 0x40000 := by decide +kernel
#print axioms p190v11_6
def p190v12 : List Nat := [0x800900,0x402400,0x982600,0x200800,0x200800,0x982600,0x402400,0x800900,0xa5678081,0x400024,0x5a3d2066,0x5a3e0099,0x400000,0x5a3d0466,0x81c10000,0x81c20100,0x806500,0x81408900,0x18202d00,0x18102c24,0x18082c24,0x42d18,0xc302d342,0xc301c0a5,0xc2c100,0xc02c00,0x100,0x1c2c00,0x1c2c00,0x100,0xc02c00,0xc2c100]
theorem p190v12_0 : ((p190v12[0]! ^^^ p190v12[3]!) &&& 0xf07) = 0x100 := by decide +kernel
#print axioms p190v12_0
theorem p190v12_1 : ((p190v12[1]!) &&& 0xf07) = 0x400 := by decide +kernel
#print axioms p190v12_1
theorem p190v12_2 : ((p190v12[1]! ^^^ p190v12[2]!) &&& 0xf07) = 0x200 := by decide +kernel
#print axioms p190v12_2
theorem p190v12_3 : ((p190v12[3]!) &&& 0xf07) = 0x800 := by decide +kernel
#print axioms p190v12_3
theorem p190v12_4 : ((p190v12[8]!) &&& 0xf07) = 0x1 := by decide +kernel
#print axioms p190v12_4
theorem p190v12_5 : ((p190v12[9]!) &&& 0xf07) = 0x4 := by decide +kernel
#print axioms p190v12_5
theorem p190v12_6 : ((p190v12[9]! ^^^ p190v12[10]!) &&& 0xf07) = 0x2 := by decide +kernel
#print axioms p190v12_6
def p190v13 : List Nat := [0x811900,0x464600,0x100400,0x228800,0x228800,0x100400,0x464600,0x811900,0x24608081,0x24990042,0x5a200066,0x42180099,0x5a3c0081,0x9d0000,0x24990042,0x81c50118,0x4200e281,0x4240005a,0x2420b042,0x18007a00,0x7a24,0x18041518,0xc3028142,0x4200e281,0x408000,0xc31c00,0x44300,0x281400,0x281400,0x44300,0xc31c00,0x408000]
theorem p190v13_0 : ((p190v13[0]! ^^^ p190v13[3]!) &&& 0xf07) = 0x100 := by decide +kernel
#print axioms p190v13_0
theorem p190v13_1 : ((p190v13[1]! ^^^ p190v13[2]!) &&& 0xf07) = 0x200 := by decide +kernel
#print axioms p190v13_1
theorem p190v13_2 : ((p190v13[2]!) &&& 0xf07) = 0x400 := by decide +kernel
#print axioms p190v13_2
theorem p190v13_3 : ((p190v13[3]!) &&& 0xf07) = 0x800 := by decide +kernel
#print axioms p190v13_3
theorem p190v13_4 : ((p190v13[8]!) &&& 0xf07) = 0x1 := by decide +kernel
#print axioms p190v13_4
theorem p190v13_5 : ((p190v13[9]!) &&& 0xf07) = 0x2 := by decide +kernel
#print axioms p190v13_5
theorem p190v13_6 : ((p190v13[9]! ^^^ p190v13[10]!) &&& 0xf07) = 0x4 := by decide +kernel
#print axioms p190v13_6
def p190v14 : List Nat := [0x901800,0x620600,0x0,0x469100,0x469100,0x0,0x620600,0x901800,0x81e00018,0xa5094042,0x5a1d0042,0x5a280081,0x42280099,0x18b80000,0x81d20200,0x81a20018,0x81000600,0xc300c05a,0x18000418,0x18003e00,0x3c006481,0x2400b942,0xc300415a,0xc300e181,0xc3c300,0xc21c00,0x300200,0x1c2c00,0x1c2c00,0x300200,0xc21c00,0xc3c300]
theorem p190v14_0 : ((p190v14[0]!) &&& 0x4b0b) = 0x800 := by decide +kernel
#print axioms p190v14_0
theorem p190v14_1 : ((p190v14[1]!) &&& 0x4b0b) = 0x200 := by decide +kernel
#print axioms p190v14_1
theorem p190v14_2 : ((p190v14[3]!) &&& 0x4b0b) = 0x100 := by decide +kernel
#print axioms p190v14_2
theorem p190v14_3 : ((p190v14[8]!) &&& 0x4b0b) = 0x8 := by decide +kernel
#print axioms p190v14_3
theorem p190v14_4 : ((p190v14[10]!) &&& 0x4b0b) = 0x2 := by decide +kernel
#print axioms p190v14_4
theorem p190v14_5 : ((p190v14[9]! ^^^ p190v14[10]!) &&& 0x4b0b) = 0x4000 := by decide +kernel
#print axioms p190v14_5
theorem p190v14_6 : ((p190v14[11]!) &&& 0x4b0b) = 0x1 := by decide +kernel
#print axioms p190v14_6
def p190v15 : List Nat := [0x910800,0x646400,0x882200,0x441100,0x441100,0x882200,0x646400,0x910800,0xe70018,0x81d04024,0x5a002042,0x420e0081,0x18540018,0x42180466,0x248a0242,0x81a50000,0xc3808181,0x4900,0x2400995a,0x18106824,0x24083281,0x3c008142,0xc300135a,0x4201c3a5,0x418200,0xc12c00,0x344000,0x281400,0x281400,0x344000,0xc12c00,0x418200]
theorem p190v15_0 : ((p190v15[0]!) &&& 0xf0e) = 0x800 := by decide +kernel
#print axioms p190v15_0
theorem p190v15_1 : ((p190v15[1]!) &&& 0xf0e) = 0x400 := by decide +kernel
#print axioms p190v15_1
theorem p190v15_2 : ((p190v15[2]!) &&& 0xf0e) = 0x200 := by decide +kernel
#print axioms p190v15_2
theorem p190v15_3 : ((p190v15[3]!) &&& 0xf0e) = 0x100 := by decide +kernel
#print axioms p190v15_3
theorem p190v15_4 : ((p190v15[8]!) &&& 0xf0e) = 0x8 := by decide +kernel
#print axioms p190v15_4
theorem p190v15_5 : ((p190v15[9]!) &&& 0xf0e) = 0x4 := by decide +kernel
#print axioms p190v15_5
theorem p190v15_6 : ((p190v15[10]!) &&& 0xf0e) = 0x2 := by decide +kernel
#print axioms p190v15_6
def p950v1 : List Nat := [0x81090000,0x80020000,0x0,0x0,0x20000,0x800000,0x10020000,0x80000000,0x81210000,0x80020000,0x0,0x20000,0x20000,0x800000,0x4420000,0x80000000,0x8800101,0x14005a52,0x0,0x1000001,0x40000000,0x100,0x14004000,0x20012020,0x80101,0x0,0x424000,0x10000,0x420040,0x800000,0x100000,0x8383]
theorem p950v1_0 : ((p950v1[1]! ^^^ p950v1[4]! ^^^ p950v1[8]!) &&& 0x90cb0000) = 0x10000 := by decide +kernel
#print axioms p950v1_0
theorem p950v1_1 : ((p950v1[4]!) &&& 0x90cb0000) = 0x20000 := by decide +kernel
#print axioms p950v1_1
theorem p950v1_2 : ((p950v1[1]! ^^^ p950v1[4]!) &&& 0x90cb0000) = 0x80000000 := by decide +kernel
#print axioms p950v1_2
theorem p950v1_3 : ((p950v1[5]!) &&& 0x90cb0000) = 0x800000 := by decide +kernel
#print axioms p950v1_3
theorem p950v1_4 : ((p950v1[4]! ^^^ p950v1[6]!) &&& 0x90cb0000) = 0x10000000 := by decide +kernel
#print axioms p950v1_4
theorem p950v1_5 : ((p950v1[0]! ^^^ p950v1[8]!) &&& 0x90cb0000) = 0x80000 := by decide +kernel
#print axioms p950v1_5
theorem p950v1_6 : ((p950v1[4]! ^^^ p950v1[14]!) &&& 0x90cb0000) = 0x400000 := by decide +kernel
#print axioms p950v1_6
def p950v2 : List Nat := [0x81090000,0x80400000,0x2010000,0x6420000,0x2400000,0x22910000,0x80400000,0x80010000,0x80200000,0x80400000,0x2010000,0x12400000,0x2400000,0xa050000,0x0,0x80010000,0x800a4a5,0x4400008,0x2000,0x80000001,0x42000020,0x1000100,0x4021a5a,0x20000020,0x200001,0x103c3c,0x420008,0x12000,0x800,0x800020,0x100000,0x883c3]
theorem p950v2_0 : ((p950v2[1]! ^^^ p950v2[2]! ^^^ p950v2[4]!) &&& 0x27b0000) = 0x10000 := by decide +kernel
#print axioms p950v2_0
theorem p950v2_1 : ((p950v2[1]!) &&& 0x27b0000) = 0x400000 := by decide +kernel
#print axioms p950v2_1
theorem p950v2_2 : ((p950v2[0]! ^^^ p950v2[1]! ^^^ p950v2[2]! ^^^ p950v2[4]!) &&& 0x27b0000) = 0x80000 := by decide +kernel
#print axioms p950v2_2
theorem p950v2_3 : ((p950v2[3]! ^^^ p950v2[4]!) &&& 0x27b0000) = 0x20000 := by decide +kernel
#print axioms p950v2_3
theorem p950v2_4 : ((p950v2[1]! ^^^ p950v2[4]!) &&& 0x27b0000) = 0x2000000 := by decide +kernel
#print axioms p950v2_4
theorem p950v2_5 : ((p950v2[2]! ^^^ p950v2[5]!) &&& 0x27b0000) = 0x100000 := by decide +kernel
#print axioms p950v2_5
theorem p950v2_6 : ((p950v2[8]!) &&& 0x27b0000) = 0x200000 := by decide +kernel
#print axioms p950v2_6
def p950v3 : List Nat := [0x0,0x420000,0x2010000,0x6420000,0x2420000,0x22110000,0x90420000,0x10000,0x1010000,0x420000,0x2010000,0x12420000,0x2420000,0xa850000,0x4420000,0x10000,0x80a5a4,0x10405a5a,0x2000,0x81000000,0x2000020,0x1000000,0x10025a5a,0x12000,0x280100,0x103c3c,0x4008,0x2000,0x420840,0x20,0x0,0x80040]
theorem p950v3_0 : ((p950v3[1]!) &&& 0x17130000) = 0x20000 := by decide +kernel
#print axioms p950v3_0
theorem p950v3_1 : ((p950v3[1]! ^^^ p950v3[2]! ^^^ p950v3[4]!) &&& 0x17130000) = 0x10000 := by decide +kernel
#print axioms p950v3_1
theorem p950v3_2 : ((p950v3[1]! ^^^ p950v3[4]!) &&& 0x17130000) = 0x2000000 := by decide +kernel
#print axioms p950v3_2
theorem p950v3_3 : ((p950v3[3]! ^^^ p950v3[4]!) &&& 0x17130000) = 0x4000000 := by decide +kernel
#print axioms p950v3_3
theorem p950v3_4 : ((p950v3[2]! ^^^ p950v3[5]!) &&& 0x17130000) = 0x100000 := by decide +kernel
#print axioms p950v3_4
theorem p950v3_5 : ((p950v3[1]! ^^^ p950v3[6]!) &&& 0x17130000) = 0x10000000 := by decide +kernel
#print axioms p950v3_5
theorem p950v3_6 : ((p950v3[1]! ^^^ p950v3[2]! ^^^ p950v3[4]! ^^^ p950v3[8]!) &&& 0x17130000) = 0x1000000 := by decide +kernel
#print axioms p950v3_6
def p950v4 : List Nat := [0x88880000,0x81020000,0x810000,0x2000000,0x20000,0x20010000,0x11620000,0x81810000,0xa0a00000,0x81020000,0x810000,0x0,0x20000,0x48010000,0x54a0000,0x81810000,0x2880a4a4,0x14405252,0x40000000,0x81004001,0x40000000,0x81000140,0x24040,0x18585,0x28c2c2,0x40000008,0x24000,0x12001,0x20040,0x10120,0x2142000,0x288383]
theorem p950v4_0 : ((p950v4[0]! ^^^ p950v4[2]! ^^^ p950v4[5]!) &&& 0x3ab0000) = 0x80000 := by decide +kernel
#print axioms p950v4_0
theorem p950v4_1 : ((p950v4[4]!) &&& 0x3ab0000) = 0x20000 := by decide +kernel
#print axioms p950v4_1
theorem p950v4_2 : ((p950v4[5]!) &&& 0x3ab0000) = 0x10000 := by decide +kernel
#print axioms p950v4_2
theorem p950v4_3 : ((p950v4[3]!) &&& 0x3ab0000) = 0x2000000 := by decide +kernel
#print axioms p950v4_3
theorem p950v4_4 : ((p950v4[1]! ^^^ p950v4[4]!) &&& 0x3ab0000) = 0x1000000 := by decide +kernel
#print axioms p950v4_4
theorem p950v4_5 : ((p950v4[2]! ^^^ p950v4[5]!) &&& 0x3ab0000) = 0x800000 := by decide +kernel
#print axioms p950v4_5
theorem p950v4_6 : ((p950v4[1]! ^^^ p950v4[6]!) &&& 0x3ab0000) = 0x200000 := by decide +kernel
#print axioms p950v4_6
def p950v5 : List Nat := [0x9810000,0x1000000,0x810000,0x2000000,0x0,0x20810000,0x1600000,0x1810000,0x21810000,0x1000000,0x810000,0x20000,0x0,0x48810000,0x1080000,0x1810000,0x2000a5a5,0x400800,0x40000000,0x80004000,0x0,0x81000040,0x14020040,0x2000a5a5,0x20c3c3,0x40000008,0x400000,0x2001,0x400000,0x810120,0x2042000,0x280000]
theorem p950v5_0 : ((p950v5[2]!) &&& 0x2b230000) = 0x10000 := by decide +kernel
#print axioms p950v5_0
theorem p950v5_1 : ((p950v5[1]!) &&& 0x2b230000) = 0x1000000 := by decide +kernel
#print axioms p950v5_1
theorem p950v5_2 : ((p950v5[0]! ^^^ p950v5[1]! ^^^ p950v5[2]!) &&& 0x2b230000) = 0x8000000 := by decide +kernel
#print axioms p950v5_2
theorem p950v5_3 : ((p950v5[3]!) &&& 0x2b230000) = 0x2000000 := by decide +kernel
#print axioms p950v5_3
theorem p950v5_4 : ((p950v5[2]! ^^^ p950v5[5]!) &&& 0x2b230000) = 0x20000000 := by decide +kernel
#print axioms p950v5_4
theorem p950v5_5 : ((p950v5[1]! ^^^ p950v5[6]!) &&& 0x2b230000) = 0x200000 := by decide +kernel
#print axioms p950v5_5
theorem p950v5_6 : ((p950v5[11]!) &&& 0x2b230000) = 0x20000 := by decide +kernel
#print axioms p950v5_6
def p950v6 : List Nat := [0x9810000,0x1420000,0x2800000,0x4420000,0x2420000,0x2900000,0x91220000,0x1800000,0x20800000,0x1420000,0x2800000,0x12400000,0x2420000,0x42040000,0x54a0000,0x1800000,0x20800001,0x1000525a,0x40002000,0x1004000,0x2000020,0x80000040,0x4005a1a,0x200185a5,0x8c2c3,0x40103c34,0x404008,0x1,0x20840,0x810100,0x2042000,0x200040]
theorem p950v6_0 : ((p950v6[0]! ^^^ p950v6[1]! ^^^ p950v6[2]! ^^^ p950v6[4]!) &&& 0x3b30000) = 0x10000 := by decide +kernel
#print axioms p950v6_0
theorem p950v6_1 : ((p950v6[3]!) &&& 0x3b30000) = 0x20000 := by decide +kernel
#print axioms p950v6_1
theorem p950v6_2 : ((p950v6[2]! ^^^ p950v6[3]! ^^^ p950v6[4]!) &&& 0x3b30000) = 0x800000 := by decide +kernel
#print axioms p950v6_2
theorem p950v6_3 : ((p950v6[1]! ^^^ p950v6[3]!) &&& 0x3b30000) = 0x1000000 := by decide +kernel
#print axioms p950v6_3
theorem p950v6_4 : ((p950v6[3]! ^^^ p950v6[4]!) &&& 0x3b30000) = 0x2000000 := by decide +kernel
#print axioms p950v6_4
theorem p950v6_5 : ((p950v6[2]! ^^^ p950v6[5]!) &&& 0x3b30000) = 0x100000 := by decide +kernel
#print axioms p950v6_5
theorem p950v6_6 : ((p950v6[1]! ^^^ p950v6[6]!) &&& 0x3b30000) = 0x200000 := by decide +kernel
#print axioms p950v6_6
def p950v7 : List Nat := [0x88880000,0x81400000,0x2800000,0x4420000,0x2400000,0x2100000,0x81200000,0x81800000,0xa1a10000,0x81400000,0x2800000,0x12420000,0x2400000,0x42840000,0x1080000,0x81800000,0x28000100,0x4000808,0x40002000,0x4001,0x42000020,0x80000140,0x10001a1a,0xa585,0xc3c2,0x40103c34,0x20008,0x10001,0x400800,0x10100,0x2142000,0x2083c3]
theorem p950v7_0 : ((p950v7[0]! ^^^ p950v7[2]!) &&& 0x1fa0000) = 0x80000 := by decide +kernel
#print axioms p950v7_0
theorem p950v7_1 : ((p950v7[4]!) &&& 0x1fa0000) = 0x400000 := by decide +kernel
#print axioms p950v7_1
theorem p950v7_2 : ((p950v7[2]!) &&& 0x1fa0000) = 0x800000 := by decide +kernel
#print axioms p950v7_2
theorem p950v7_3 : ((p950v7[3]! ^^^ p950v7[4]!) &&& 0x1fa0000) = 0x20000 := by decide +kernel
#print axioms p950v7_3
theorem p950v7_4 : ((p950v7[1]! ^^^ p950v7[4]!) &&& 0x1fa0000) = 0x1000000 := by decide +kernel
#print axioms p950v7_4
theorem p950v7_5 : ((p950v7[5]!) &&& 0x1fa0000) = 0x100000 := by decide +kernel
#print axioms p950v7_5
theorem p950v7_6 : ((p950v7[1]! ^^^ p950v7[4]! ^^^ p950v7[6]!) &&& 0x1fa0000) = 0x200000 := by decide +kernel
#print axioms p950v7_6
def p950v8 : List Nat := [0x1000000,0x420000,0x10000,0x6400000,0x420000,0x20010000,0x10020000,0x10000,0x10000,0x420000,0x10000,0x10400000,0x420000,0x48810000,0x84020000,0x10000,0x800a5a4,0x14005252,0x0,0x0,0x0,0x1000000,0x14001a1a,0x2000,0x200001,0x40000008,0x424008,0x12000,0x420840,0x20,0x2002000,0x4000]
theorem p950v8_0 : ((p950v8[0]!) &&& 0x23c30000) = 0x1000000 := by decide +kernel
#print axioms p950v8_0
theorem p950v8_1 : ((p950v8[6]!) &&& 0x23c30000) = 0x20000 := by decide +kernel
#print axioms p950v8_1
theorem p950v8_2 : ((p950v8[2]!) &&& 0x23c30000) = 0x10000 := by decide +kernel
#print axioms p950v8_2
theorem p950v8_3 : ((p950v8[1]! ^^^ p950v8[6]!) &&& 0x23c30000) = 0x400000 := by decide +kernel
#print axioms p950v8_3
theorem p950v8_4 : ((p950v8[2]! ^^^ p950v8[5]!) &&& 0x23c30000) = 0x20000000 := by decide +kernel
#print axioms p950v8_4
theorem p950v8_5 : ((p950v8[1]! ^^^ p950v8[3]! ^^^ p950v8[6]!) &&& 0x23c30000) = 0x2000000 := by decide +kernel
#print axioms p950v8_5
theorem p950v8_6 : ((p950v8[2]! ^^^ p950v8[13]!) &&& 0x23c30000) = 0x800000 := by decide +kernel
#print axioms p950v8_6
def p950v9 : List Nat := [0x80090000,0x80400000,0x10000,0x6400000,0x400000,0x20810000,0x0,0x80010000,0x81200000,0x80400000,0x10000,0x10420000,0x400000,0x48010000,0x80400000,0x80010000,0x80a4a5,0x800,0x0,0x1000001,0x40000000,0x1000100,0x5a1a,0x20010020,0x280100,0x40000008,0x8,0x2000,0x800,0x800020,0x2102000,0xc383]
theorem p950v9_0 : ((p950v9[2]!) &&& 0x82e90000) = 0x10000 := by decide +kernel
#print axioms p950v9_0
theorem p950v9_1 : ((p950v9[4]!) &&& 0x82e90000) = 0x400000 := by decide +kernel
#print axioms p950v9_1
theorem p950v9_2 : ((p950v9[0]! ^^^ p950v9[1]! ^^^ p950v9[2]! ^^^ p950v9[4]!) &&& 0x82e90000) = 0x80000 := by decide +kernel
#print axioms p950v9_2
theorem p950v9_3 : ((p950v9[3]! ^^^ p950v9[4]!) &&& 0x82e90000) = 0x2000000 := by decide +kernel
#print axioms p950v9_3
theorem p950v9_4 : ((p950v9[1]! ^^^ p950v9[4]!) &&& 0x82e90000) = 0x80000000 := by decide +kernel
#print axioms p950v9_4
theorem p950v9_5 : ((p950v9[2]! ^^^ p950v9[5]!) &&& 0x82e90000) = 0x800000 := by decide +kernel
#print axioms p950v9_5
theorem p950v9_6 : ((p950v9[1]! ^^^ p950v9[4]! ^^^ p950v9[8]!) &&& 0x82e90000) = 0x200000 := by decide +kernel
#print axioms p950v9_6
def p950v10 : List Nat := [0x80090000,0x80020000,0x2000000,0x20000,0x2020000,0x2900000,0x90420000,0x80000000,0x80210000,0x80020000,0x2000000,0x2000000,0x2020000,0x42840000,0x84020000,0x80000000,0x101,0x1040525a,0x2000,0x80000001,0x42000020,0x100,0x10020040,0x20002020,0x0,0x40103c34,0x4000,0x0,0x420040,0x800000,0x2102000,0x8c3c3]
theorem p950v10_0 : ((p950v10[1]! ^^^ p950v10[3]! ^^^ p950v10[8]!) &&& 0x825b0000) = 0x10000 := by decide +kernel
#print axioms p950v10_0
theorem p950v10_1 : ((p950v10[3]!) &&& 0x825b0000) = 0x20000 := by decide +kernel
#print axioms p950v10_1
theorem p950v10_2 : ((p950v10[2]!) &&& 0x825b0000) = 0x2000000 := by decide +kernel
#print axioms p950v10_2
theorem p950v10_3 : ((p950v10[1]! ^^^ p950v10[3]!) &&& 0x825b0000) = 0x80000000 := by decide +kernel
#print axioms p950v10_3
theorem p950v10_4 : ((p950v10[2]! ^^^ p950v10[5]!) &&& 0x825b0000) = 0x100000 := by decide +kernel
#print axioms p950v10_4
theorem p950v10_5 : ((p950v10[1]! ^^^ p950v10[6]!) &&& 0x825b0000) = 0x400000 := by decide +kernel
#print axioms p950v10_5
theorem p950v10_6 : ((p950v10[0]! ^^^ p950v10[8]!) &&& 0x825b0000) = 0x80000 := by decide +kernel
#print axioms p950v10_6
def p950v11 : List Nat := [0x1000000,0x0,0x2000000,0x20000,0x2000000,0x2100000,0x80400000,0x0,0x1000000,0x0,0x2000000,0x2020000,0x2000000,0x42040000,0x80400000,0x0,0x8800000,0x4400808,0x2000,0x81000000,0x2000020,0x0,0x4024040,0x10000,0x80101,0x40103c34,0x420000,0x10000,0x0,0x0,0x2002000,0x84040]
theorem p950v11_0 : ((p950v11[0]!) &&& 0x3d60000) = 0x1000000 := by decide +kernel
#print axioms p950v11_0
theorem p950v11_1 : ((p950v11[2]!) &&& 0x3d60000) = 0x2000000 := by decide +kernel
#print axioms p950v11_1
theorem p950v11_2 : ((p950v11[3]!) &&& 0x3d60000) = 0x20000 := by decide +kernel
#print axioms p950v11_2
theorem p950v11_3 : ((p950v11[2]! ^^^ p950v11[5]!) &&& 0x3d60000) = 0x100000 := by decide +kernel
#print axioms p950v11_3
theorem p950v11_4 : ((p950v11[6]!) &&& 0x3d60000) = 0x400000 := by decide +kernel
#print axioms p950v11_4
theorem p950v11_5 : ((p950v11[2]! ^^^ p950v11[13]!) &&& 0x3d60000) = 0x40000 := by decide +kernel
#print axioms p950v11_5
theorem p950v11_6 : ((p950v11[16]!) &&& 0x3d60000) = 0x800000 := by decide +kernel
#print axioms p950v11_6
def p950v12 : List Nat := [0x89880000,0x81400000,0x800000,0x4400000,0x400000,0x0,0x1600000,0x81800000,0xa0a10000,0x81400000,0x800000,0x10400000,0x400000,0x800000,0x81480000,0x81800000,0x20800100,0x400000,0x40000000,0x81004001,0x40000000,0x80000140,0x14025a5a,0x1a585,0x8c2c3,0x0,0x400008,0x1,0x400800,0x10100,0x140000,0x28c383]
theorem p950v12_0 : ((p950v12[0]! ^^^ p950v12[1]! ^^^ p950v12[2]! ^^^ p950v12[4]!) &&& 0x5e90000) = 0x80000 := by decide +kernel
#print axioms p950v12_0
theorem p950v12_1 : ((p950v12[4]!) &&& 0x5e90000) = 0x400000 := by decide +kernel
#print axioms p950v12_1
theorem p950v12_2 : ((p950v12[2]!) &&& 0x5e90000) = 0x800000 := by decide +kernel
#print axioms p950v12_2
theorem p950v12_3 : ((p950v12[1]! ^^^ p950v12[4]!) &&& 0x5e90000) = 0x1000000 := by decide +kernel
#print axioms p950v12_3
theorem p950v12_4 : ((p950v12[3]! ^^^ p950v12[4]!) &&& 0x5e90000) = 0x4000000 := by decide +kernel
#print axioms p950v12_4
theorem p950v12_5 : ((p950v12[1]! ^^^ p950v12[6]!) &&& 0x5e90000) = 0x200000 := by decide +kernel
#print axioms p950v12_5
theorem p950v12_6 : ((p950v12[1]! ^^^ p950v12[2]! ^^^ p950v12[6]! ^^^ p950v12[8]!) &&& 0x5e90000) = 0x10000 := by decide +kernel
#print axioms p950v12_6
def p950v13 : List Nat := [0x8810000,0x1420000,0x800000,0x4400000,0x420000,0x800000,0x11620000,0x1800000,0x21800000,0x1420000,0x800000,0x10420000,0x420000,0x0,0x850a0000,0x1800000,0x28000001,0x14405a52,0x40000000,0x80004000,0x0,0x80000040,0x21a5a,0x200085a5,0xc3c2,0x0,0x24008,0x10001,0x20840,0x810100,0x40000,0x284000]
theorem p950v13_0 : ((p950v13[0]! ^^^ p950v13[2]!) &&& 0x21e30000) = 0x10000 := by decide +kernel
#print axioms p950v13_0
theorem p950v13_1 : ((p950v13[3]! ^^^ p950v13[4]!) &&& 0x21e30000) = 0x20000 := by decide +kernel
#print axioms p950v13_1
theorem p950v13_2 : ((p950v13[2]!) &&& 0x21e30000) = 0x800000 := by decide +kernel
#print axioms p950v13_2
theorem p950v13_3 : ((p950v13[3]!) &&& 0x21e30000) = 0x400000 := by decide +kernel
#print axioms p950v13_3
theorem p950v13_4 : ((p950v13[1]! ^^^ p950v13[4]!) &&& 0x21e30000) = 0x1000000 := by decide +kernel
#print axioms p950v13_4
theorem p950v13_5 : ((p950v13[1]! ^^^ p950v13[6]!) &&& 0x21e30000) = 0x200000 := by decide +kernel
#print axioms p950v13_5
theorem p950v13_6 : ((p950v13[1]! ^^^ p950v13[2]! ^^^ p950v13[4]! ^^^ p950v13[8]!) &&& 0x21e30000) = 0x20000000 := by decide +kernel
#print axioms p950v13_6
def p950v14 : List Nat := [0x8810000,0x1000000,0x2810000,0x2020000,0x2000000,0x22910000,0x81200000,0x1810000,0x20810000,0x1000000,0x2810000,0x2000000,0x2000000,0xa850000,0x81480000,0x1810000,0x2880a5a5,0x4000008,0x40002000,0x1004000,0x2000020,0x81000040,0x10004000,0x2001a5a5,0x28c2c2,0x103c3c,0x20000,0x12001,0x400000,0x810120,0x40000,0x204040]
theorem p950v14_0 : ((p950v14[2]! ^^^ p950v14[4]!) &&& 0xb330000) = 0x10000 := by decide +kernel
#print axioms p950v14_0
theorem p950v14_1 : ((p950v14[1]!) &&& 0xb330000) = 0x1000000 := by decide +kernel
#print axioms p950v14_1
theorem p950v14_2 : ((p950v14[4]!) &&& 0xb330000) = 0x2000000 := by decide +kernel
#print axioms p950v14_2
theorem p950v14_3 : ((p950v14[3]! ^^^ p950v14[4]!) &&& 0xb330000) = 0x20000 := by decide +kernel
#print axioms p950v14_3
theorem p950v14_4 : ((p950v14[0]! ^^^ p950v14[2]! ^^^ p950v14[4]!) &&& 0xb330000) = 0x8000000 := by decide +kernel
#print axioms p950v14_4
theorem p950v14_5 : ((p950v14[2]! ^^^ p950v14[5]!) &&& 0xb330000) = 0x100000 := by decide +kernel
#print axioms p950v14_5
theorem p950v14_6 : ((p950v14[1]! ^^^ p950v14[6]!) &&& 0xb330000) = 0x200000 := by decide +kernel
#print axioms p950v14_6
def p950v15 : List Nat := [0x89880000,0x81020000,0x2810000,0x2020000,0x2020000,0x22110000,0x91220000,0x81810000,0xa1a00000,0x81020000,0x2810000,0x2020000,0x2020000,0xa050000,0x850a0000,0x81810000,0x2000a4a4,0x10005a5a,0x40002000,0x4001,0x42000020,0x81000140,0x4000000,0x8585,0x20c3c3,0x103c3c,0x404000,0x2001,0x20040,0x10120,0x140000,0x20c3c3]
theorem p950v15_0 : ((p950v15[0]! ^^^ p950v15[1]! ^^^ p950v15[6]! ^^^ p950v15[8]!) &&& 0x1bb0000) = 0x80000 := by decide +kernel
#print axioms p950v15_0
theorem p950v15_1 : ((p950v15[3]!) &&& 0x1bb0000) = 0x20000 := by decide +kernel
#print axioms p950v15_1
theorem p950v15_2 : ((p950v15[2]! ^^^ p950v15[3]! ^^^ p950v15[6]! ^^^ p950v15[8]!) &&& 0x1bb0000) = 0x10000 := by decide +kernel
#print axioms p950v15_2
theorem p950v15_3 : ((p950v15[1]! ^^^ p950v15[3]!) &&& 0x1bb0000) = 0x1000000 := by decide +kernel
#print axioms p950v15_3
theorem p950v15_4 : ((p950v15[2]! ^^^ p950v15[3]! ^^^ p950v15[5]! ^^^ p950v15[6]! ^^^ p950v15[8]!) &&& 0x1bb0000) = 0x100000 := by decide +kernel
#print axioms p950v15_4
theorem p950v15_5 : ((p950v15[1]! ^^^ p950v15[6]!) &&& 0x1bb0000) = 0x200000 := by decide +kernel
#print axioms p950v15_5
theorem p950v15_6 : ((p950v15[3]! ^^^ p950v15[6]! ^^^ p950v15[8]!) &&& 0x1bb0000) = 0x800000 := by decide +kernel
#print axioms p950v15_6
def p951v1 : List Nat := [0x0,0x110000,0x0,0x1100000,0x110000,0x0,0x1090000,0x0,0x0,0x110000,0x0,0x1100000,0x110000,0x200000,0x9030000,0x0,0x5252,0x4000,0x0,0x8000040,0x1001a1a,0x2802000,0x4000000,0x200000,0x104848,0x200000,0x400000,0x84000]
theorem p951v1_0 : ((p951v1[1]!) &&& 0x10000) = 0x10000 := by decide +kernel
#print axioms p951v1_0
def p952v1 : List Nat := [0x0,0x9000000,0x4200000,0xd210000,0xd200000,0x6000000,0xc0000,0x0,0x0,0x9000000,0x4200000,0x4100000,0xd200000,0x4b10000,0x9420000,0x0,0x202008,0x4000,0x8000040,0x1000040,0x2802800,0x1341c,0x9004000,0x102000,0x48521a,0x100020,0x3c3c,0x44521a]
theorem p952v1_0 : ((p952v1[1]!) &&& 0x1000000) = 0x1000000 := by decide +kernel
#print axioms p952v1_0
def p1384v1 : List Nat := [0x1450000,0x8250000,0x9600000,0x34d0000,0x8200000,0x610000,0x8410000,0x4920000,0x410000,0x8210000,0x8600000,0x4920000,0x9240000,0x650000,0x9410000,0xb2c0000,0x108636b,0x880,0x250b00b,0x5018008,0xa040880,0x400b636,0x204656d,0x880,0x409d00d,0x548008,0x1280880,0x10d656]
theorem p1384v1_0 : ((p1384v1[0]!) &&& 0x10000) = 0x10000 := by decide +kernel
#print axioms p1384v1_0
end Cut48
