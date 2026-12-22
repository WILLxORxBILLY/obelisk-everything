import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace S9cbd5d32e4266b45a62109679420f953552e33cc1ba9095ee277b5fbdc0e32ee
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 201
def v5_0 : Nat := 147
def v6_0 : Nat := 108
def v7_0 : Nat := 108
def v8_0 : Nat := 239
def v9_0 : Nat := 239
def v10_0 : Nat := 221
def v11_0 : Nat := 236
def v12_0 : Nat := 31
def v13_0 : Nat := (v2_0 &&& v4_0)
def v14_0 : Nat := (v13_0 &&& v5_0)
def v15_0 : Nat := (v6_0 ^^^ v2_0)
def v16_0 : Nat := (v14_0 &&& v15_0)
def v17_0 : Nat := (v7_0 ^^^ v2_0)
def v18_0 : Nat := (v16_0 &&& v17_0)
def v19_0 : Nat := (v18_0 &&& v8_0)
def v20_0 : Nat := (v19_0 &&& v9_0)
def v21_0 : Nat := (v20_0 &&& v10_0)
def v22_0 : Nat := (v11_0 ^^^ v2_0)
def v23_0 : Nat := (v21_0 &&& v22_0)
def v24_0 : Nat := (v23_0 &&& v12_0)
def v25_0 : Nat := (v4_0 ^^^ v2_0)
def v26_0 : Nat := (v2_0 &&& v25_0)
def v27_0 : Nat := (v26_0 &&& v5_0)
def v28_0 : Nat := (v6_0 ^^^ v2_0)
def v29_0 : Nat := (v27_0 &&& v28_0)
def v30_0 : Nat := (v7_0 ^^^ v2_0)
def v31_0 : Nat := (v29_0 &&& v30_0)
def v32_0 : Nat := (v31_0 &&& v8_0)
def v33_0 : Nat := (v32_0 &&& v9_0)
def v34_0 : Nat := (v10_0 ^^^ v2_0)
def v35_0 : Nat := (v33_0 &&& v34_0)
def v36_0 : Nat := (v11_0 ^^^ v2_0)
def v37_0 : Nat := (v35_0 &&& v36_0)
def v38_0 : Nat := (v37_0 &&& v12_0)
def v39_0 : Nat := (v4_0 ^^^ v2_0)
def v40_0 : Nat := (v2_0 &&& v39_0)
def v41_0 : Nat := (v5_0 ^^^ v2_0)
def v42_0 : Nat := (v40_0 &&& v41_0)
def v43_0 : Nat := (v42_0 &&& v6_0)
def v44_0 : Nat := (v43_0 &&& v7_0)
def v45_0 : Nat := (v44_0 &&& v8_0)
def v46_0 : Nat := (v45_0 &&& v9_0)
def v47_0 : Nat := (v46_0 &&& v10_0)
def v48_0 : Nat := (v47_0 &&& v11_0)
def v49_0 : Nat := (v48_0 &&& v12_0)
def v50_0 : Nat := (v2_0 &&& v4_0)
def v51_0 : Nat := (v5_0 ^^^ v2_0)
def v52_0 : Nat := (v50_0 &&& v51_0)
def v53_0 : Nat := (v52_0 &&& v6_0)
def v54_0 : Nat := (v53_0 &&& v7_0)
def v55_0 : Nat := (v54_0 &&& v8_0)
def v56_0 : Nat := (v55_0 &&& v9_0)
def v57_0 : Nat := (v56_0 &&& v10_0)
def v58_0 : Nat := (v57_0 &&& v11_0)
def v59_0 : Nat := (v58_0 &&& v12_0)
def v60_0 : Nat := (v4_0 ^^^ v2_0)
def v61_0 : Nat := (v2_0 &&& v60_0)
def v62_0 : Nat := (v61_0 &&& v5_0)
def v63_0 : Nat := (v6_0 ^^^ v2_0)
def v64_0 : Nat := (v62_0 &&& v63_0)
def v65_0 : Nat := (v7_0 ^^^ v2_0)
def v66_0 : Nat := (v64_0 &&& v65_0)
def v67_0 : Nat := (v8_0 ^^^ v2_0)
def v68_0 : Nat := (v66_0 &&& v67_0)
def v69_0 : Nat := (v9_0 ^^^ v2_0)
def v70_0 : Nat := (v68_0 &&& v69_0)
def v71_0 : Nat := (v70_0 &&& v10_0)
def v72_0 : Nat := (v11_0 ^^^ v2_0)
def v73_0 : Nat := (v71_0 &&& v72_0)
def v74_0 : Nat := (v73_0 &&& v12_0)
def v75_0 : Nat := (v4_0 ^^^ v2_0)
def v76_0 : Nat := (v2_0 &&& v75_0)
def v77_0 : Nat := (v5_0 ^^^ v2_0)
def v78_0 : Nat := (v76_0 &&& v77_0)
def v79_0 : Nat := (v78_0 &&& v6_0)
def v80_0 : Nat := (v79_0 &&& v7_0)
def v81_0 : Nat := (v80_0 &&& v8_0)
def v82_0 : Nat := (v81_0 &&& v9_0)
def v83_0 : Nat := (v10_0 ^^^ v2_0)
def v84_0 : Nat := (v82_0 &&& v83_0)
def v85_0 : Nat := (v84_0 &&& v11_0)
def v86_0 : Nat := (v12_0 ^^^ v2_0)
def v87_0 : Nat := (v85_0 &&& v86_0)
def v88_0 : Nat := (v2_0 &&& v4_0)
def v89_0 : Nat := (v5_0 ^^^ v2_0)
def v90_0 : Nat := (v88_0 &&& v89_0)
def v91_0 : Nat := (v90_0 &&& v6_0)
def v92_0 : Nat := (v91_0 &&& v7_0)
def v93_0 : Nat := (v92_0 &&& v8_0)
def v94_0 : Nat := (v93_0 &&& v9_0)
def v95_0 : Nat := (v94_0 &&& v10_0)
def v96_0 : Nat := (v95_0 &&& v11_0)
def v97_0 : Nat := (v12_0 ^^^ v2_0)
def v98_0 : Nat := (v96_0 &&& v97_0)
def v99_0 : Nat := (v2_0 &&& v4_0)
def v100_0 : Nat := (v99_0 &&& v5_0)
def v101_0 : Nat := (v6_0 ^^^ v2_0)
def v102_0 : Nat := (v100_0 &&& v101_0)
def v103_0 : Nat := (v7_0 ^^^ v2_0)
def v104_0 : Nat := (v102_0 &&& v103_0)
def v105_0 : Nat := (v104_0 &&& v8_0)
def v106_0 : Nat := (v105_0 &&& v9_0)
def v107_0 : Nat := (v106_0 &&& v10_0)
def v108_0 : Nat := (v107_0 &&& v11_0)
def v109_0 : Nat := (v12_0 ^^^ v2_0)
def v110_0 : Nat := (v108_0 &&& v109_0)
def v111_0 : Nat := (v49_0 ^^^ v3_0)
def v112_0 : Nat := (v59_0 ^^^ v111_0)
def v113_0 : Nat := (v87_0 ^^^ v112_0)
def v114_0 : Nat := (v110_0 ^^^ v113_0)
def v115_0 : Nat := v114_0
def v116_0 : Nat := (v74_0 ^^^ v3_0)
def v117_0 : Nat := (v87_0 ^^^ v116_0)
def v118_0 : Nat := (v98_0 ^^^ v117_0)
def v119_0 : Nat := (v110_0 ^^^ v118_0)
def v120_0 : Nat := v119_0
def v121_0 : Nat := v4_0
def v121_1 : Nat := v115_0
def v121_2 : Nat := v120_0
def v122_0 : Nat := 147
def v122_1 : Nat := 0
def v122_2 : Nat := 201
def v122_3 : Nat := 174
def v122_4 : Nat := 255
def v122_5 : Nat := 255
def v122_6 : Nat := 221
def v122_7 : Nat := 54
def v122_8 : Nat := 145
def v122_9 : Nat := 239
def v123_0 : Nat := 170
def v123_1 : Nat := 204
def v123_2 : Nat := 240
theorem j0 : covers 255 [v121_0,v121_1,v121_2] [v122_0,v122_1,v122_2,v122_3,v122_4,v122_5,v122_6,v122_7,v122_8,v122_9] = true := by decide +kernel
theorem j1 : covers 255 [v122_0,v122_1,v122_2,v122_3,v122_4,v122_5,v122_6,v122_7,v122_8,v122_9] [v121_0,v121_1,v121_2] = true := by decide +kernel
theorem j2 : covers 255 [v121_0,v121_1,v121_2] [v123_0,v123_1,v123_2] = true := by decide +kernel
theorem j3 : covers 255 [v4_0] [v122_0,v122_1,v122_2,v122_3,v122_4,v122_5,v122_6,v122_7,v122_8,v122_9] = false := by decide +kernel
theorem j4 : covers 255 [v4_0,v115_0] [v122_0,v122_1,v122_2,v122_3,v122_4,v122_5,v122_6,v122_7,v122_8,v122_9] = false := by decide +kernel
theorem j5 : covers 255 [v4_0,v120_0] [v122_0,v122_1,v122_2,v122_3,v122_4,v122_5,v122_6,v122_7,v122_8,v122_9] = false := by decide +kernel
end S9cbd5d32e4266b45a62109679420f953552e33cc1ba9095ee277b5fbdc0e32ee
namespace Sddb3b98404e8f809af46d10cfd0510b11161465cb398f5c17a69a9a855a31f75
def v2_0 : Nat := 0xffffffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xffff0000
def v5_0 : Nat := 0xff00ff00
def v6_0 : Nat := 0xf0f0f0f0
def v7_0 : Nat := 0x11111111
def v8_0 : Nat := 0x22222222
def v9_0 : Nat := 0x44444444
def v10_0 : Nat := 0x88888888
def v11_0 : Nat := (v4_0 ^^^ v2_0)
def v12_0 : Nat := (v2_0 &&& v11_0)
def v13_0 : Nat := (v5_0 ^^^ v2_0)
def v14_0 : Nat := (v12_0 &&& v13_0)
def v15_0 : Nat := (v6_0 ^^^ v2_0)
def v16_0 : Nat := (v14_0 &&& v15_0)
def v17_0 : Nat := (v4_0 ^^^ v2_0)
def v18_0 : Nat := (v2_0 &&& v17_0)
def v19_0 : Nat := (v5_0 ^^^ v2_0)
def v20_0 : Nat := (v18_0 &&& v19_0)
def v21_0 : Nat := (v20_0 &&& v6_0)
def v22_0 : Nat := (v4_0 ^^^ v2_0)
def v23_0 : Nat := (v2_0 &&& v22_0)
def v24_0 : Nat := (v23_0 &&& v5_0)
def v25_0 : Nat := (v6_0 ^^^ v2_0)
def v26_0 : Nat := (v24_0 &&& v25_0)
def v27_0 : Nat := (v4_0 ^^^ v2_0)
def v28_0 : Nat := (v2_0 &&& v27_0)
def v29_0 : Nat := (v28_0 &&& v5_0)
def v30_0 : Nat := (v29_0 &&& v6_0)
def v31_0 : Nat := (v2_0 &&& v4_0)
def v32_0 : Nat := (v5_0 ^^^ v2_0)
def v33_0 : Nat := (v31_0 &&& v32_0)
def v34_0 : Nat := (v6_0 ^^^ v2_0)
def v35_0 : Nat := (v33_0 &&& v34_0)
def v36_0 : Nat := (v2_0 &&& v4_0)
def v37_0 : Nat := (v5_0 ^^^ v2_0)
def v38_0 : Nat := (v36_0 &&& v37_0)
def v39_0 : Nat := (v38_0 &&& v6_0)
def v40_0 : Nat := (v2_0 &&& v4_0)
def v41_0 : Nat := (v40_0 &&& v5_0)
def v42_0 : Nat := (v6_0 ^^^ v2_0)
def v43_0 : Nat := (v41_0 &&& v42_0)
def v44_0 : Nat := (v2_0 &&& v4_0)
def v45_0 : Nat := (v44_0 &&& v5_0)
def v46_0 : Nat := (v45_0 &&& v6_0)
def v47_0 : Nat := (v16_0 ^^^ v3_0)
def v48_0 : Nat := (v21_0 ^^^ v47_0)
def v49_0 : Nat := (v35_0 ^^^ v48_0)
def v50_0 : Nat := (v46_0 ^^^ v49_0)
def v51_0 : Nat := v50_0
def v52_0 : Nat := v3_0
def v53_0 : Nat := (v35_0 ^^^ v3_0)
def v54_0 : Nat := (v39_0 ^^^ v53_0)
def v55_0 : Nat := (v43_0 ^^^ v54_0)
def v56_0 : Nat := (v46_0 ^^^ v55_0)
def v57_0 : Nat := v56_0
def v58_0 : Nat := (v16_0 ^^^ v3_0)
def v59_0 : Nat := (v26_0 ^^^ v58_0)
def v60_0 : Nat := (v30_0 ^^^ v59_0)
def v61_0 : Nat := (v43_0 ^^^ v60_0)
def v62_0 : Nat := (v46_0 ^^^ v61_0)
def v63_0 : Nat := v62_0
def v64_0 : Nat := (v16_0 ^^^ v3_0)
def v65_0 : Nat := (v21_0 ^^^ v64_0)
def v66_0 : Nat := (v26_0 ^^^ v65_0)
def v67_0 : Nat := (v30_0 ^^^ v66_0)
def v68_0 : Nat := (v35_0 ^^^ v67_0)
def v69_0 : Nat := (v39_0 ^^^ v68_0)
def v70_0 : Nat := (v43_0 ^^^ v69_0)
def v71_0 : Nat := (v46_0 ^^^ v70_0)
def v72_0 : Nat := v71_0
def v73_0 : Nat := (v16_0 ^^^ v3_0)
def v74_0 : Nat := (v21_0 ^^^ v73_0)
def v75_0 : Nat := (v26_0 ^^^ v74_0)
def v76_0 : Nat := (v30_0 ^^^ v75_0)
def v77_0 : Nat := (v35_0 ^^^ v76_0)
def v78_0 : Nat := (v39_0 ^^^ v77_0)
def v79_0 : Nat := (v43_0 ^^^ v78_0)
def v80_0 : Nat := (v46_0 ^^^ v79_0)
def v81_0 : Nat := v80_0
def v82_0 : Nat := (v21_0 ^^^ v3_0)
def v83_0 : Nat := (v26_0 ^^^ v82_0)
def v84_0 : Nat := (v35_0 ^^^ v83_0)
def v85_0 : Nat := (v39_0 ^^^ v84_0)
def v86_0 : Nat := (v43_0 ^^^ v85_0)
def v87_0 : Nat := (v46_0 ^^^ v86_0)
def v88_0 : Nat := v87_0
def v89_0 : Nat := (v16_0 ^^^ v3_0)
def v90_0 : Nat := (v21_0 ^^^ v89_0)
def v91_0 : Nat := (v26_0 ^^^ v90_0)
def v92_0 : Nat := (v30_0 ^^^ v91_0)
def v93_0 : Nat := v92_0
def v94_0 : Nat := (v21_0 ^^^ v3_0)
def v95_0 : Nat := (v35_0 ^^^ v94_0)
def v96_0 : Nat := (v46_0 ^^^ v95_0)
def v97_0 : Nat := v96_0
def v98_0 : Nat := (v16_0 ^^^ v3_0)
def v99_0 : Nat := (v26_0 ^^^ v98_0)
def v100_0 : Nat := (v30_0 ^^^ v99_0)
def v101_0 : Nat := (v35_0 ^^^ v100_0)
def v102_0 : Nat := (v39_0 ^^^ v101_0)
def v103_0 : Nat := (v43_0 ^^^ v102_0)
def v104_0 : Nat := (v46_0 ^^^ v103_0)
def v105_0 : Nat := v104_0
def v106_0 : Nat := (v7_0 &&& v51_0)
def v107_0 : Nat := (v3_0 ^^^ v106_0)
def v108_0 : Nat := (v106_0 &&& v72_0)
def v109_0 : Nat := (v52_0 ^^^ v108_0)
def v110_0 : Nat := (v52_0 ^^^ v72_0)
def v111_0 : Nat := (v106_0 &&& v110_0)
def v112_0 : Nat := (v72_0 ^^^ v111_0)
def v113_0 : Nat := (v106_0 &&& v81_0)
def v114_0 : Nat := (v57_0 ^^^ v113_0)
def v115_0 : Nat := (v57_0 ^^^ v81_0)
def v116_0 : Nat := (v106_0 &&& v115_0)
def v117_0 : Nat := (v81_0 ^^^ v116_0)
def v118_0 : Nat := (v106_0 &&& v88_0)
def v119_0 : Nat := (v63_0 ^^^ v118_0)
def v120_0 : Nat := (v63_0 ^^^ v88_0)
def v121_0 : Nat := (v106_0 &&& v120_0)
def v122_0 : Nat := (v88_0 ^^^ v121_0)
def v123_0 : Nat := (v8_0 &&& v72_0)
def v124_0 : Nat := (v107_0 ^^^ v123_0)
def v125_0 : Nat := (v123_0 &&& v52_0)
def v126_0 : Nat := (v51_0 ^^^ v125_0)
def v127_0 : Nat := (v51_0 ^^^ v52_0)
def v128_0 : Nat := (v123_0 &&& v127_0)
def v129_0 : Nat := (v109_0 ^^^ v128_0)
def v130_0 : Nat := (v123_0 &&& v93_0)
def v131_0 : Nat := (v117_0 ^^^ v130_0)
def v132_0 : Nat := (v81_0 ^^^ v93_0)
def v133_0 : Nat := (v123_0 &&& v132_0)
def v134_0 : Nat := (v93_0 ^^^ v133_0)
def v135_0 : Nat := (v123_0 &&& v97_0)
def v136_0 : Nat := (v122_0 ^^^ v135_0)
def v137_0 : Nat := (v88_0 ^^^ v97_0)
def v138_0 : Nat := (v123_0 &&& v137_0)
def v139_0 : Nat := (v97_0 ^^^ v138_0)
def v140_0 : Nat := (v9_0 &&& v93_0)
def v141_0 : Nat := (v124_0 ^^^ v140_0)
def v142_0 : Nat := (v140_0 &&& v57_0)
def v143_0 : Nat := (v129_0 ^^^ v142_0)
def v144_0 : Nat := (v52_0 ^^^ v57_0)
def v145_0 : Nat := (v140_0 &&& v144_0)
def v146_0 : Nat := (v114_0 ^^^ v145_0)
def v147_0 : Nat := (v140_0 &&& v81_0)
def v148_0 : Nat := (v112_0 ^^^ v147_0)
def v149_0 : Nat := (v72_0 ^^^ v81_0)
def v150_0 : Nat := (v140_0 &&& v149_0)
def v151_0 : Nat := (v131_0 ^^^ v150_0)
def v152_0 : Nat := (v140_0 &&& v105_0)
def v153_0 : Nat := (v139_0 ^^^ v152_0)
def v154_0 : Nat := (v97_0 ^^^ v105_0)
def v155_0 : Nat := (v140_0 &&& v154_0)
def v156_0 : Nat := (v105_0 ^^^ v155_0)
def v157_0 : Nat := (v10_0 &&& v105_0)
def v158_0 : Nat := (v141_0 ^^^ v157_0)
def v159_0 : Nat := (v157_0 &&& v63_0)
def v160_0 : Nat := (v146_0 ^^^ v159_0)
def v161_0 : Nat := (v57_0 ^^^ v63_0)
def v162_0 : Nat := (v157_0 &&& v161_0)
def v163_0 : Nat := (v119_0 ^^^ v162_0)
def v164_0 : Nat := (v157_0 &&& v88_0)
def v165_0 : Nat := (v151_0 ^^^ v164_0)
def v166_0 : Nat := (v81_0 ^^^ v88_0)
def v167_0 : Nat := (v157_0 &&& v166_0)
def v168_0 : Nat := (v136_0 ^^^ v167_0)
def v169_0 : Nat := (v157_0 &&& v97_0)
def v170_0 : Nat := (v134_0 ^^^ v169_0)
def v171_0 : Nat := (v93_0 ^^^ v97_0)
def v172_0 : Nat := (v157_0 &&& v171_0)
def v173_0 : Nat := (v153_0 ^^^ v172_0)
def v174_0 : Nat := v158_0
def v175_0 : Nat := v51_0
def v175_1 : Nat := v52_0
def v175_2 : Nat := v57_0
def v175_3 : Nat := v63_0
def v175_4 : Nat := v72_0
def v175_5 : Nat := v81_0
def v175_6 : Nat := v88_0
def v175_7 : Nat := v93_0
def v175_8 : Nat := v97_0
def v175_9 : Nat := v105_0
def v176_0 : Nat := v126_0
def v176_1 : Nat := v143_0
def v176_2 : Nat := v160_0
def v176_3 : Nat := v163_0
def v176_4 : Nat := v148_0
def v176_5 : Nat := v165_0
def v176_6 : Nat := v168_0
def v176_7 : Nat := v170_0
def v176_8 : Nat := v173_0
def v176_9 : Nat := v156_0
def v177_0 : Nat := 0xbaabee7f
theorem j0 : (force 0xffffffff [v2_0] 1 (v174_0 ^^^ v177_0) == 1) = true := by decide +kernel
def v179_0 : Nat := 0xf00f00ff
theorem j1 : (force 0xffffffff [v2_0] 1 (v51_0 ^^^ v179_0) == 1) = true := by decide +kernel
def v181_0 : Nat := 0xf00f00ff
theorem j2 : (force 0xffffffff [v2_0] 1 (v126_0 ^^^ v181_0) == 1) = true := by decide +kernel
def v183_0 : Nat := 0
theorem j3 : (force 0xffffffff [v2_0] 1 (v52_0 ^^^ v183_0) == 1) = true := by decide +kernel
def v185_0 : Nat := 0x30030033
theorem j4 : (force 0xffffffff [v2_0] 1 (v143_0 ^^^ v185_0) == 1) = true := by decide +kernel
def v187_0 : Nat := 0xffff0000
theorem j5 : (force 0xffffffff [v2_0] 1 (v57_0 ^^^ v187_0) == 1) = true := by decide +kernel
def v189_0 : Nat := 0x67fe8819
theorem j6 : (force 0xffffffff [v2_0] 1 (v160_0 ^^^ v189_0) == 1) = true := by decide +kernel
def v191_0 : Nat := 0xff00ff0f
theorem j7 : (force 0xffffffff [v2_0] 1 (v63_0 ^^^ v191_0) == 1) = true := by decide +kernel
def v193_0 : Nat := 0xef897717
theorem j8 : (force 0xffffffff [v2_0] 1 (v163_0 ^^^ v193_0) == 1) = true := by decide +kernel
def v195_0 : Nat := 0xffffffff
theorem j9 : (force 0xffffffff [v2_0] 1 (v72_0 ^^^ v195_0) == 1) = true := by decide +kernel
def v197_0 : Nat := 0xeffebbaa
theorem j10 : (force 0xffffffff [v2_0] 1 (v148_0 ^^^ v197_0) == 1) = true := by decide +kernel
def v199_0 : Nat := 0xffffffff
theorem j11 : (force 0xffffffff [v2_0] 1 (v81_0 ^^^ v199_0) == 1) = true := by decide +kernel
def v201_0 : Nat := 0x7777d5cc
theorem j12 : (force 0xffffffff [v2_0] 1 (v165_0 ^^^ v201_0) == 1) = true := by decide +kernel
def v203_0 : Nat := 0xffff0ff0
theorem j13 : (force 0xffffffff [v2_0] 1 (v88_0 ^^^ v203_0) == 1) = true := by decide +kernel
def v205_0 : Nat := 0xdffc8fc9
theorem j14 : (force 0xffffffff [v2_0] 1 (v168_0 ^^^ v205_0) == 1) = true := by decide +kernel
def v207_0 : Nat := 0xffff
theorem j15 : (force 0xffffffff [v2_0] 1 (v93_0 ^^^ v207_0) == 1) = true := by decide +kernel
def v209_0 : Nat := 0xa22affff
theorem j16 : (force 0xffffffff [v2_0] 1 (v170_0 ^^^ v209_0) == 1) = true := by decide +kernel
def v211_0 : Nat := 0xf00f00f0
theorem j17 : (force 0xffffffff [v2_0] 1 (v97_0 ^^^ v211_0) == 1) = true := by decide +kernel
def v213_0 : Nat := 0x7227cefc
theorem j18 : (force 0xffffffff [v2_0] 1 (v173_0 ^^^ v213_0) == 1) = true := by decide +kernel
def v215_0 : Nat := 0xffffff0f
theorem j19 : (force 0xffffffff [v2_0] 1 (v105_0 ^^^ v215_0) == 1) = true := by decide +kernel
def v217_0 : Nat := 0xffffbb4b
theorem j20 : (force 0xffffffff [v2_0] 1 (v156_0 ^^^ v217_0) == 1) = true := by decide +kernel
theorem j21 : covers 0xffffffff [v4_0,v5_0,v6_0] [v175_0,v175_1,v175_2,v175_3,v175_4,v175_5,v175_6,v175_7,v175_8,v175_9] = true := by decide +kernel
theorem j22 : covers 0xffffffff [v4_0] [v175_0,v175_1,v175_2,v175_3,v175_4,v175_5,v175_6,v175_7,v175_8,v175_9] = false := by decide +kernel
theorem j23 : covers 0xffffffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v174_0,v176_0,v176_1,v176_2,v176_3,v176_4,v176_5,v176_6,v176_7,v176_8,v176_9] = true := by decide +kernel
end Sddb3b98404e8f809af46d10cfd0510b11161465cb398f5c17a69a9a855a31f75
