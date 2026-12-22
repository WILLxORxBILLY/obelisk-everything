import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sfb2b9c6da9af06e505e47be368aee3eac70660b77d5217539d07d25c00e1e812
def v2_0 : Nat := 0xffff
def v3_0 : Nat := 0xff0
def v4_0 : Nat := 0xf0f0
def v5_0 : Nat := 0xff00
def v6_0 : Nat := 0x6666
def v7_0 : Nat := 0xaaaa
def v8_0 : Nat := 0xcccc
theorem j0 : covers 0xffff [v2_0] [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v4_0,v5_0] [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] = false := by decide +kernel
theorem j2 : covers 0xffff [v6_0,v7_0,v8_0] [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] = false := by decide +kernel
theorem j3 : covers 0xffff [v3_0,v4_0,v6_0,v7_0] [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] = true := by decide +kernel
end Sfb2b9c6da9af06e505e47be368aee3eac70660b77d5217539d07d25c00e1e812
namespace S86bb7a9ac61293f55a1667edaf134e3424061712295632cdc065baaef8a03cd9
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := (v2_0 ^^^ v3_0)
def v5_0 : Nat := (v2_0 &&& v3_0)
def v6_0 : Nat := (v4_0 ^^^ v5_0)
theorem j0 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j1 : derives 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
theorem j3 : build2 v2_0 v3_0 [v4_0,v5_0,v6_0] 1 = true := by decide +kernel
theorem j4 : build2 v2_0 v3_0 [v4_0,v5_0,v6_0] 0 = false := by decide +kernel
end S86bb7a9ac61293f55a1667edaf134e3424061712295632cdc065baaef8a03cd9
namespace S26667bef818293535e57f91f8d6fc5eb4d6b6a25f133f4eeaddd1116b8907f6c
def v2_0 : Nat := 0xffff
def v3_0 : Nat := 0xff00
def v4_0 : Nat := 0xf0f0
def v5_0 : Nat := 0xcccc
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := ((v3_0 &&& v6_0) ^^^ (v4_0 &&& v5_0))
def v8_0 : Nat := (v3_0 ^^^ v5_0)
def v9_0 : Nat := (v4_0 ^^^ v6_0)
def v10_0 : Nat := ((v8_0 &&& v4_0) ^^^ (v9_0 &&& v3_0))
def v11_0 : Nat := ((v8_0 &&& v6_0) ^^^ (v9_0 &&& v5_0))
def v12_0 : Nat := (v3_0 ^^^ (v10_0 &&& v8_0))
def v13_0 : Nat := (v4_0 ^^^ (v10_0 &&& v9_0))
def v14_0 : Nat := (v5_0 ^^^ (v11_0 &&& v8_0))
def v15_0 : Nat := (v6_0 ^^^ (v11_0 &&& v9_0))
theorem j0 : (force 0xffff [v7_0] 1 (v10_0 ^^^ v2_0) == 1) = true := by decide +kernel
theorem j1 : (force 0xffff [v7_0] 1 (v11_0 ^^^ v2_0) == 1) = true := by decide +kernel
theorem j2 : (force 0xffff [v7_0] 1 (v12_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j3 : (force 0xffff [v7_0] 1 (v13_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j4 : (force 0xffff [v7_0] 1 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : (force 0xffff [v7_0] 1 (v15_0 ^^^ v4_0) == 1) = true := by decide +kernel
end S26667bef818293535e57f91f8d6fc5eb4d6b6a25f133f4eeaddd1116b8907f6c
namespace Sf6b4a232272f2f6750da0b9ea4d737c85687470940bc2727b72a2e881aa767af
def v2_0 : Nat := 3
def v3_0 : Nat := 2
def v4_0 : Nat := 1
def v5_0 : Nat := 1
def v6_0 : Nat := 2
def v7_0 : Nat := 1
def v8_0 : Nat := 2
def v9_0 : Nat := 2
def v10_0 : Nat := 1
def v11_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v12_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v13_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v12_0)
def v14_0 : Nat := ((v2_0 ^^^ v2_0) &&& v12_0)
def v15_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v14_0)
def v16_0 : Nat := ((v2_0 ^^^ v2_0) &&& v14_0)
def v17_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v16_0)
def v18_0 : Nat := ((v2_0 ^^^ v2_0) &&& v16_0)
def v19_0 : Nat := (v11_0 ^^^ v4_0)
def v20_0 : Nat := (v11_0 &&& v4_0)
def v21_0 : Nat := (v13_0 ^^^ v20_0)
def v22_0 : Nat := (v13_0 &&& v20_0)
def v23_0 : Nat := (v15_0 ^^^ v22_0)
def v24_0 : Nat := (v15_0 &&& v22_0)
def v25_0 : Nat := (v17_0 ^^^ v24_0)
def v26_0 : Nat := (v17_0 &&& v24_0)
def v27_0 : Nat := (v19_0 ^^^ v5_0)
def v28_0 : Nat := (v19_0 &&& v5_0)
def v29_0 : Nat := (v21_0 ^^^ v28_0)
def v30_0 : Nat := (v21_0 &&& v28_0)
def v31_0 : Nat := (v23_0 ^^^ v30_0)
def v32_0 : Nat := (v23_0 &&& v30_0)
def v33_0 : Nat := (v25_0 ^^^ v32_0)
def v34_0 : Nat := (v25_0 &&& v32_0)
def v35_0 : Nat := (v27_0 ^^^ v6_0)
def v36_0 : Nat := (v27_0 &&& v6_0)
def v37_0 : Nat := (v29_0 ^^^ v36_0)
def v38_0 : Nat := (v29_0 &&& v36_0)
def v39_0 : Nat := (v31_0 ^^^ v38_0)
def v40_0 : Nat := (v31_0 &&& v38_0)
def v41_0 : Nat := (v33_0 ^^^ v40_0)
def v42_0 : Nat := (v33_0 &&& v40_0)
def v43_0 : Nat := (v35_0 ^^^ v7_0)
def v44_0 : Nat := (v35_0 &&& v7_0)
def v45_0 : Nat := (v37_0 ^^^ v44_0)
def v46_0 : Nat := (v37_0 &&& v44_0)
def v47_0 : Nat := (v39_0 ^^^ v46_0)
def v48_0 : Nat := (v39_0 &&& v46_0)
def v49_0 : Nat := (v41_0 ^^^ v48_0)
def v50_0 : Nat := (v41_0 &&& v48_0)
def v51_0 : Nat := (v43_0 ^^^ v8_0)
def v52_0 : Nat := (v43_0 &&& v8_0)
def v53_0 : Nat := (v45_0 ^^^ v52_0)
def v54_0 : Nat := (v45_0 &&& v52_0)
def v55_0 : Nat := (v47_0 ^^^ v54_0)
def v56_0 : Nat := (v47_0 &&& v54_0)
def v57_0 : Nat := (v49_0 ^^^ v56_0)
def v58_0 : Nat := (v49_0 &&& v56_0)
def v59_0 : Nat := (v51_0 ^^^ v9_0)
def v60_0 : Nat := (v51_0 &&& v9_0)
def v61_0 : Nat := (v53_0 ^^^ v60_0)
def v62_0 : Nat := (v53_0 &&& v60_0)
def v63_0 : Nat := (v55_0 ^^^ v62_0)
def v64_0 : Nat := (v55_0 &&& v62_0)
def v65_0 : Nat := (v57_0 ^^^ v64_0)
def v66_0 : Nat := (v57_0 &&& v64_0)
def v67_0 : Nat := (v59_0 ^^^ v10_0)
def v68_0 : Nat := (v59_0 &&& v10_0)
def v69_0 : Nat := (v61_0 ^^^ v68_0)
def v70_0 : Nat := (v61_0 &&& v68_0)
def v71_0 : Nat := (v63_0 ^^^ v70_0)
def v72_0 : Nat := (v63_0 &&& v70_0)
def v73_0 : Nat := (v65_0 ^^^ v72_0)
def v74_0 : Nat := (v65_0 &&& v72_0)
def v75_0 : Nat := v67_0
def v75_1 : Nat := v69_0
def v75_2 : Nat := v71_0
def v75_3 : Nat := v73_0
def v76_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v77_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v78_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v77_0)
def v79_0 : Nat := ((v2_0 ^^^ v2_0) &&& v77_0)
def v80_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v79_0)
def v81_0 : Nat := ((v2_0 ^^^ v2_0) &&& v79_0)
def v82_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v81_0)
def v83_0 : Nat := ((v2_0 ^^^ v2_0) &&& v81_0)
def v84_0 : Nat := (v76_0 ^^^ (v2_0 ^^^ v4_0))
def v85_0 : Nat := (v76_0 &&& (v2_0 ^^^ v4_0))
def v86_0 : Nat := (v78_0 ^^^ v85_0)
def v87_0 : Nat := (v78_0 &&& v85_0)
def v88_0 : Nat := (v80_0 ^^^ v87_0)
def v89_0 : Nat := (v80_0 &&& v87_0)
def v90_0 : Nat := (v82_0 ^^^ v89_0)
def v91_0 : Nat := (v82_0 &&& v89_0)
def v92_0 : Nat := (v84_0 ^^^ v5_0)
def v93_0 : Nat := (v84_0 &&& v5_0)
def v94_0 : Nat := (v86_0 ^^^ v93_0)
def v95_0 : Nat := (v86_0 &&& v93_0)
def v96_0 : Nat := (v88_0 ^^^ v95_0)
def v97_0 : Nat := (v88_0 &&& v95_0)
def v98_0 : Nat := (v90_0 ^^^ v97_0)
def v99_0 : Nat := (v90_0 &&& v97_0)
def v100_0 : Nat := (v92_0 ^^^ (v2_0 ^^^ v6_0))
def v101_0 : Nat := (v92_0 &&& (v2_0 ^^^ v6_0))
def v102_0 : Nat := (v94_0 ^^^ v101_0)
def v103_0 : Nat := (v94_0 &&& v101_0)
def v104_0 : Nat := (v96_0 ^^^ v103_0)
def v105_0 : Nat := (v96_0 &&& v103_0)
def v106_0 : Nat := (v98_0 ^^^ v105_0)
def v107_0 : Nat := (v98_0 &&& v105_0)
def v108_0 : Nat := (v100_0 ^^^ v7_0)
def v109_0 : Nat := (v100_0 &&& v7_0)
def v110_0 : Nat := (v102_0 ^^^ v109_0)
def v111_0 : Nat := (v102_0 &&& v109_0)
def v112_0 : Nat := (v104_0 ^^^ v111_0)
def v113_0 : Nat := (v104_0 &&& v111_0)
def v114_0 : Nat := (v106_0 ^^^ v113_0)
def v115_0 : Nat := (v106_0 &&& v113_0)
def v116_0 : Nat := (v108_0 ^^^ (v2_0 ^^^ v8_0))
def v117_0 : Nat := (v108_0 &&& (v2_0 ^^^ v8_0))
def v118_0 : Nat := (v110_0 ^^^ v117_0)
def v119_0 : Nat := (v110_0 &&& v117_0)
def v120_0 : Nat := (v112_0 ^^^ v119_0)
def v121_0 : Nat := (v112_0 &&& v119_0)
def v122_0 : Nat := (v114_0 ^^^ v121_0)
def v123_0 : Nat := (v114_0 &&& v121_0)
def v124_0 : Nat := (v116_0 ^^^ v9_0)
def v125_0 : Nat := (v116_0 &&& v9_0)
def v126_0 : Nat := (v118_0 ^^^ v125_0)
def v127_0 : Nat := (v118_0 &&& v125_0)
def v128_0 : Nat := (v120_0 ^^^ v127_0)
def v129_0 : Nat := (v120_0 &&& v127_0)
def v130_0 : Nat := (v122_0 ^^^ v129_0)
def v131_0 : Nat := (v122_0 &&& v129_0)
def v132_0 : Nat := (v124_0 ^^^ (v2_0 ^^^ v10_0))
def v133_0 : Nat := (v124_0 &&& (v2_0 ^^^ v10_0))
def v134_0 : Nat := (v126_0 ^^^ v133_0)
def v135_0 : Nat := (v126_0 &&& v133_0)
def v136_0 : Nat := (v128_0 ^^^ v135_0)
def v137_0 : Nat := (v128_0 &&& v135_0)
def v138_0 : Nat := (v130_0 ^^^ v137_0)
def v139_0 : Nat := (v130_0 &&& v137_0)
def v140_0 : Nat := v132_0
def v140_1 : Nat := v134_0
def v140_2 : Nat := v136_0
def v140_3 : Nat := v138_0
def v141_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v142_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v143_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v142_0)
def v144_0 : Nat := ((v2_0 ^^^ v2_0) &&& v142_0)
def v145_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v144_0)
def v146_0 : Nat := ((v2_0 ^^^ v2_0) &&& v144_0)
def v147_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v146_0)
def v148_0 : Nat := ((v2_0 ^^^ v2_0) &&& v146_0)
def v149_0 : Nat := (v141_0 ^^^ v4_0)
def v150_0 : Nat := (v141_0 &&& v4_0)
def v151_0 : Nat := (v143_0 ^^^ v150_0)
def v152_0 : Nat := (v143_0 &&& v150_0)
def v153_0 : Nat := (v145_0 ^^^ v152_0)
def v154_0 : Nat := (v145_0 &&& v152_0)
def v155_0 : Nat := (v147_0 ^^^ v154_0)
def v156_0 : Nat := (v147_0 &&& v154_0)
def v157_0 : Nat := (v149_0 ^^^ (v2_0 ^^^ v5_0))
def v158_0 : Nat := (v149_0 &&& (v2_0 ^^^ v5_0))
def v159_0 : Nat := (v151_0 ^^^ v158_0)
def v160_0 : Nat := (v151_0 &&& v158_0)
def v161_0 : Nat := (v153_0 ^^^ v160_0)
def v162_0 : Nat := (v153_0 &&& v160_0)
def v163_0 : Nat := (v155_0 ^^^ v162_0)
def v164_0 : Nat := (v155_0 &&& v162_0)
def v165_0 : Nat := (v157_0 ^^^ (v2_0 ^^^ v6_0))
def v166_0 : Nat := (v157_0 &&& (v2_0 ^^^ v6_0))
def v167_0 : Nat := (v159_0 ^^^ v166_0)
def v168_0 : Nat := (v159_0 &&& v166_0)
def v169_0 : Nat := (v161_0 ^^^ v168_0)
def v170_0 : Nat := (v161_0 &&& v168_0)
def v171_0 : Nat := (v163_0 ^^^ v170_0)
def v172_0 : Nat := (v163_0 &&& v170_0)
def v173_0 : Nat := (v165_0 ^^^ v7_0)
def v174_0 : Nat := (v165_0 &&& v7_0)
def v175_0 : Nat := (v167_0 ^^^ v174_0)
def v176_0 : Nat := (v167_0 &&& v174_0)
def v177_0 : Nat := (v169_0 ^^^ v176_0)
def v178_0 : Nat := (v169_0 &&& v176_0)
def v179_0 : Nat := (v171_0 ^^^ v178_0)
def v180_0 : Nat := (v171_0 &&& v178_0)
def v181_0 : Nat := (v173_0 ^^^ v8_0)
def v182_0 : Nat := (v173_0 &&& v8_0)
def v183_0 : Nat := (v175_0 ^^^ v182_0)
def v184_0 : Nat := (v175_0 &&& v182_0)
def v185_0 : Nat := (v177_0 ^^^ v184_0)
def v186_0 : Nat := (v177_0 &&& v184_0)
def v187_0 : Nat := (v179_0 ^^^ v186_0)
def v188_0 : Nat := (v179_0 &&& v186_0)
def v189_0 : Nat := (v181_0 ^^^ (v2_0 ^^^ v9_0))
def v190_0 : Nat := (v181_0 &&& (v2_0 ^^^ v9_0))
def v191_0 : Nat := (v183_0 ^^^ v190_0)
def v192_0 : Nat := (v183_0 &&& v190_0)
def v193_0 : Nat := (v185_0 ^^^ v192_0)
def v194_0 : Nat := (v185_0 &&& v192_0)
def v195_0 : Nat := (v187_0 ^^^ v194_0)
def v196_0 : Nat := (v187_0 &&& v194_0)
def v197_0 : Nat := (v189_0 ^^^ (v2_0 ^^^ v10_0))
def v198_0 : Nat := (v189_0 &&& (v2_0 ^^^ v10_0))
def v199_0 : Nat := (v191_0 ^^^ v198_0)
def v200_0 : Nat := (v191_0 &&& v198_0)
def v201_0 : Nat := (v193_0 ^^^ v200_0)
def v202_0 : Nat := (v193_0 &&& v200_0)
def v203_0 : Nat := (v195_0 ^^^ v202_0)
def v204_0 : Nat := (v195_0 &&& v202_0)
def v205_0 : Nat := v197_0
def v205_1 : Nat := v199_0
def v205_2 : Nat := v201_0
def v205_3 : Nat := v203_0
def v206_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v207_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v208_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v207_0)
def v209_0 : Nat := ((v2_0 ^^^ v2_0) &&& v207_0)
def v210_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v209_0)
def v211_0 : Nat := ((v2_0 ^^^ v2_0) &&& v209_0)
def v212_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v211_0)
def v213_0 : Nat := ((v2_0 ^^^ v2_0) &&& v211_0)
def v214_0 : Nat := (v206_0 ^^^ (v2_0 ^^^ v4_0))
def v215_0 : Nat := (v206_0 &&& (v2_0 ^^^ v4_0))
def v216_0 : Nat := (v208_0 ^^^ v215_0)
def v217_0 : Nat := (v208_0 &&& v215_0)
def v218_0 : Nat := (v210_0 ^^^ v217_0)
def v219_0 : Nat := (v210_0 &&& v217_0)
def v220_0 : Nat := (v212_0 ^^^ v219_0)
def v221_0 : Nat := (v212_0 &&& v219_0)
def v222_0 : Nat := (v214_0 ^^^ (v2_0 ^^^ v5_0))
def v223_0 : Nat := (v214_0 &&& (v2_0 ^^^ v5_0))
def v224_0 : Nat := (v216_0 ^^^ v223_0)
def v225_0 : Nat := (v216_0 &&& v223_0)
def v226_0 : Nat := (v218_0 ^^^ v225_0)
def v227_0 : Nat := (v218_0 &&& v225_0)
def v228_0 : Nat := (v220_0 ^^^ v227_0)
def v229_0 : Nat := (v220_0 &&& v227_0)
def v230_0 : Nat := (v222_0 ^^^ v6_0)
def v231_0 : Nat := (v222_0 &&& v6_0)
def v232_0 : Nat := (v224_0 ^^^ v231_0)
def v233_0 : Nat := (v224_0 &&& v231_0)
def v234_0 : Nat := (v226_0 ^^^ v233_0)
def v235_0 : Nat := (v226_0 &&& v233_0)
def v236_0 : Nat := (v228_0 ^^^ v235_0)
def v237_0 : Nat := (v228_0 &&& v235_0)
def v238_0 : Nat := (v230_0 ^^^ v7_0)
def v239_0 : Nat := (v230_0 &&& v7_0)
def v240_0 : Nat := (v232_0 ^^^ v239_0)
def v241_0 : Nat := (v232_0 &&& v239_0)
def v242_0 : Nat := (v234_0 ^^^ v241_0)
def v243_0 : Nat := (v234_0 &&& v241_0)
def v244_0 : Nat := (v236_0 ^^^ v243_0)
def v245_0 : Nat := (v236_0 &&& v243_0)
def v246_0 : Nat := (v238_0 ^^^ (v2_0 ^^^ v8_0))
def v247_0 : Nat := (v238_0 &&& (v2_0 ^^^ v8_0))
def v248_0 : Nat := (v240_0 ^^^ v247_0)
def v249_0 : Nat := (v240_0 &&& v247_0)
def v250_0 : Nat := (v242_0 ^^^ v249_0)
def v251_0 : Nat := (v242_0 &&& v249_0)
def v252_0 : Nat := (v244_0 ^^^ v251_0)
def v253_0 : Nat := (v244_0 &&& v251_0)
def v254_0 : Nat := (v246_0 ^^^ (v2_0 ^^^ v9_0))
def v255_0 : Nat := (v246_0 &&& (v2_0 ^^^ v9_0))
def v256_0 : Nat := (v248_0 ^^^ v255_0)
def v257_0 : Nat := (v248_0 &&& v255_0)
def v258_0 : Nat := (v250_0 ^^^ v257_0)
def v259_0 : Nat := (v250_0 &&& v257_0)
def v260_0 : Nat := (v252_0 ^^^ v259_0)
def v261_0 : Nat := (v252_0 &&& v259_0)
def v262_0 : Nat := (v254_0 ^^^ v10_0)
def v263_0 : Nat := (v254_0 &&& v10_0)
def v264_0 : Nat := (v256_0 ^^^ v263_0)
def v265_0 : Nat := (v256_0 &&& v263_0)
def v266_0 : Nat := (v258_0 ^^^ v265_0)
def v267_0 : Nat := (v258_0 &&& v265_0)
def v268_0 : Nat := (v260_0 ^^^ v267_0)
def v269_0 : Nat := (v260_0 &&& v267_0)
def v270_0 : Nat := v262_0
def v270_1 : Nat := v264_0
def v270_2 : Nat := v266_0
def v270_3 : Nat := v268_0
def v271_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v272_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v273_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v272_0)
def v274_0 : Nat := ((v2_0 ^^^ v2_0) &&& v272_0)
def v275_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v274_0)
def v276_0 : Nat := ((v2_0 ^^^ v2_0) &&& v274_0)
def v277_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v276_0)
def v278_0 : Nat := ((v2_0 ^^^ v2_0) &&& v276_0)
def v279_0 : Nat := (v271_0 ^^^ v4_0)
def v280_0 : Nat := (v271_0 &&& v4_0)
def v281_0 : Nat := (v273_0 ^^^ v280_0)
def v282_0 : Nat := (v273_0 &&& v280_0)
def v283_0 : Nat := (v275_0 ^^^ v282_0)
def v284_0 : Nat := (v275_0 &&& v282_0)
def v285_0 : Nat := (v277_0 ^^^ v284_0)
def v286_0 : Nat := (v277_0 &&& v284_0)
def v287_0 : Nat := (v279_0 ^^^ v5_0)
def v288_0 : Nat := (v279_0 &&& v5_0)
def v289_0 : Nat := (v281_0 ^^^ v288_0)
def v290_0 : Nat := (v281_0 &&& v288_0)
def v291_0 : Nat := (v283_0 ^^^ v290_0)
def v292_0 : Nat := (v283_0 &&& v290_0)
def v293_0 : Nat := (v285_0 ^^^ v292_0)
def v294_0 : Nat := (v285_0 &&& v292_0)
def v295_0 : Nat := (v287_0 ^^^ v6_0)
def v296_0 : Nat := (v287_0 &&& v6_0)
def v297_0 : Nat := (v289_0 ^^^ v296_0)
def v298_0 : Nat := (v289_0 &&& v296_0)
def v299_0 : Nat := (v291_0 ^^^ v298_0)
def v300_0 : Nat := (v291_0 &&& v298_0)
def v301_0 : Nat := (v293_0 ^^^ v300_0)
def v302_0 : Nat := (v293_0 &&& v300_0)
def v303_0 : Nat := (v295_0 ^^^ (v2_0 ^^^ v7_0))
def v304_0 : Nat := (v295_0 &&& (v2_0 ^^^ v7_0))
def v305_0 : Nat := (v297_0 ^^^ v304_0)
def v306_0 : Nat := (v297_0 &&& v304_0)
def v307_0 : Nat := (v299_0 ^^^ v306_0)
def v308_0 : Nat := (v299_0 &&& v306_0)
def v309_0 : Nat := (v301_0 ^^^ v308_0)
def v310_0 : Nat := (v301_0 &&& v308_0)
def v311_0 : Nat := (v303_0 ^^^ (v2_0 ^^^ v8_0))
def v312_0 : Nat := (v303_0 &&& (v2_0 ^^^ v8_0))
def v313_0 : Nat := (v305_0 ^^^ v312_0)
def v314_0 : Nat := (v305_0 &&& v312_0)
def v315_0 : Nat := (v307_0 ^^^ v314_0)
def v316_0 : Nat := (v307_0 &&& v314_0)
def v317_0 : Nat := (v309_0 ^^^ v316_0)
def v318_0 : Nat := (v309_0 &&& v316_0)
def v319_0 : Nat := (v311_0 ^^^ (v2_0 ^^^ v9_0))
def v320_0 : Nat := (v311_0 &&& (v2_0 ^^^ v9_0))
def v321_0 : Nat := (v313_0 ^^^ v320_0)
def v322_0 : Nat := (v313_0 &&& v320_0)
def v323_0 : Nat := (v315_0 ^^^ v322_0)
def v324_0 : Nat := (v315_0 &&& v322_0)
def v325_0 : Nat := (v317_0 ^^^ v324_0)
def v326_0 : Nat := (v317_0 &&& v324_0)
def v327_0 : Nat := (v319_0 ^^^ (v2_0 ^^^ v10_0))
def v328_0 : Nat := (v319_0 &&& (v2_0 ^^^ v10_0))
def v329_0 : Nat := (v321_0 ^^^ v328_0)
def v330_0 : Nat := (v321_0 &&& v328_0)
def v331_0 : Nat := (v323_0 ^^^ v330_0)
def v332_0 : Nat := (v323_0 &&& v330_0)
def v333_0 : Nat := (v325_0 ^^^ v332_0)
def v334_0 : Nat := (v325_0 &&& v332_0)
def v335_0 : Nat := v327_0
def v335_1 : Nat := v329_0
def v335_2 : Nat := v331_0
def v335_3 : Nat := v333_0
def v336_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v337_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v338_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v337_0)
def v339_0 : Nat := ((v2_0 ^^^ v2_0) &&& v337_0)
def v340_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v339_0)
def v341_0 : Nat := ((v2_0 ^^^ v2_0) &&& v339_0)
def v342_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v341_0)
def v343_0 : Nat := ((v2_0 ^^^ v2_0) &&& v341_0)
def v344_0 : Nat := (v336_0 ^^^ (v2_0 ^^^ v4_0))
def v345_0 : Nat := (v336_0 &&& (v2_0 ^^^ v4_0))
def v346_0 : Nat := (v338_0 ^^^ v345_0)
def v347_0 : Nat := (v338_0 &&& v345_0)
def v348_0 : Nat := (v340_0 ^^^ v347_0)
def v349_0 : Nat := (v340_0 &&& v347_0)
def v350_0 : Nat := (v342_0 ^^^ v349_0)
def v351_0 : Nat := (v342_0 &&& v349_0)
def v352_0 : Nat := (v344_0 ^^^ v5_0)
def v353_0 : Nat := (v344_0 &&& v5_0)
def v354_0 : Nat := (v346_0 ^^^ v353_0)
def v355_0 : Nat := (v346_0 &&& v353_0)
def v356_0 : Nat := (v348_0 ^^^ v355_0)
def v357_0 : Nat := (v348_0 &&& v355_0)
def v358_0 : Nat := (v350_0 ^^^ v357_0)
def v359_0 : Nat := (v350_0 &&& v357_0)
def v360_0 : Nat := (v352_0 ^^^ (v2_0 ^^^ v6_0))
def v361_0 : Nat := (v352_0 &&& (v2_0 ^^^ v6_0))
def v362_0 : Nat := (v354_0 ^^^ v361_0)
def v363_0 : Nat := (v354_0 &&& v361_0)
def v364_0 : Nat := (v356_0 ^^^ v363_0)
def v365_0 : Nat := (v356_0 &&& v363_0)
def v366_0 : Nat := (v358_0 ^^^ v365_0)
def v367_0 : Nat := (v358_0 &&& v365_0)
def v368_0 : Nat := (v360_0 ^^^ (v2_0 ^^^ v7_0))
def v369_0 : Nat := (v360_0 &&& (v2_0 ^^^ v7_0))
def v370_0 : Nat := (v362_0 ^^^ v369_0)
def v371_0 : Nat := (v362_0 &&& v369_0)
def v372_0 : Nat := (v364_0 ^^^ v371_0)
def v373_0 : Nat := (v364_0 &&& v371_0)
def v374_0 : Nat := (v366_0 ^^^ v373_0)
def v375_0 : Nat := (v366_0 &&& v373_0)
def v376_0 : Nat := (v368_0 ^^^ v8_0)
def v377_0 : Nat := (v368_0 &&& v8_0)
def v378_0 : Nat := (v370_0 ^^^ v377_0)
def v379_0 : Nat := (v370_0 &&& v377_0)
def v380_0 : Nat := (v372_0 ^^^ v379_0)
def v381_0 : Nat := (v372_0 &&& v379_0)
def v382_0 : Nat := (v374_0 ^^^ v381_0)
def v383_0 : Nat := (v374_0 &&& v381_0)
def v384_0 : Nat := (v376_0 ^^^ (v2_0 ^^^ v9_0))
def v385_0 : Nat := (v376_0 &&& (v2_0 ^^^ v9_0))
def v386_0 : Nat := (v378_0 ^^^ v385_0)
def v387_0 : Nat := (v378_0 &&& v385_0)
def v388_0 : Nat := (v380_0 ^^^ v387_0)
def v389_0 : Nat := (v380_0 &&& v387_0)
def v390_0 : Nat := (v382_0 ^^^ v389_0)
def v391_0 : Nat := (v382_0 &&& v389_0)
def v392_0 : Nat := (v384_0 ^^^ v10_0)
def v393_0 : Nat := (v384_0 &&& v10_0)
def v394_0 : Nat := (v386_0 ^^^ v393_0)
def v395_0 : Nat := (v386_0 &&& v393_0)
def v396_0 : Nat := (v388_0 ^^^ v395_0)
def v397_0 : Nat := (v388_0 &&& v395_0)
def v398_0 : Nat := (v390_0 ^^^ v397_0)
def v399_0 : Nat := (v390_0 &&& v397_0)
def v400_0 : Nat := v392_0
def v400_1 : Nat := v394_0
def v400_2 : Nat := v396_0
def v400_3 : Nat := v398_0
def v401_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v402_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v403_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v402_0)
def v404_0 : Nat := ((v2_0 ^^^ v2_0) &&& v402_0)
def v405_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v404_0)
def v406_0 : Nat := ((v2_0 ^^^ v2_0) &&& v404_0)
def v407_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v406_0)
def v408_0 : Nat := ((v2_0 ^^^ v2_0) &&& v406_0)
def v409_0 : Nat := (v401_0 ^^^ v4_0)
def v410_0 : Nat := (v401_0 &&& v4_0)
def v411_0 : Nat := (v403_0 ^^^ v410_0)
def v412_0 : Nat := (v403_0 &&& v410_0)
def v413_0 : Nat := (v405_0 ^^^ v412_0)
def v414_0 : Nat := (v405_0 &&& v412_0)
def v415_0 : Nat := (v407_0 ^^^ v414_0)
def v416_0 : Nat := (v407_0 &&& v414_0)
def v417_0 : Nat := (v409_0 ^^^ (v2_0 ^^^ v5_0))
def v418_0 : Nat := (v409_0 &&& (v2_0 ^^^ v5_0))
def v419_0 : Nat := (v411_0 ^^^ v418_0)
def v420_0 : Nat := (v411_0 &&& v418_0)
def v421_0 : Nat := (v413_0 ^^^ v420_0)
def v422_0 : Nat := (v413_0 &&& v420_0)
def v423_0 : Nat := (v415_0 ^^^ v422_0)
def v424_0 : Nat := (v415_0 &&& v422_0)
def v425_0 : Nat := (v417_0 ^^^ (v2_0 ^^^ v6_0))
def v426_0 : Nat := (v417_0 &&& (v2_0 ^^^ v6_0))
def v427_0 : Nat := (v419_0 ^^^ v426_0)
def v428_0 : Nat := (v419_0 &&& v426_0)
def v429_0 : Nat := (v421_0 ^^^ v428_0)
def v430_0 : Nat := (v421_0 &&& v428_0)
def v431_0 : Nat := (v423_0 ^^^ v430_0)
def v432_0 : Nat := (v423_0 &&& v430_0)
def v433_0 : Nat := (v425_0 ^^^ (v2_0 ^^^ v7_0))
def v434_0 : Nat := (v425_0 &&& (v2_0 ^^^ v7_0))
def v435_0 : Nat := (v427_0 ^^^ v434_0)
def v436_0 : Nat := (v427_0 &&& v434_0)
def v437_0 : Nat := (v429_0 ^^^ v436_0)
def v438_0 : Nat := (v429_0 &&& v436_0)
def v439_0 : Nat := (v431_0 ^^^ v438_0)
def v440_0 : Nat := (v431_0 &&& v438_0)
def v441_0 : Nat := (v433_0 ^^^ (v2_0 ^^^ v8_0))
def v442_0 : Nat := (v433_0 &&& (v2_0 ^^^ v8_0))
def v443_0 : Nat := (v435_0 ^^^ v442_0)
def v444_0 : Nat := (v435_0 &&& v442_0)
def v445_0 : Nat := (v437_0 ^^^ v444_0)
def v446_0 : Nat := (v437_0 &&& v444_0)
def v447_0 : Nat := (v439_0 ^^^ v446_0)
def v448_0 : Nat := (v439_0 &&& v446_0)
def v449_0 : Nat := (v441_0 ^^^ v9_0)
def v450_0 : Nat := (v441_0 &&& v9_0)
def v451_0 : Nat := (v443_0 ^^^ v450_0)
def v452_0 : Nat := (v443_0 &&& v450_0)
def v453_0 : Nat := (v445_0 ^^^ v452_0)
def v454_0 : Nat := (v445_0 &&& v452_0)
def v455_0 : Nat := (v447_0 ^^^ v454_0)
def v456_0 : Nat := (v447_0 &&& v454_0)
def v457_0 : Nat := (v449_0 ^^^ v10_0)
def v458_0 : Nat := (v449_0 &&& v10_0)
def v459_0 : Nat := (v451_0 ^^^ v458_0)
def v460_0 : Nat := (v451_0 &&& v458_0)
def v461_0 : Nat := (v453_0 ^^^ v460_0)
def v462_0 : Nat := (v453_0 &&& v460_0)
def v463_0 : Nat := (v455_0 ^^^ v462_0)
def v464_0 : Nat := (v455_0 &&& v462_0)
def v465_0 : Nat := v457_0
def v465_1 : Nat := v459_0
def v465_2 : Nat := v461_0
def v465_3 : Nat := v463_0
def v466_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v3_0)
def v467_0 : Nat := ((v2_0 ^^^ v2_0) &&& v3_0)
def v468_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v467_0)
def v469_0 : Nat := ((v2_0 ^^^ v2_0) &&& v467_0)
def v470_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v469_0)
def v471_0 : Nat := ((v2_0 ^^^ v2_0) &&& v469_0)
def v472_0 : Nat := ((v2_0 ^^^ v2_0) ^^^ v471_0)
def v473_0 : Nat := ((v2_0 ^^^ v2_0) &&& v471_0)
def v474_0 : Nat := (v466_0 ^^^ (v2_0 ^^^ v4_0))
def v475_0 : Nat := (v466_0 &&& (v2_0 ^^^ v4_0))
def v476_0 : Nat := (v468_0 ^^^ v475_0)
def v477_0 : Nat := (v468_0 &&& v475_0)
def v478_0 : Nat := (v470_0 ^^^ v477_0)
def v479_0 : Nat := (v470_0 &&& v477_0)
def v480_0 : Nat := (v472_0 ^^^ v479_0)
def v481_0 : Nat := (v472_0 &&& v479_0)
def v482_0 : Nat := (v474_0 ^^^ (v2_0 ^^^ v5_0))
def v483_0 : Nat := (v474_0 &&& (v2_0 ^^^ v5_0))
def v484_0 : Nat := (v476_0 ^^^ v483_0)
def v485_0 : Nat := (v476_0 &&& v483_0)
def v486_0 : Nat := (v478_0 ^^^ v485_0)
def v487_0 : Nat := (v478_0 &&& v485_0)
def v488_0 : Nat := (v480_0 ^^^ v487_0)
def v489_0 : Nat := (v480_0 &&& v487_0)
def v490_0 : Nat := (v482_0 ^^^ v6_0)
def v491_0 : Nat := (v482_0 &&& v6_0)
def v492_0 : Nat := (v484_0 ^^^ v491_0)
def v493_0 : Nat := (v484_0 &&& v491_0)
def v494_0 : Nat := (v486_0 ^^^ v493_0)
def v495_0 : Nat := (v486_0 &&& v493_0)
def v496_0 : Nat := (v488_0 ^^^ v495_0)
def v497_0 : Nat := (v488_0 &&& v495_0)
def v498_0 : Nat := (v490_0 ^^^ (v2_0 ^^^ v7_0))
def v499_0 : Nat := (v490_0 &&& (v2_0 ^^^ v7_0))
def v500_0 : Nat := (v492_0 ^^^ v499_0)
def v501_0 : Nat := (v492_0 &&& v499_0)
def v502_0 : Nat := (v494_0 ^^^ v501_0)
def v503_0 : Nat := (v494_0 &&& v501_0)
def v504_0 : Nat := (v496_0 ^^^ v503_0)
def v505_0 : Nat := (v496_0 &&& v503_0)
def v506_0 : Nat := (v498_0 ^^^ v8_0)
def v507_0 : Nat := (v498_0 &&& v8_0)
def v508_0 : Nat := (v500_0 ^^^ v507_0)
def v509_0 : Nat := (v500_0 &&& v507_0)
def v510_0 : Nat := (v502_0 ^^^ v509_0)
def v511_0 : Nat := (v502_0 &&& v509_0)
def v512_0 : Nat := (v504_0 ^^^ v511_0)
def v513_0 : Nat := (v504_0 &&& v511_0)
def v514_0 : Nat := (v506_0 ^^^ v9_0)
def v515_0 : Nat := (v506_0 &&& v9_0)
def v516_0 : Nat := (v508_0 ^^^ v515_0)
def v517_0 : Nat := (v508_0 &&& v515_0)
def v518_0 : Nat := (v510_0 ^^^ v517_0)
def v519_0 : Nat := (v510_0 &&& v517_0)
def v520_0 : Nat := (v512_0 ^^^ v519_0)
def v521_0 : Nat := (v512_0 &&& v519_0)
def v522_0 : Nat := (v514_0 ^^^ (v2_0 ^^^ v10_0))
def v523_0 : Nat := (v514_0 &&& (v2_0 ^^^ v10_0))
def v524_0 : Nat := (v516_0 ^^^ v523_0)
def v525_0 : Nat := (v516_0 &&& v523_0)
def v526_0 : Nat := (v518_0 ^^^ v525_0)
def v527_0 : Nat := (v518_0 &&& v525_0)
def v528_0 : Nat := (v520_0 ^^^ v527_0)
def v529_0 : Nat := (v520_0 &&& v527_0)
def v530_0 : Nat := v522_0
def v530_1 : Nat := v524_0
def v530_2 : Nat := v526_0
def v530_3 : Nat := v528_0
theorem j0 : covers 3 [v75_0,v75_1,v75_2,v75_3,v140_0,v140_1,v140_2,v140_3,v205_0,v205_1,v205_2,v205_3,v270_0,v270_1,v270_2,v270_3,v335_0,v335_1,v335_2,v335_3,v400_0,v400_1,v400_2,v400_3,v465_0,v465_1,v465_2,v465_3] [v530_0,v530_1,v530_2,v530_3] = false := by decide +kernel
theorem j1 : covers 3 [v530_0,v530_1,v530_2,v530_3] [v3_0] = true := by decide +kernel
def v533_0 : Nat := 0
theorem j2 : (force 3 [v2_0] 1 (v67_0 ^^^ v533_0) == 1) = true := by decide +kernel
def v535_0 : Nat := 0
theorem j3 : (force 3 [v2_0] 1 (v69_0 ^^^ v535_0) == 1) = true := by decide +kernel
def v537_0 : Nat := 3
theorem j4 : (force 3 [v2_0] 1 (v71_0 ^^^ v537_0) == 1) = true := by decide +kernel
def v539_0 : Nat := 0
theorem j5 : (force 3 [v2_0] 1 (v73_0 ^^^ v539_0) == 1) = true := by decide +kernel
def v541_0 : Nat := 0
theorem j6 : (force 3 [v2_0] 1 (v132_0 ^^^ v541_0) == 1) = true := by decide +kernel
def v543_0 : Nat := 0
theorem j7 : (force 3 [v2_0] 1 (v134_0 ^^^ v543_0) == 1) = true := by decide +kernel
def v545_0 : Nat := 3
theorem j8 : (force 3 [v2_0] 1 (v136_0 ^^^ v545_0) == 1) = true := by decide +kernel
def v547_0 : Nat := 0
theorem j9 : (force 3 [v2_0] 1 (v138_0 ^^^ v547_0) == 1) = true := by decide +kernel
def v549_0 : Nat := 0
theorem j10 : (force 3 [v2_0] 1 (v197_0 ^^^ v549_0) == 1) = true := by decide +kernel
def v551_0 : Nat := 0
theorem j11 : (force 3 [v2_0] 1 (v199_0 ^^^ v551_0) == 1) = true := by decide +kernel
def v553_0 : Nat := 3
theorem j12 : (force 3 [v2_0] 1 (v201_0 ^^^ v553_0) == 1) = true := by decide +kernel
def v555_0 : Nat := 0
theorem j13 : (force 3 [v2_0] 1 (v203_0 ^^^ v555_0) == 1) = true := by decide +kernel
def v557_0 : Nat := 0
theorem j14 : (force 3 [v2_0] 1 (v262_0 ^^^ v557_0) == 1) = true := by decide +kernel
def v559_0 : Nat := 0
theorem j15 : (force 3 [v2_0] 1 (v264_0 ^^^ v559_0) == 1) = true := by decide +kernel
def v561_0 : Nat := 3
theorem j16 : (force 3 [v2_0] 1 (v266_0 ^^^ v561_0) == 1) = true := by decide +kernel
def v563_0 : Nat := 0
theorem j17 : (force 3 [v2_0] 1 (v268_0 ^^^ v563_0) == 1) = true := by decide +kernel
def v565_0 : Nat := 0
theorem j18 : (force 3 [v2_0] 1 (v327_0 ^^^ v565_0) == 1) = true := by decide +kernel
def v567_0 : Nat := 0
theorem j19 : (force 3 [v2_0] 1 (v329_0 ^^^ v567_0) == 1) = true := by decide +kernel
def v569_0 : Nat := 3
theorem j20 : (force 3 [v2_0] 1 (v331_0 ^^^ v569_0) == 1) = true := by decide +kernel
def v571_0 : Nat := 0
theorem j21 : (force 3 [v2_0] 1 (v333_0 ^^^ v571_0) == 1) = true := by decide +kernel
def v573_0 : Nat := 0
theorem j22 : (force 3 [v2_0] 1 (v392_0 ^^^ v573_0) == 1) = true := by decide +kernel
def v575_0 : Nat := 0
theorem j23 : (force 3 [v2_0] 1 (v394_0 ^^^ v575_0) == 1) = true := by decide +kernel
def v577_0 : Nat := 3
theorem j24 : (force 3 [v2_0] 1 (v396_0 ^^^ v577_0) == 1) = true := by decide +kernel
def v579_0 : Nat := 0
theorem j25 : (force 3 [v2_0] 1 (v398_0 ^^^ v579_0) == 1) = true := by decide +kernel
def v581_0 : Nat := 0
theorem j26 : (force 3 [v2_0] 1 (v457_0 ^^^ v581_0) == 1) = true := by decide +kernel
def v583_0 : Nat := 0
theorem j27 : (force 3 [v2_0] 1 (v459_0 ^^^ v583_0) == 1) = true := by decide +kernel
def v585_0 : Nat := 3
theorem j28 : (force 3 [v2_0] 1 (v461_0 ^^^ v585_0) == 1) = true := by decide +kernel
def v587_0 : Nat := 0
theorem j29 : (force 3 [v2_0] 1 (v463_0 ^^^ v587_0) == 1) = true := by decide +kernel
def v589_0 : Nat := 0
theorem j30 : (force 3 [v2_0] 1 (v522_0 ^^^ v589_0) == 1) = true := by decide +kernel
def v591_0 : Nat := 0
theorem j31 : (force 3 [v2_0] 1 (v524_0 ^^^ v591_0) == 1) = true := by decide +kernel
def v593_0 : Nat := 0
theorem j32 : (force 3 [v2_0] 1 (v526_0 ^^^ v593_0) == 1) = true := by decide +kernel
def v595_0 : Nat := 2
theorem j33 : (force 3 [v2_0] 1 (v528_0 ^^^ v595_0) == 1) = true := by decide +kernel
end Sf6b4a232272f2f6750da0b9ea4d737c85687470940bc2727b72a2e881aa767af
namespace S9abb5ada2b15bf02aadcb45e2a7abf21e0e57ec07039993ba41d2f3f1ac12e12
def v4_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v5_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v5_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v5_2 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v5_3 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v5_4 : Nat := 0xff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v5_5 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000
def v5_6 : Nat := 0xffffff0000000000000000ffffffffffffffff0000000000000000
def v5_7 : Nat := 0xffffffffffffffffffffff00000000000000000000000000000000
def v6_0 : Nat := 0xb9186699946e79966685e4565a99995a9a569995a9a95666a5656a
def v6_1 : Nat := 0xeabd0dc56ac5a94a30d2a6e27893548b33e7c6878f3665b026798c
def v6_2 : Nat := 0xd74037125d302a730500a6c568cde717ccfa10c6b33c694533a1b0
def v6_3 : Nat := 0x10413b1c61043bb3c610e7fb74eefbec3f3c1cf77cc381863bce00
def v6_4 : Nat := 0xe79e421b8e79cc23b8e738827b0082082f8018e7bef80e38c00000
def v6_5 : Nat := 0xfbefbce00fbef3cc00fbcf3c800f3cf3c000e30800000000000000
def v7_0 : Nat := 0xa95a91a9556517e17aa85a95a9547e55946ea85a91a9557a56e56a
def v7_1 : Nat := 0xce631ede2996270c88309ce63197b09a9a47df2329ce688864798c
def v7_2 : Nat := 0x1862b1e851822e1e8d28be46d98c611882f2ebad8bf4614d6321b0
def v7_3 : Nat := 0xeb8d8bb46e3adcb74edb71f8e5a2cbe03d34b5de7403818e6b4e00
def v7_4 : Nat := 0xc00c2ba80030827900c2080ea0082002d80b9eeb6f80a10800000
def v7_5 : Nat := 0xb00a2400001c614000a18e00000914034000000000000000000000
def v8_0 : Nat := 0xcf330cc30cf330cc3030ccf33cf30ccf33cfc303cf30cc303cf30c
def v8_1 : Nat := 0x30c0c300030c0c330cfff30c30cfff30c0c330cc300c330cc30
def v8_2 : Nat := 0xc33cff3c0c33cff3c3cff3cc303cff3cc30f3cc30000f3cc30000
def v8_3 : Nat := 0xf3cc30000f3cc30000c30000000c30000000000000000000000000
def v9_0 : Nat := 0xfffffffff
def v10_0 : Nat := 0x3f00000003f00000003f00000003f00000003f00000003f
def v11_0 : Nat := 0x41041041041041041041041041041041041041041041041041041
def v12_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v9_0) &&& ((v4_0 ^^^ v10_0) &&& (v4_0 ^^^ v11_0))))
def v13_0 : Nat := 0xfffffffff000000000
def v14_0 : Nat := 0xfc0000000fc0000000fc0000000fc0000000fc0000000fc0
def v15_0 : Nat := 0x82082082082082082082082082082082082082082082082082082
def v16_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v13_0) &&& ((v4_0 ^^^ v14_0) &&& (v4_0 ^^^ v15_0))))
def v17_0 : Nat := 0xfffffffff000000000000000000
def v18_0 : Nat := 0x3f00000003f00000003f00000003f00000003f00000003f000
def v19_0 : Nat := 0x104104104104104104104104104104104104104104104104104104
def v20_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v17_0) &&& ((v4_0 ^^^ v18_0) &&& (v4_0 ^^^ v19_0))))
def v21_0 : Nat := 0xfffffffff000000000000000000000000000
def v22_0 : Nat := 0xfc0000000fc0000000fc0000000fc0000000fc0000000fc0000
def v23_0 : Nat := 0x208208208208208208208208208208208208208208208208208208
def v24_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v21_0) &&& ((v4_0 ^^^ v22_0) &&& (v4_0 ^^^ v23_0))))
def v25_0 : Nat := 0xfffffffff000000000000000000000000000000000000
def v26_0 : Nat := 0x3f00000003f00000003f00000003f00000003f00000003f000000
def v27_0 : Nat := 0x410410410410410410410410410410410410410410410410410410
def v28_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v25_0) &&& ((v4_0 ^^^ v26_0) &&& (v4_0 ^^^ v27_0))))
def v29_0 : Nat := 0xfffffffff000000000000000000000000000000000000000000000
def v30_0 : Nat := 0xfc0000000fc0000000fc0000000fc0000000fc0000000fc0000000
def v31_0 : Nat := 0x820820820820820820820820820820820820820820820820820820
def v32_0 : Nat := (v4_0 ^^^ ((v4_0 ^^^ v29_0) &&& ((v4_0 ^^^ v30_0) &&& (v4_0 ^^^ v31_0))))
def v33_0 : Nat := (v12_0 &&& v16_0)
def v34_0 : Nat := (v20_0 &&& v24_0)
def v35_0 : Nat := (v28_0 &&& v32_0)
theorem j0 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j1 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5] = true := by decide +kernel
theorem j2 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j3 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v8_0,v8_1,v8_2,v8_3] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j4 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v8_0,v8_1,v8_2,v8_3] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = true := by decide +kernel
theorem j5 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v8_0,v8_1,v8_2,v8_3] = true := by decide +kernel
theorem j6 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v33_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j7 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v33_0,v34_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = true := by decide +kernel
theorem j8 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v34_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j9 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v34_0,v35_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = true := by decide +kernel
theorem j10 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v35_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = false := by decide +kernel
theorem j11 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v7_0,v7_1,v7_2,v7_3,v7_4,v7_5,v35_0,v33_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5] = true := by decide +kernel
end S9abb5ada2b15bf02aadcb45e2a7abf21e0e57ec07039993ba41d2f3f1ac12e12
namespace S6692117901c8253375e4db2965070763f8cd6802a48f8e6782a3d3889d168edd
def v2_0 : Nat := 0xfffffffff
def v3_0 : Nat := 63
def v4_0 : Nat := 0x41041041
def v5_0 : Nat := 0xfc0
def v6_0 : Nat := 0x82082082
def v7_0 : Nat := 0x3f000
def v8_0 : Nat := 0x104104104
def v9_0 : Nat := 0xfc0000
def v10_0 : Nat := 0x208208208
def v11_0 : Nat := 0x3f000000
def v12_0 : Nat := 0x410410410
def v13_0 : Nat := 0xfc0000000
def v14_0 : Nat := 0x820820820
def v15_0 : Nat := ((v3_0 &&& v6_0) ^^^ (v5_0 &&& v4_0))
def v16_0 : Nat := (v3_0 &&& v4_0)
def v17_0 : Nat := (v5_0 &&& v6_0)
def v18_0 : Nat := ((v3_0 ^^^ v5_0) ^^^ (v4_0 ^^^ v6_0))
def v19_0 : Nat := ((v7_0 &&& v10_0) ^^^ (v9_0 &&& v8_0))
def v20_0 : Nat := (v7_0 &&& v8_0)
def v21_0 : Nat := (v9_0 &&& v10_0)
def v22_0 : Nat := ((v7_0 ^^^ v9_0) ^^^ (v8_0 ^^^ v10_0))
def v23_0 : Nat := ((v11_0 &&& v14_0) ^^^ (v13_0 &&& v12_0))
def v24_0 : Nat := (v11_0 &&& v12_0)
def v25_0 : Nat := (v13_0 &&& v14_0)
def v26_0 : Nat := ((v11_0 ^^^ v13_0) ^^^ (v12_0 ^^^ v14_0))
def v27_0 : Nat := ((v15_0 ^^^ v19_0) ^^^ v23_0)
def v28_0 : Nat := (((v16_0 ^^^ v17_0) ^^^ (v20_0 ^^^ v21_0)) ^^^ (v24_0 ^^^ v25_0))
def v29_0 : Nat := (((v18_0 &&& v22_0) ^^^ (v18_0 &&& v26_0)) ^^^ (v22_0 &&& v26_0))
def v30_0 : Nat := ((v3_0 &&& v8_0) ^^^ (v7_0 &&& v4_0))
theorem j0 : (force 0xfffffffff [v2_0] 1 ((v27_0 ^^^ v28_0) ^^^ v29_0) == 2) = true := by decide +kernel
theorem j1 : (force 0xfffffffff [v28_0] 1 v29_0 == 1) = true := by decide +kernel
theorem j2 : (force 0xfffffffff [v29_0] 1 v27_0 == 1) = true := by decide +kernel
theorem j3 : (force 0xfffffffff [v27_0] 1 v28_0 == 1) = true := by decide +kernel
theorem j4 : (force 0xfffffffff [v30_0] 1 v29_0 == 2) = true := by decide +kernel
end S6692117901c8253375e4db2965070763f8cd6802a48f8e6782a3d3889d168edd
namespace S217b8d3cd8eb2325ba8ed785ba7af69ee2a4cdeed45ad868ad826f72646d323a
def v2_0 : Nat := 0xfffff
def v3_0 : Nat := 0
def v4_0 : Nat := 0xfc3
def v4_1 : Nat := 0xffc
def v4_2 : Nat := 0xff000
def v5_0 : Nat := 0x30cf
def v5_1 : Nat := 0xc330
def v5_2 : Nat := 0x30c00
def v5_3 : Nat := 0xc0000
def v6_0 : Nat := 0xaaaaa
def v7_0 : Nat := 0x30cf
def v8_0 : Nat := 0xfffff
def v9_0 : Nat := (v7_0 ^^^ (v6_0 &&& v8_0))
def v10_0 : Nat := 0xc330
def v11_0 : Nat := 0xffffc
def v12_0 : Nat := (v10_0 ^^^ (v6_0 &&& v11_0))
def v13_0 : Nat := 0x30c00
def v14_0 : Nat := 0xfffc0
def v15_0 : Nat := (v13_0 ^^^ (v6_0 &&& v14_0))
def v16_0 : Nat := 0xc0000
def v17_0 : Nat := 0xff000
def v18_0 : Nat := (v16_0 ^^^ (v6_0 &&& v17_0))
def v19_0 : Nat := 0x5557d
def v20_0 : Nat := 0x5557d
def v21_0 : Nat := (v20_0 ^^^ v19_0)
theorem j0 : (force 0xfffff [v2_0] 1 v21_0 == 1) = true := by decide +kernel
theorem j1 : covers 0xfffff [v4_0,v4_1,v4_2,v9_0,v12_0,v15_0,v18_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 0xfffff [v4_0,v4_1,v4_2,v5_0,v5_1,v5_2,v5_3,v6_0] [v9_0,v12_0,v15_0,v18_0] = true := by decide +kernel
end S217b8d3cd8eb2325ba8ed785ba7af69ee2a4cdeed45ad868ad826f72646d323a
namespace S90676460b3d1bb9eade3e0a8c401ad76a916ce8239a521a07c28ed1febd8c65d
def v2_0 : Nat := 0x7ffffff
def v3_0 : Nat := 0
def v4_0 : Nat := 0x7fc01ff
def v4_1 : Nat := 0x7fffe00
def v5_0 : Nat := 0x71f8fc7
def v5_1 : Nat := 0x7e3f1f8
def v6_0 : Nat := 0x5b6db6d
def v6_1 : Nat := 0x6db6db6
def v7_0 : Nat := 0x5b6db6d
def v7_1 : Nat := 0x6db6db6
def v8_0 : Nat := 0x57b56f5
def v8_1 : Nat := 0x6adeb5e
def v9_0 : Nat := 0x5cddd9d
def v9_1 : Nat := 0x676e6ee
def v10_0 : Nat := 0xff8ff8
def v11_0 : Nat := 0x7007007
def v12_0 : Nat := 0xff8ff8
def v13_0 : Nat := (v10_0 ^^^ v12_0)
theorem j0 : (force 0x7ffffff [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v11_0 ^^^ (v2_0 ^^^ v10_0))
theorem j1 : (force 0x7ffffff [v2_0] 1 v15_0 == 1) = true := by decide +kernel
theorem j2 : covers 0x7ffffff [v4_0,v4_1,v6_0,v6_1] [v11_0] = false := by decide +kernel
theorem j3 : covers 0x7ffffff [v5_0,v5_1,v6_0,v6_1] [v11_0] = false := by decide +kernel
end S90676460b3d1bb9eade3e0a8c401ad76a916ce8239a521a07c28ed1febd8c65d
namespace S30aa45042e032e3349bf3e8d8e3b0c8287811270e143f0d7ea7fe3e792ac0f50
def v2_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v3_0 : Nat := 0
def v4_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v4_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v5_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v5_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v6_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v6_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v7_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v7_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v8_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v8_1 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v9_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v9_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v10_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v10_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v11_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v11_1 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v12_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v12_1 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v13_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v13_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v14_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v14_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v15_0 : Nat := 0xaaaaaaaaaaaaaaaa55555555555555555555555555555555aaaaaaaaaaaaaaaa
def v15_1 : Nat := 0x3333333333333333cccccccccccccccc3333333333333333cccccccccccccccc
def v16_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v16_1 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v17_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v17_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v18_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v18_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v19_0 : Nat := 0x5a5a5a5a5a5a5a5aa5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a55a5a5a5a5a5a5a5a
def v19_1 : Nat := 0x3cc33cc33cc33cc3c33cc33cc33cc33c3cc33cc33cc33cc3c33cc33cc33cc33c
def v20_0 : Nat := 0x3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c
def v20_1 : Nat := 0x5a5a5a5aa5a5a5a5a5a5a5a55a5a5a5a5a5a5a5aa5a5a5a5a5a5a5a55a5a5a5a
def v21_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v21_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v22_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v22_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v23_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v23_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v24_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v24_1 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v25_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v25_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v26_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v26_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v27_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v27_1 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v28_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v28_1 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v29_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v29_1 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v30_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v30_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v31_0 : Nat := 0xaaaaaaaaaaaaaaaa55555555555555555555555555555555aaaaaaaaaaaaaaaa
def v31_1 : Nat := 0x3333333333333333cccccccccccccccc3333333333333333cccccccccccccccc
def v32_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v32_1 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v33_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v33_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v34_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v34_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v35_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v35_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v36_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v36_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v37_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v37_1 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v38_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v38_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v39_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v39_1 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v40_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v40_1 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v41_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v41_1 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v42_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v42_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v43_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v43_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v44_0 : Nat := 0xaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaa
def v44_1 : Nat := 0x3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc
def v45_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v45_1 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v46_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v46_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v47_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v47_1 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v48_0 : Nat := 0x5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a
def v48_1 : Nat := 0x3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c
def v49_0 : Nat := 0x3cc33cc33cc33cc3c33cc33cc33cc33c3cc33cc33cc33cc3c33cc33cc33cc33c
def v49_1 : Nat := 0x5a5aa5a55a5aa5a55a5aa5a55a5aa5a5a5a55a5aa5a55a5aa5a55a5aa5a55a5a
def v50_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v50_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v51_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v51_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v52_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v52_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v53_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v53_1 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v54_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v54_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v55_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v55_1 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v56_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v56_1 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v57_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v57_1 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v58_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v58_1 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v59_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v59_1 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v60_0 : Nat := 0xaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaa
def v60_1 : Nat := 0x3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc
def v61_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v61_1 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v62_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v63_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v64_0 : Nat := 0
def v65_0 : Nat := ((v62_0 ^^^ v63_0) ^^^ v64_0)
theorem j0 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v65_0 == 1) = true := by decide +kernel
def v67_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v68_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v69_0 : Nat := 0
def v70_0 : Nat := ((v67_0 ^^^ v68_0) ^^^ v69_0)
theorem j1 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v70_0 == 1) = true := by decide +kernel
def v72_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v73_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v74_0 : Nat := 0
def v75_0 : Nat := ((v72_0 ^^^ v73_0) ^^^ v74_0)
theorem j2 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v75_0 == 1) = true := by decide +kernel
def v77_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v78_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v79_0 : Nat := 0
def v80_0 : Nat := ((v77_0 ^^^ v78_0) ^^^ v79_0)
theorem j3 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v80_0 == 1) = true := by decide +kernel
def v82_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v83_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v84_0 : Nat := 0
def v85_0 : Nat := ((v82_0 ^^^ v83_0) ^^^ v84_0)
theorem j4 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v85_0 == 1) = true := by decide +kernel
def v87_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v88_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v89_0 : Nat := 0
def v90_0 : Nat := ((v87_0 ^^^ v88_0) ^^^ v89_0)
theorem j5 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v90_0 == 1) = true := by decide +kernel
def v92_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v93_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v94_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v95_0 : Nat := ((v92_0 ^^^ v93_0) ^^^ v94_0)
theorem j6 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v95_0 == 1) = true := by decide +kernel
def v97_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v98_0 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v99_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v100_0 : Nat := ((v97_0 ^^^ v98_0) ^^^ v99_0)
theorem j7 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v100_0 == 1) = true := by decide +kernel
def v102_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v103_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v104_0 : Nat := 0
def v105_0 : Nat := ((v102_0 ^^^ v103_0) ^^^ v104_0)
theorem j8 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v105_0 == 1) = true := by decide +kernel
def v107_0 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v108_0 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v109_0 : Nat := 0
def v110_0 : Nat := ((v107_0 ^^^ v108_0) ^^^ v109_0)
theorem j9 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v110_0 == 1) = true := by decide +kernel
def v112_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v113_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v114_0 : Nat := 0
def v115_0 : Nat := ((v112_0 ^^^ v113_0) ^^^ v114_0)
theorem j10 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v115_0 == 1) = true := by decide +kernel
def v117_0 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v118_0 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v119_0 : Nat := 0
def v120_0 : Nat := ((v117_0 ^^^ v118_0) ^^^ v119_0)
theorem j11 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v120_0 == 1) = true := by decide +kernel
def v122_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v123_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v124_0 : Nat := 0
def v125_0 : Nat := ((v122_0 ^^^ v123_0) ^^^ v124_0)
theorem j12 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v125_0 == 1) = true := by decide +kernel
def v127_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v128_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v129_0 : Nat := 0
def v130_0 : Nat := ((v127_0 ^^^ v128_0) ^^^ v129_0)
theorem j13 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v130_0 == 1) = true := by decide +kernel
def v132_0 : Nat := 0xaaaaaaaaaaaaaaaa55555555555555555555555555555555aaaaaaaaaaaaaaaa
def v133_0 : Nat := 0xaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaa
def v134_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v135_0 : Nat := ((v132_0 ^^^ v133_0) ^^^ v134_0)
theorem j14 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v135_0 == 1) = true := by decide +kernel
def v137_0 : Nat := 0x3333333333333333cccccccccccccccc3333333333333333cccccccccccccccc
def v138_0 : Nat := 0x3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc
def v139_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v140_0 : Nat := ((v137_0 ^^^ v138_0) ^^^ v139_0)
theorem j15 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v140_0 == 1) = true := by decide +kernel
def v142_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v143_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v144_0 : Nat := 0
def v145_0 : Nat := ((v142_0 ^^^ v143_0) ^^^ v144_0)
theorem j16 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v145_0 == 1) = true := by decide +kernel
def v147_0 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v148_0 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v149_0 : Nat := 0
def v150_0 : Nat := ((v147_0 ^^^ v148_0) ^^^ v149_0)
theorem j17 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v150_0 == 1) = true := by decide +kernel
def v152_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v153_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v154_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v155_0 : Nat := ((v152_0 ^^^ v153_0) ^^^ v154_0)
theorem j18 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v155_0 == 1) = true := by decide +kernel
def v157_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v158_0 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v159_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v160_0 : Nat := ((v157_0 ^^^ v158_0) ^^^ v159_0)
theorem j19 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v160_0 == 1) = true := by decide +kernel
def v162_0 : Nat := 0x5a5a5a5a5a5a5a5aa5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a55a5a5a5a5a5a5a5a
def v163_0 : Nat := 0x5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a
def v164_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v165_0 : Nat := ((v162_0 ^^^ v163_0) ^^^ v164_0)
theorem j20 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v165_0 == 1) = true := by decide +kernel
def v167_0 : Nat := 0x3cc33cc33cc33cc3c33cc33cc33cc33c3cc33cc33cc33cc3c33cc33cc33cc33c
def v168_0 : Nat := 0x3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c
def v169_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v170_0 : Nat := ((v167_0 ^^^ v168_0) ^^^ v169_0)
theorem j21 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v170_0 == 1) = true := by decide +kernel
def v172_0 : Nat := 0x3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c3cc3c33c
def v173_0 : Nat := 0x3cc33cc33cc33cc3c33cc33cc33cc33c3cc33cc33cc33cc3c33cc33cc33cc33c
def v174_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v175_0 : Nat := ((v172_0 ^^^ v173_0) ^^^ v174_0)
theorem j22 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v175_0 == 1) = true := by decide +kernel
def v177_0 : Nat := 0x5a5a5a5aa5a5a5a5a5a5a5a55a5a5a5a5a5a5a5aa5a5a5a5a5a5a5a55a5a5a5a
def v178_0 : Nat := 0x5a5aa5a55a5aa5a55a5aa5a55a5aa5a5a5a55a5aa5a55a5aa5a55a5aa5a55a5a
def v179_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v180_0 : Nat := ((v177_0 ^^^ v178_0) ^^^ v179_0)
theorem j23 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v180_0 == 1) = true := by decide +kernel
def v182_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v183_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v184_0 : Nat := 0
def v185_0 : Nat := ((v182_0 ^^^ v183_0) ^^^ v184_0)
theorem j24 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v185_0 == 1) = true := by decide +kernel
def v187_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v188_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v189_0 : Nat := 0
def v190_0 : Nat := ((v187_0 ^^^ v188_0) ^^^ v189_0)
theorem j25 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v190_0 == 1) = true := by decide +kernel
def v192_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v193_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v194_0 : Nat := 0
def v195_0 : Nat := ((v192_0 ^^^ v193_0) ^^^ v194_0)
theorem j26 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v195_0 == 1) = true := by decide +kernel
def v197_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v198_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v199_0 : Nat := 0
def v200_0 : Nat := ((v197_0 ^^^ v198_0) ^^^ v199_0)
theorem j27 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v200_0 == 1) = true := by decide +kernel
def v202_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v203_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v204_0 : Nat := 0
def v205_0 : Nat := ((v202_0 ^^^ v203_0) ^^^ v204_0)
theorem j28 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v205_0 == 1) = true := by decide +kernel
def v207_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v208_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v209_0 : Nat := 0
def v210_0 : Nat := ((v207_0 ^^^ v208_0) ^^^ v209_0)
theorem j29 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v210_0 == 1) = true := by decide +kernel
def v212_0 : Nat := 0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0ff0f0f0f0f0f0f0f0
def v213_0 : Nat := 0xf0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0f0f00f0f0f0ff0f0
def v214_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v215_0 : Nat := ((v212_0 ^^^ v213_0) ^^^ v214_0)
theorem j30 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v215_0 == 1) = true := by decide +kernel
def v217_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ffff00ff00ff00ff00ff00ff00ff00ff00
def v218_0 : Nat := 0xff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff0000ff00ffff00ff00
def v219_0 : Nat := 0xffffffff00000000ffffffffffffffff00000000ffffffff00000000
def v220_0 : Nat := ((v217_0 ^^^ v218_0) ^^^ v219_0)
theorem j31 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v220_0 == 1) = true := by decide +kernel
def v222_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v223_0 : Nat := 0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a
def v224_0 : Nat := 0
def v225_0 : Nat := ((v222_0 ^^^ v223_0) ^^^ v224_0)
theorem j32 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v225_0 == 1) = true := by decide +kernel
def v227_0 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v228_0 : Nat := 0xc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
def v229_0 : Nat := 0
def v230_0 : Nat := ((v227_0 ^^^ v228_0) ^^^ v229_0)
theorem j33 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v230_0 == 1) = true := by decide +kernel
def v232_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v233_0 : Nat := 0xcccc3333cccc33333333cccc3333cccccccc3333cccc33333333cccc3333cccc
def v234_0 : Nat := 0
def v235_0 : Nat := ((v232_0 ^^^ v233_0) ^^^ v234_0)
theorem j34 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v235_0 == 1) = true := by decide +kernel
def v237_0 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v238_0 : Nat := 0xaaaaaaaa55555555aaaaaaaa5555555555555555aaaaaaaa55555555aaaaaaaa
def v239_0 : Nat := 0
def v240_0 : Nat := ((v237_0 ^^^ v238_0) ^^^ v239_0)
theorem j35 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v240_0 == 1) = true := by decide +kernel
def v242_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v243_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v244_0 : Nat := 0
def v245_0 : Nat := ((v242_0 ^^^ v243_0) ^^^ v244_0)
theorem j36 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v245_0 == 1) = true := by decide +kernel
def v247_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v248_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v249_0 : Nat := 0
def v250_0 : Nat := ((v247_0 ^^^ v248_0) ^^^ v249_0)
theorem j37 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v250_0 == 1) = true := by decide +kernel
def v252_0 : Nat := 0xaaaaaaaaaaaaaaaa55555555555555555555555555555555aaaaaaaaaaaaaaaa
def v253_0 : Nat := 0xaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaaaaaa55555555aaaa
def v254_0 : Nat := 0xffffffff0000ffff00000000ffffffff00000000ffff0000ffffffff0000
def v255_0 : Nat := ((v252_0 ^^^ v253_0) ^^^ v254_0)
theorem j38 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v255_0 == 1) = true := by decide +kernel
def v257_0 : Nat := 0x3333333333333333cccccccccccccccc3333333333333333cccccccccccccccc
def v258_0 : Nat := 0x3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc3333cccc
def v259_0 : Nat := 0xffff0000ffffffff0000ffff00000000ffff0000ffffffff0000ffff0000
def v260_0 : Nat := ((v257_0 ^^^ v258_0) ^^^ v259_0)
theorem j39 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v260_0 == 1) = true := by decide +kernel
def v262_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v263_0 : Nat := 0xff0f00f0ff0f00ff00f0ff0f00f0ff00ff0f00f0ff0f00ff00f0ff0f00f0ff0
def v264_0 : Nat := 0
def v265_0 : Nat := ((v262_0 ^^^ v263_0) ^^^ v264_0)
theorem j40 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v265_0 == 1) = true := by decide +kernel
def v267_0 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v268_0 : Nat := 0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f0f0f0f0ff0f0f0f00f0f0f0ff0f0f0f0
def v269_0 : Nat := 0
def v270_0 : Nat := ((v267_0 ^^^ v268_0) ^^^ v269_0)
theorem j41 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v270_0 == 1) = true := by decide +kernel
end S30aa45042e032e3349bf3e8d8e3b0c8287811270e143f0d7ea7fe3e792ac0f50
namespace Sd25bb508e5d25f6764b75d3eae4f17efad056a77e2760b844da66bd626d3fb21
def v2_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v3_0 : Nat := 0
def v4_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v5_0 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v6_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v7_0 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v8_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v9_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v10_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v11_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v12_0 : Nat := ((v4_0 &&& v7_0) ^^^ (v5_0 &&& v6_0))
def v13_0 : Nat := (((v4_0 ^^^ v5_0) ^^^ (v4_0 &&& v5_0)) &&& ((v6_0 ^^^ v7_0) ^^^ (v6_0 &&& v7_0)))
def v14_0 : Nat := (v8_0 ^^^ v4_0)
def v15_0 : Nat := (v9_0 ^^^ v5_0)
def v16_0 : Nat := (v10_0 ^^^ ((v8_0 &&& v5_0) ^^^ (v9_0 &&& v4_0)))
def v17_0 : Nat := (v11_0 ^^^ ((v8_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v9_0 &&& v5_0)))
def v18_0 : Nat := (v14_0 ^^^ v6_0)
def v19_0 : Nat := (v15_0 ^^^ v7_0)
def v20_0 : Nat := (v16_0 ^^^ ((v14_0 &&& v7_0) ^^^ (v15_0 &&& v6_0)))
def v21_0 : Nat := (v17_0 ^^^ ((v14_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v15_0 &&& v7_0)))
def v22_0 : Nat := (v18_0 ^^^ v4_0)
def v23_0 : Nat := (v19_0 ^^^ v5_0)
def v24_0 : Nat := (v20_0 ^^^ ((v18_0 &&& v5_0) ^^^ (v19_0 &&& v4_0)))
def v25_0 : Nat := (v21_0 ^^^ ((v18_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v19_0 &&& v5_0)))
def v26_0 : Nat := (v22_0 ^^^ v4_0)
def v27_0 : Nat := (v23_0 ^^^ v5_0)
def v28_0 : Nat := (v24_0 ^^^ ((v22_0 &&& v5_0) ^^^ (v23_0 &&& v4_0)))
def v29_0 : Nat := (v25_0 ^^^ ((v22_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v23_0 &&& v5_0)))
def v30_0 : Nat := (v26_0 ^^^ v4_0)
def v31_0 : Nat := (v27_0 ^^^ v5_0)
def v32_0 : Nat := (v28_0 ^^^ ((v26_0 &&& v5_0) ^^^ (v27_0 &&& v4_0)))
def v33_0 : Nat := (v29_0 ^^^ ((v26_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v27_0 &&& v5_0)))
def v34_0 : Nat := (v30_0 ^^^ v6_0)
def v35_0 : Nat := (v31_0 ^^^ v7_0)
def v36_0 : Nat := (v32_0 ^^^ ((v30_0 &&& v7_0) ^^^ (v31_0 &&& v6_0)))
def v37_0 : Nat := (v33_0 ^^^ ((v30_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v31_0 &&& v7_0)))
def v38_0 : Nat := (v34_0 ^^^ v6_0)
def v39_0 : Nat := (v35_0 ^^^ v7_0)
def v40_0 : Nat := (v36_0 ^^^ ((v34_0 &&& v7_0) ^^^ (v35_0 &&& v6_0)))
def v41_0 : Nat := (v37_0 ^^^ ((v34_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v35_0 &&& v7_0)))
def v42_0 : Nat := (v38_0 ^^^ v6_0)
def v43_0 : Nat := (v39_0 ^^^ v7_0)
def v44_0 : Nat := (v40_0 ^^^ ((v38_0 &&& v7_0) ^^^ (v39_0 &&& v6_0)))
def v45_0 : Nat := (v41_0 ^^^ ((v38_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v39_0 &&& v7_0)))
def v46_0 : Nat := (v42_0 ^^^ v8_0)
theorem j0 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v46_0 == 1) = true := by decide +kernel
def v48_0 : Nat := (v43_0 ^^^ v9_0)
theorem j1 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v48_0 == 1) = true := by decide +kernel
def v50_0 : Nat := (v44_0 ^^^ v10_0)
theorem j2 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v50_0 == 1) = true := by decide +kernel
def v52_0 : Nat := (v45_0 ^^^ (v11_0 ^^^ v12_0))
theorem j3 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v52_0 == 1) = true := by decide +kernel
def v54_0 : Nat := (v8_0 ^^^ v4_0)
def v55_0 : Nat := (v9_0 ^^^ v5_0)
def v56_0 : Nat := (v10_0 ^^^ ((v8_0 &&& v5_0) ^^^ (v9_0 &&& v4_0)))
def v57_0 : Nat := (v11_0 ^^^ ((v8_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v9_0 &&& v5_0)))
def v58_0 : Nat := (v54_0 ^^^ v6_0)
def v59_0 : Nat := (v55_0 ^^^ v7_0)
def v60_0 : Nat := (v56_0 ^^^ ((v54_0 &&& v7_0) ^^^ (v55_0 &&& v6_0)))
def v61_0 : Nat := (v57_0 ^^^ ((v54_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v55_0 &&& v7_0)))
def v62_0 : Nat := (v58_0 ^^^ v4_0)
def v63_0 : Nat := (v59_0 ^^^ v5_0)
def v64_0 : Nat := (v60_0 ^^^ ((v58_0 &&& v5_0) ^^^ (v59_0 &&& v4_0)))
def v65_0 : Nat := (v61_0 ^^^ ((v58_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v59_0 &&& v5_0)))
def v66_0 : Nat := (v62_0 ^^^ v6_0)
def v67_0 : Nat := (v63_0 ^^^ v7_0)
def v68_0 : Nat := (v64_0 ^^^ ((v62_0 &&& v7_0) ^^^ (v63_0 &&& v6_0)))
def v69_0 : Nat := (v65_0 ^^^ ((v62_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v63_0 &&& v7_0)))
def v70_0 : Nat := (v66_0 ^^^ v8_0)
theorem j4 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v13_0] 1 v70_0 == 1) = true := by decide +kernel
def v72_0 : Nat := (v67_0 ^^^ v9_0)
theorem j5 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v13_0] 1 v72_0 == 1) = true := by decide +kernel
def v74_0 : Nat := (v68_0 ^^^ v10_0)
theorem j6 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v13_0] 1 v74_0 == 1) = true := by decide +kernel
def v76_0 : Nat := (v69_0 ^^^ (v11_0 ^^^ v12_0))
theorem j7 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v13_0] 1 v76_0 == 1) = true := by decide +kernel
def v78_0 : Nat := (v8_0 ^^^ v4_0)
def v79_0 : Nat := (v9_0 ^^^ v5_0)
def v80_0 : Nat := (v10_0 ^^^ ((v8_0 &&& v5_0) ^^^ (v9_0 &&& v4_0)))
def v81_0 : Nat := (v11_0 ^^^ ((v8_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v9_0 &&& v5_0)))
def v82_0 : Nat := (v78_0 ^^^ v6_0)
def v83_0 : Nat := (v79_0 ^^^ v7_0)
def v84_0 : Nat := (v80_0 ^^^ ((v78_0 &&& v7_0) ^^^ (v79_0 &&& v6_0)))
def v85_0 : Nat := (v81_0 ^^^ ((v78_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v79_0 &&& v7_0)))
def v86_0 : Nat := (v82_0 ^^^ v4_0)
def v87_0 : Nat := (v83_0 ^^^ v5_0)
def v88_0 : Nat := (v84_0 ^^^ ((v82_0 &&& v5_0) ^^^ (v83_0 &&& v4_0)))
def v89_0 : Nat := (v85_0 ^^^ ((v82_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v83_0 &&& v5_0)))
def v90_0 : Nat := (v86_0 ^^^ v6_0)
def v91_0 : Nat := (v87_0 ^^^ v7_0)
def v92_0 : Nat := (v88_0 ^^^ ((v86_0 &&& v7_0) ^^^ (v87_0 &&& v6_0)))
def v93_0 : Nat := (v89_0 ^^^ ((v86_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v87_0 &&& v7_0)))
def v94_0 : Nat := (v90_0 ^^^ v4_0)
def v95_0 : Nat := (v91_0 ^^^ v5_0)
def v96_0 : Nat := (v92_0 ^^^ ((v90_0 &&& v5_0) ^^^ (v91_0 &&& v4_0)))
def v97_0 : Nat := (v93_0 ^^^ ((v90_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v91_0 &&& v5_0)))
def v98_0 : Nat := (v94_0 ^^^ v6_0)
def v99_0 : Nat := (v95_0 ^^^ v7_0)
def v100_0 : Nat := (v96_0 ^^^ ((v94_0 &&& v7_0) ^^^ (v95_0 &&& v6_0)))
def v101_0 : Nat := (v97_0 ^^^ ((v94_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v95_0 &&& v7_0)))
def v102_0 : Nat := (v98_0 ^^^ v4_0)
def v103_0 : Nat := (v99_0 ^^^ v5_0)
def v104_0 : Nat := (v100_0 ^^^ ((v98_0 &&& v5_0) ^^^ (v99_0 &&& v4_0)))
def v105_0 : Nat := (v101_0 ^^^ ((v98_0 &&& (v4_0 ^^^ v5_0)) ^^^ (v99_0 &&& v5_0)))
def v106_0 : Nat := (v102_0 ^^^ v6_0)
def v107_0 : Nat := (v103_0 ^^^ v7_0)
def v108_0 : Nat := (v104_0 ^^^ ((v102_0 &&& v7_0) ^^^ (v103_0 &&& v6_0)))
def v109_0 : Nat := (v105_0 ^^^ ((v102_0 &&& (v6_0 ^^^ v7_0)) ^^^ (v103_0 &&& v7_0)))
def v110_0 : Nat := (v106_0 ^^^ v8_0)
theorem j8 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v110_0 == 1) = true := by decide +kernel
def v112_0 : Nat := (v107_0 ^^^ v9_0)
theorem j9 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v112_0 == 1) = true := by decide +kernel
def v114_0 : Nat := (v108_0 ^^^ v10_0)
theorem j10 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v114_0 == 1) = true := by decide +kernel
def v116_0 : Nat := (v109_0 ^^^ v11_0)
theorem j11 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v2_0] 1 v116_0 == 1) = true := by decide +kernel
theorem j12 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v4_0,v5_0,v6_0,v7_0] [v12_0] = true := by decide +kernel
theorem j13 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v8_0,v9_0,v10_0,v11_0] [v12_0] = false := by decide +kernel
end Sd25bb508e5d25f6764b75d3eae4f17efad056a77e2760b844da66bd626d3fb21
