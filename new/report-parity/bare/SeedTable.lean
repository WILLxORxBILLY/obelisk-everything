import SeedSteps

/-! Produced by make_seed.py. The only actors used are R.X and R.Y. -/
namespace SeedSteps
open Bonus Bonus.S TwoIsForced RightTable.Tag SeedActors
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 5000
private abbrev v0 (R : Reading) := value R (ordinary t0)
private theorem m0 (R : Reading) : R.m (v0 R) = M.x := meaning R (ordinary t0)
private abbrev v1 (R : Reading) := value R (ordinary t1)
private theorem m1 (R : Reading) : R.m (v1 R) = M.y := meaning R (ordinary t1)
private abbrev v2 (R : Reading) := value R xy
private theorem m2 (R : Reading) : R.m (v2 R) = M.z := meaning R xy
private abbrev v3 (R : Reading) := value R yx
private theorem m3 (R : Reading) : R.m (v3 R) = M.z := meaning R yx
private abbrev v4 (R : Reading) := value R (ordinary t4)
private theorem m4 (R : Reading) : R.m (v4 R) = M.y := meaning R (ordinary t4)
private abbrev v5 (R : Reading) := value R (ordinary t5)
private theorem m5 (R : Reading) : R.m (v5 R) = M.y := meaning R (ordinary t5)
private abbrev v6 (R : Reading) := value R (ordinary t6)
private theorem m6 (R : Reading) : R.m (v6 R) = M.x := meaning R (ordinary t6)
private abbrev v7 (R : Reading) := value R (ordinary t7)
private theorem m7 (R : Reading) : R.m (v7 R) = M.x := meaning R (ordinary t7)
private abbrev v8 (R : Reading) := value R (ordinary t8)
private theorem m8 (R : Reading) : R.m (v8 R) = M.x := meaning R (ordinary t8)
private abbrev v9 (R : Reading) := value R (ordinary t9)
private theorem m9 (R : Reading) : R.m (v9 R) = M.y := meaning R (ordinary t9)
private abbrev v10 (R : Reading) := value R (ordinary t10)
private theorem m10 (R : Reading) : R.m (v10 R) = M.z := meaning R (ordinary t10)
private abbrev v11 (R : Reading) := value R (ordinary t11)
private theorem m11 (R : Reading) : R.m (v11 R) = M.z := meaning R (ordinary t11)
private abbrev v12 (R : Reading) := value R (ordinary t12)
private theorem m12 (R : Reading) : R.m (v12 R) = M.x := meaning R (ordinary t12)
private abbrev v13 (R : Reading) := value R (ordinary t13)
private theorem m13 (R : Reading) : R.m (v13 R) = M.y := meaning R (ordinary t13)
private abbrev v14 (R : Reading) := value R (ordinary t2)
private theorem m14 (R : Reading) : R.m (v14 R) = M.z := meaning R (ordinary t2)
private abbrev v15 (R : Reading) := value R (ordinary t3)
private theorem m15 (R : Reading) : R.m (v15 R) = M.z := meaning R (ordinary t3)
private abbrev v16 (R : Reading) := R.op (v0 R) (v5 R)
private theorem m16 (R : Reading) : R.m (v16 R) = M.z := output (m0 R) (m5 R) (by decide)
private abbrev v17 (R : Reading) := R.op (v0 R) (v9 R)
private theorem m17 (R : Reading) : R.m (v17 R) = M.z := output (m0 R) (m9 R) (by decide)
private abbrev v18 (R : Reading) := R.op (v0 R) (v10 R)
private theorem m18 (R : Reading) : R.m (v18 R) = M.y := output (m0 R) (m10 R) (by decide)
private abbrev v19 (R : Reading) := R.op (v0 R) (v11 R)
private theorem m19 (R : Reading) : R.m (v19 R) = M.y := output (m0 R) (m11 R) (by decide)
private abbrev v20 (R : Reading) := R.op (v0 R) (v14 R)
private abbrev v21 (R : Reading) := R.op (v0 R) (v15 R)
private theorem m21 (R : Reading) : R.m (v21 R) = M.y := output (m0 R) (m15 R) (by decide)
private abbrev v22 (R : Reading) := R.op (v1 R) (v6 R)
private theorem m22 (R : Reading) : R.m (v22 R) = M.z := output (m1 R) (m6 R) (by decide)
private abbrev v23 (R : Reading) := R.op (v1 R) (v8 R)
private theorem m23 (R : Reading) : R.m (v23 R) = M.z := output (m1 R) (m8 R) (by decide)
private abbrev v24 (R : Reading) := R.op (v1 R) (v10 R)
private theorem m24 (R : Reading) : R.m (v24 R) = M.x := output (m1 R) (m10 R) (by decide)
private abbrev v25 (R : Reading) := R.op (v1 R) (v11 R)
private theorem m25 (R : Reading) : R.m (v25 R) = M.x := output (m1 R) (m11 R) (by decide)
private abbrev v26 (R : Reading) := R.op (v1 R) (v14 R)
private theorem m26 (R : Reading) : R.m (v26 R) = M.x := output (m1 R) (m14 R) (by decide)
private abbrev v27 (R : Reading) := R.op (v1 R) (v15 R)
private abbrev v28 (R : Reading) := R.op (v2 R) (v0 R)
private abbrev v29 (R : Reading) := R.op (v2 R) (v5 R)
private theorem m29 (R : Reading) : R.m (v29 R) = M.x := output (m2 R) (m5 R) (by decide)
private abbrev v30 (R : Reading) := R.op (v2 R) (v6 R)
private theorem m30 (R : Reading) : R.m (v30 R) = M.y := output (m2 R) (m6 R) (by decide)
private abbrev v31 (R : Reading) := R.op (v2 R) (v7 R)
private theorem m31 (R : Reading) : R.m (v31 R) = M.y := output (m2 R) (m7 R) (by decide)
private abbrev v32 (R : Reading) := R.op (v2 R) (v8 R)
private abbrev v33 (R : Reading) := R.op (v2 R) (v9 R)
private theorem m33 (R : Reading) : R.m (v33 R) = M.x := output (m2 R) (m9 R) (by decide)
private abbrev v34 (R : Reading) := R.op (v2 R) (v12 R)
private abbrev v35 (R : Reading) := R.op (v2 R) (v13 R)
private theorem m35 (R : Reading) : R.m (v35 R) = M.x := output (m2 R) (m13 R) (by decide)
private abbrev v36 (R : Reading) := R.op (v3 R) (v1 R)
private abbrev v37 (R : Reading) := R.op (v3 R) (v4 R)
private theorem m37 (R : Reading) : R.m (v37 R) = M.x := output (m3 R) (m4 R) (by decide)
private abbrev v38 (R : Reading) := R.op (v3 R) (v5 R)
private abbrev v39 (R : Reading) := R.op (v3 R) (v6 R)
private theorem m39 (R : Reading) : R.m (v39 R) = M.y := output (m3 R) (m6 R) (by decide)
private abbrev v40 (R : Reading) := R.op (v3 R) (v8 R)
private theorem m40 (R : Reading) : R.m (v40 R) = M.y := output (m3 R) (m8 R) (by decide)
private abbrev v41 (R : Reading) := R.op (v3 R) (v9 R)
private abbrev v42 (R : Reading) := R.op (v3 R) (v12 R)
private abbrev v43 (R : Reading) := R.op (v3 R) (v13 R)
private abbrev v44 (R : Reading) := R.op (v4 R) (v0 R)
private abbrev v45 (R : Reading) := R.op (v4 R) (v2 R)
private abbrev v46 (R : Reading) := R.op (v4 R) (v3 R)
private abbrev v47 (R : Reading) := R.op (v4 R) (v6 R)
private abbrev v48 (R : Reading) := R.op (v4 R) (v7 R)
private abbrev v49 (R : Reading) := R.op (v4 R) (v8 R)
private abbrev v50 (R : Reading) := R.op (v4 R) (v10 R)
private theorem m50 (R : Reading) : R.m (v50 R) = M.x := output (m4 R) (m10 R) (by decide)
private abbrev v51 (R : Reading) := R.op (v4 R) (v11 R)
private theorem m51 (R : Reading) : R.m (v51 R) = M.x := output (m4 R) (m11 R) (by decide)
private abbrev v52 (R : Reading) := R.op (v4 R) (v12 R)
private abbrev v53 (R : Reading) := R.op (v4 R) (v14 R)
private theorem m53 (R : Reading) : R.m (v53 R) = M.x := output (m4 R) (m14 R) (by decide)
private abbrev v54 (R : Reading) := R.op (v4 R) (v15 R)
private theorem m54 (R : Reading) : R.m (v54 R) = M.x := output (m4 R) (m15 R) (by decide)
private abbrev v55 (R : Reading) := R.op (v5 R) (v0 R)
private abbrev v56 (R : Reading) := R.op (v5 R) (v2 R)
private abbrev v57 (R : Reading) := R.op (v5 R) (v3 R)
private abbrev v58 (R : Reading) := R.op (v5 R) (v6 R)
private theorem m58 (R : Reading) : R.m (v58 R) = M.z := output (m5 R) (m6 R) (by decide)
private abbrev v59 (R : Reading) := R.op (v5 R) (v7 R)
private abbrev v60 (R : Reading) := R.op (v5 R) (v8 R)
private abbrev v61 (R : Reading) := R.op (v5 R) (v10 R)
private theorem m61 (R : Reading) : R.m (v61 R) = M.x := output (m5 R) (m10 R) (by decide)
private abbrev v62 (R : Reading) := R.op (v5 R) (v11 R)
private theorem m62 (R : Reading) : R.m (v62 R) = M.x := output (m5 R) (m11 R) (by decide)
private abbrev v63 (R : Reading) := R.op (v5 R) (v12 R)
private abbrev v64 (R : Reading) := R.op (v5 R) (v14 R)
private theorem m64 (R : Reading) : R.m (v64 R) = M.x := output (m5 R) (m14 R) (by decide)
private abbrev v65 (R : Reading) := R.op (v5 R) (v15 R)
private theorem m65 (R : Reading) : R.m (v65 R) = M.x := output (m5 R) (m15 R) (by decide)
private abbrev v66 (R : Reading) := R.op (v6 R) (v1 R)
private abbrev v67 (R : Reading) := R.op (v6 R) (v2 R)
private abbrev v68 (R : Reading) := R.op (v6 R) (v3 R)
private abbrev v69 (R : Reading) := R.op (v6 R) (v4 R)
private abbrev v70 (R : Reading) := R.op (v6 R) (v5 R)
private abbrev v71 (R : Reading) := R.op (v6 R) (v9 R)
private abbrev v72 (R : Reading) := R.op (v6 R) (v10 R)
private theorem m72 (R : Reading) : R.m (v72 R) = M.y := output (m6 R) (m10 R) (by decide)
private abbrev v73 (R : Reading) := R.op (v6 R) (v11 R)
private theorem m73 (R : Reading) : R.m (v73 R) = M.y := output (m6 R) (m11 R) (by decide)
private abbrev v74 (R : Reading) := R.op (v6 R) (v13 R)
private abbrev v75 (R : Reading) := R.op (v6 R) (v14 R)
private theorem m75 (R : Reading) : R.m (v75 R) = M.y := output (m6 R) (m14 R) (by decide)
private abbrev v76 (R : Reading) := R.op (v6 R) (v15 R)
private theorem m76 (R : Reading) : R.m (v76 R) = M.y := output (m6 R) (m15 R) (by decide)
private abbrev v77 (R : Reading) := R.op (v7 R) (v1 R)
private abbrev v78 (R : Reading) := R.op (v7 R) (v2 R)
private abbrev v79 (R : Reading) := R.op (v7 R) (v3 R)
private abbrev v80 (R : Reading) := R.op (v7 R) (v4 R)
private abbrev v81 (R : Reading) := R.op (v7 R) (v5 R)
private abbrev v82 (R : Reading) := R.op (v7 R) (v9 R)
private abbrev v83 (R : Reading) := R.op (v7 R) (v10 R)
private theorem m83 (R : Reading) : R.m (v83 R) = M.y := output (m7 R) (m10 R) (by decide)
private abbrev v84 (R : Reading) := R.op (v7 R) (v11 R)
private theorem m84 (R : Reading) : R.m (v84 R) = M.y := output (m7 R) (m11 R) (by decide)
private abbrev v85 (R : Reading) := R.op (v7 R) (v13 R)
private abbrev v86 (R : Reading) := R.op (v7 R) (v14 R)
private abbrev v87 (R : Reading) := R.op (v7 R) (v15 R)
private theorem m87 (R : Reading) : R.m (v87 R) = M.y := output (m7 R) (m15 R) (by decide)
private abbrev v88 (R : Reading) := R.op (v8 R) (v1 R)
private abbrev v89 (R : Reading) := R.op (v8 R) (v2 R)
private abbrev v90 (R : Reading) := R.op (v8 R) (v3 R)
private theorem m90 (R : Reading) : R.m (v90 R) = M.y := output (m8 R) (m3 R) (by decide)
private abbrev v91 (R : Reading) := R.op (v8 R) (v4 R)
private abbrev v92 (R : Reading) := R.op (v8 R) (v5 R)
private abbrev v93 (R : Reading) := R.op (v8 R) (v9 R)
private abbrev v94 (R : Reading) := R.op (v8 R) (v10 R)
private theorem m94 (R : Reading) : R.m (v94 R) = M.y := output (m8 R) (m10 R) (by decide)
private abbrev v95 (R : Reading) := R.op (v8 R) (v11 R)
private theorem m95 (R : Reading) : R.m (v95 R) = M.y := output (m8 R) (m11 R) (by decide)
private abbrev v96 (R : Reading) := R.op (v8 R) (v13 R)
private abbrev v97 (R : Reading) := R.op (v8 R) (v14 R)
private theorem m97 (R : Reading) : R.m (v97 R) = M.y := output (m8 R) (m14 R) (by decide)
private abbrev v98 (R : Reading) := R.op (v8 R) (v15 R)
private theorem m98 (R : Reading) : R.m (v98 R) = M.y := output (m8 R) (m15 R) (by decide)
private abbrev v99 (R : Reading) := R.op (v9 R) (v0 R)
private abbrev v100 (R : Reading) := R.op (v9 R) (v2 R)
private theorem m100 (R : Reading) : R.m (v100 R) = M.x := output (m9 R) (m2 R) (by decide)
private abbrev v101 (R : Reading) := R.op (v9 R) (v3 R)
private abbrev v102 (R : Reading) := R.op (v9 R) (v6 R)
private abbrev v103 (R : Reading) := R.op (v9 R) (v7 R)
private abbrev v104 (R : Reading) := R.op (v9 R) (v8 R)
private abbrev v105 (R : Reading) := R.op (v9 R) (v10 R)
private theorem m105 (R : Reading) : R.m (v105 R) = M.x := output (m9 R) (m10 R) (by decide)
private abbrev v106 (R : Reading) := R.op (v9 R) (v11 R)
private theorem m106 (R : Reading) : R.m (v106 R) = M.x := output (m9 R) (m11 R) (by decide)
private abbrev v107 (R : Reading) := R.op (v9 R) (v12 R)
private abbrev v108 (R : Reading) := R.op (v9 R) (v14 R)
private theorem m108 (R : Reading) : R.m (v108 R) = M.x := output (m9 R) (m14 R) (by decide)
private abbrev v109 (R : Reading) := R.op (v9 R) (v15 R)
private theorem m109 (R : Reading) : R.m (v109 R) = M.x := output (m9 R) (m15 R) (by decide)
private abbrev v110 (R : Reading) := R.op (v10 R) (v0 R)
private theorem m110 (R : Reading) : R.m (v110 R) = M.y := output (m10 R) (m0 R) (by decide)
private abbrev v111 (R : Reading) := R.op (v10 R) (v1 R)
private abbrev v112 (R : Reading) := R.op (v10 R) (v4 R)
private theorem m112 (R : Reading) : R.m (v112 R) = M.x := output (m10 R) (m4 R) (by decide)
private abbrev v113 (R : Reading) := R.op (v10 R) (v5 R)
private theorem m113 (R : Reading) : R.m (v113 R) = M.x := output (m10 R) (m5 R) (by decide)
private abbrev v114 (R : Reading) := R.op (v10 R) (v6 R)
private theorem m114 (R : Reading) : R.m (v114 R) = M.y := output (m10 R) (m6 R) (by decide)
private abbrev v115 (R : Reading) := R.op (v10 R) (v7 R)
private theorem m115 (R : Reading) : R.m (v115 R) = M.y := output (m10 R) (m7 R) (by decide)
private abbrev v116 (R : Reading) := R.op (v10 R) (v8 R)
private theorem m116 (R : Reading) : R.m (v116 R) = M.y := output (m10 R) (m8 R) (by decide)
private abbrev v117 (R : Reading) := R.op (v10 R) (v9 R)
private theorem m117 (R : Reading) : R.m (v117 R) = M.x := output (m10 R) (m9 R) (by decide)
private abbrev v118 (R : Reading) := R.op (v10 R) (v12 R)
private theorem m118 (R : Reading) : R.m (v118 R) = M.y := output (m10 R) (m12 R) (by decide)
private abbrev v119 (R : Reading) := R.op (v10 R) (v13 R)
private theorem m119 (R : Reading) : R.m (v119 R) = M.x := output (m10 R) (m13 R) (by decide)
private abbrev v120 (R : Reading) := R.op (v11 R) (v0 R)
private abbrev v121 (R : Reading) := R.op (v11 R) (v1 R)
private theorem m121 (R : Reading) : R.m (v121 R) = M.x := output (m11 R) (m1 R) (by decide)
private abbrev v122 (R : Reading) := R.op (v11 R) (v4 R)
private theorem m122 (R : Reading) : R.m (v122 R) = M.x := output (m11 R) (m4 R) (by decide)
private abbrev v123 (R : Reading) := R.op (v11 R) (v5 R)
private theorem m123 (R : Reading) : R.m (v123 R) = M.x := output (m11 R) (m5 R) (by decide)
private abbrev v124 (R : Reading) := R.op (v11 R) (v6 R)
private theorem m124 (R : Reading) : R.m (v124 R) = M.y := output (m11 R) (m6 R) (by decide)
private abbrev v125 (R : Reading) := R.op (v11 R) (v7 R)
private theorem m125 (R : Reading) : R.m (v125 R) = M.y := output (m11 R) (m7 R) (by decide)
private abbrev v126 (R : Reading) := R.op (v11 R) (v8 R)
private theorem m126 (R : Reading) : R.m (v126 R) = M.y := output (m11 R) (m8 R) (by decide)
private abbrev v127 (R : Reading) := R.op (v11 R) (v9 R)
private theorem m127 (R : Reading) : R.m (v127 R) = M.x := output (m11 R) (m9 R) (by decide)
private abbrev v128 (R : Reading) := R.op (v11 R) (v12 R)
private theorem m128 (R : Reading) : R.m (v128 R) = M.y := output (m11 R) (m12 R) (by decide)
private abbrev v129 (R : Reading) := R.op (v11 R) (v13 R)
private theorem m129 (R : Reading) : R.m (v129 R) = M.x := output (m11 R) (m13 R) (by decide)
private abbrev v130 (R : Reading) := R.op (v12 R) (v1 R)
private abbrev v131 (R : Reading) := R.op (v12 R) (v2 R)
private abbrev v132 (R : Reading) := R.op (v12 R) (v3 R)
private abbrev v133 (R : Reading) := R.op (v12 R) (v4 R)
private abbrev v134 (R : Reading) := R.op (v12 R) (v5 R)
private abbrev v135 (R : Reading) := R.op (v12 R) (v9 R)
private abbrev v136 (R : Reading) := R.op (v12 R) (v10 R)
private theorem m136 (R : Reading) : R.m (v136 R) = M.y := output (m12 R) (m10 R) (by decide)
private abbrev v137 (R : Reading) := R.op (v12 R) (v11 R)
private theorem m137 (R : Reading) : R.m (v137 R) = M.y := output (m12 R) (m11 R) (by decide)
private abbrev v138 (R : Reading) := R.op (v12 R) (v13 R)
private abbrev v139 (R : Reading) := R.op (v12 R) (v14 R)
private abbrev v140 (R : Reading) := R.op (v12 R) (v15 R)
private theorem m140 (R : Reading) : R.m (v140 R) = M.y := output (m12 R) (m15 R) (by decide)
private abbrev v141 (R : Reading) := R.op (v13 R) (v0 R)
private abbrev v142 (R : Reading) := R.op (v13 R) (v2 R)
private abbrev v143 (R : Reading) := R.op (v13 R) (v3 R)
private abbrev v144 (R : Reading) := R.op (v13 R) (v6 R)
private abbrev v145 (R : Reading) := R.op (v13 R) (v7 R)
private abbrev v146 (R : Reading) := R.op (v13 R) (v8 R)
private abbrev v147 (R : Reading) := R.op (v13 R) (v10 R)
private theorem m147 (R : Reading) : R.m (v147 R) = M.x := output (m13 R) (m10 R) (by decide)
private abbrev v148 (R : Reading) := R.op (v13 R) (v11 R)
private theorem m148 (R : Reading) : R.m (v148 R) = M.x := output (m13 R) (m11 R) (by decide)
private abbrev v149 (R : Reading) := R.op (v13 R) (v12 R)
private abbrev v150 (R : Reading) := R.op (v13 R) (v14 R)
private theorem m150 (R : Reading) : R.m (v150 R) = M.x := output (m13 R) (m14 R) (by decide)
private abbrev v151 (R : Reading) := R.op (v13 R) (v15 R)
private abbrev v152 (R : Reading) := R.op (v14 R) (v0 R)
private theorem m152 (R : Reading) : R.m (v152 R) = M.y := output (m14 R) (m0 R) (by decide)
private abbrev v153 (R : Reading) := R.op (v14 R) (v1 R)
private abbrev v154 (R : Reading) := R.op (v14 R) (v4 R)
private theorem m154 (R : Reading) : R.m (v154 R) = M.x := output (m14 R) (m4 R) (by decide)
private abbrev v155 (R : Reading) := R.op (v14 R) (v5 R)
private theorem m155 (R : Reading) : R.m (v155 R) = M.x := output (m14 R) (m5 R) (by decide)
private abbrev v156 (R : Reading) := R.op (v14 R) (v6 R)
private theorem m156 (R : Reading) : R.m (v156 R) = M.y := output (m14 R) (m6 R) (by decide)
private abbrev v157 (R : Reading) := R.op (v14 R) (v7 R)
private abbrev v158 (R : Reading) := R.op (v14 R) (v8 R)
private theorem m158 (R : Reading) : R.m (v158 R) = M.y := output (m14 R) (m8 R) (by decide)
private abbrev v159 (R : Reading) := R.op (v14 R) (v9 R)
private abbrev v160 (R : Reading) := R.op (v14 R) (v12 R)
private abbrev v161 (R : Reading) := R.op (v14 R) (v13 R)
private theorem m161 (R : Reading) : R.m (v161 R) = M.x := output (m14 R) (m13 R) (by decide)
private abbrev v162 (R : Reading) := R.op (v15 R) (v0 R)
private abbrev v163 (R : Reading) := R.op (v15 R) (v1 R)
private theorem m163 (R : Reading) : R.m (v163 R) = M.x := output (m15 R) (m1 R) (by decide)
private abbrev v164 (R : Reading) := R.op (v15 R) (v4 R)
private abbrev v165 (R : Reading) := R.op (v15 R) (v5 R)
private theorem m165 (R : Reading) : R.m (v165 R) = M.x := output (m15 R) (m5 R) (by decide)
private abbrev v166 (R : Reading) := R.op (v15 R) (v6 R)
private theorem m166 (R : Reading) : R.m (v166 R) = M.y := output (m15 R) (m6 R) (by decide)
private abbrev v167 (R : Reading) := R.op (v15 R) (v7 R)
private theorem m167 (R : Reading) : R.m (v167 R) = M.y := output (m15 R) (m7 R) (by decide)
private abbrev v168 (R : Reading) := R.op (v15 R) (v8 R)
private abbrev v169 (R : Reading) := R.op (v15 R) (v9 R)
private theorem m169 (R : Reading) : R.m (v169 R) = M.x := output (m15 R) (m9 R) (by decide)
private abbrev v170 (R : Reading) := R.op (v15 R) (v12 R)
private theorem m170 (R : Reading) : R.m (v170 R) = M.y := output (m15 R) (m12 R) (by decide)
private abbrev v171 (R : Reading) := R.op (v15 R) (v13 R)
private theorem r0 (R : Reading) : R.op (v0 R) (v1 R) = (v2 R) := rfl
private theorem r1 (R : Reading) : R.op (v0 R) (v2 R) = (v4 R) := rfl
private theorem r2 (R : Reading) : R.op (v0 R) (v3 R) = (v5 R) := rfl
private theorem r3 (R : Reading) : R.op (v0 R) (v4 R) = (v10 R) := rfl
private theorem r4 (R : Reading) : R.op (v1 R) (v0 R) = (v3 R) := rfl
private theorem r5 (R : Reading) : R.op (v1 R) (v2 R) = (v6 R) := rfl
private theorem r6 (R : Reading) : R.op (v1 R) (v3 R) = (v7 R) := rfl
private theorem r7 (R : Reading) : R.op (v1 R) (v7 R) = (v11 R) := rfl
private theorem r8 (R : Reading) : R.op (v2 R) (v1 R) = (v8 R) := rfl
private theorem r9 (R : Reading) : R.op (v2 R) (v4 R) = (v12 R) := rfl
private theorem r10 (R : Reading) : R.op (v3 R) (v0 R) = (v9 R) := rfl
private theorem r11 (R : Reading) : R.op (v3 R) (v7 R) = (v13 R) := rfl
private theorem r12 (R : Reading) : R.op (v0 R) (v13 R) = (v14 R) := rfl
private theorem r13 (R : Reading) : R.op (v1 R) (v12 R) = (v15 R) := rfl
private theorem r14 (R : Reading) : R.op (v0 R) (v5 R) = (v16 R) := rfl
private theorem r15 (R : Reading) : R.op (v0 R) (v9 R) = (v17 R) := rfl
private theorem r16 (R : Reading) : R.op (v0 R) (v10 R) = (v18 R) := rfl
private theorem r17 (R : Reading) : R.op (v0 R) (v11 R) = (v19 R) := rfl
private theorem r18 (R : Reading) : R.op (v0 R) (v14 R) = (v20 R) := rfl
private theorem r19 (R : Reading) : R.op (v0 R) (v15 R) = (v21 R) := rfl
private theorem r20 (R : Reading) : R.op (v1 R) (v6 R) = (v22 R) := rfl
private theorem r21 (R : Reading) : R.op (v1 R) (v8 R) = (v23 R) := rfl
private theorem r22 (R : Reading) : R.op (v1 R) (v10 R) = (v24 R) := rfl
private theorem r23 (R : Reading) : R.op (v1 R) (v11 R) = (v25 R) := rfl
private theorem r24 (R : Reading) : R.op (v1 R) (v14 R) = (v26 R) := rfl
private theorem r25 (R : Reading) : R.op (v1 R) (v15 R) = (v27 R) := rfl
private theorem r26 (R : Reading) : R.op (v2 R) (v0 R) = (v28 R) := rfl
private theorem r27 (R : Reading) : R.op (v2 R) (v5 R) = (v29 R) := rfl
private theorem r28 (R : Reading) : R.op (v2 R) (v6 R) = (v30 R) := rfl
private theorem r29 (R : Reading) : R.op (v2 R) (v7 R) = (v31 R) := rfl
private theorem r30 (R : Reading) : R.op (v2 R) (v8 R) = (v32 R) := rfl
private theorem r31 (R : Reading) : R.op (v2 R) (v9 R) = (v33 R) := rfl
private theorem r32 (R : Reading) : R.op (v2 R) (v12 R) = (v34 R) := rfl
private theorem r33 (R : Reading) : R.op (v2 R) (v13 R) = (v35 R) := rfl
private theorem r34 (R : Reading) : R.op (v3 R) (v1 R) = (v36 R) := rfl
private theorem r35 (R : Reading) : R.op (v3 R) (v4 R) = (v37 R) := rfl
private theorem r36 (R : Reading) : R.op (v3 R) (v5 R) = (v38 R) := rfl
private theorem r37 (R : Reading) : R.op (v3 R) (v6 R) = (v39 R) := rfl
private theorem r38 (R : Reading) : R.op (v3 R) (v8 R) = (v40 R) := rfl
private theorem r39 (R : Reading) : R.op (v3 R) (v9 R) = (v41 R) := rfl
private theorem r40 (R : Reading) : R.op (v3 R) (v12 R) = (v42 R) := rfl
private theorem r41 (R : Reading) : R.op (v3 R) (v13 R) = (v43 R) := rfl
private theorem r42 (R : Reading) : R.op (v4 R) (v0 R) = (v44 R) := rfl
private theorem r43 (R : Reading) : R.op (v4 R) (v2 R) = (v45 R) := rfl
private theorem r44 (R : Reading) : R.op (v4 R) (v3 R) = (v46 R) := rfl
private theorem r45 (R : Reading) : R.op (v4 R) (v6 R) = (v47 R) := rfl
private theorem r46 (R : Reading) : R.op (v4 R) (v7 R) = (v48 R) := rfl
private theorem r47 (R : Reading) : R.op (v4 R) (v8 R) = (v49 R) := rfl
private theorem r48 (R : Reading) : R.op (v4 R) (v10 R) = (v50 R) := rfl
private theorem r49 (R : Reading) : R.op (v4 R) (v11 R) = (v51 R) := rfl
private theorem r50 (R : Reading) : R.op (v4 R) (v12 R) = (v52 R) := rfl
private theorem r51 (R : Reading) : R.op (v4 R) (v14 R) = (v53 R) := rfl
private theorem r52 (R : Reading) : R.op (v4 R) (v15 R) = (v54 R) := rfl
private theorem r53 (R : Reading) : R.op (v5 R) (v0 R) = (v55 R) := rfl
private theorem r54 (R : Reading) : R.op (v5 R) (v2 R) = (v56 R) := rfl
private theorem r55 (R : Reading) : R.op (v5 R) (v3 R) = (v57 R) := rfl
private theorem r56 (R : Reading) : R.op (v5 R) (v6 R) = (v58 R) := rfl
private theorem r57 (R : Reading) : R.op (v5 R) (v7 R) = (v59 R) := rfl
private theorem r58 (R : Reading) : R.op (v5 R) (v8 R) = (v60 R) := rfl
private theorem r59 (R : Reading) : R.op (v5 R) (v10 R) = (v61 R) := rfl
private theorem r60 (R : Reading) : R.op (v5 R) (v11 R) = (v62 R) := rfl
private theorem r61 (R : Reading) : R.op (v5 R) (v12 R) = (v63 R) := rfl
private theorem r62 (R : Reading) : R.op (v5 R) (v14 R) = (v64 R) := rfl
private theorem r63 (R : Reading) : R.op (v5 R) (v15 R) = (v65 R) := rfl
private theorem r64 (R : Reading) : R.op (v6 R) (v1 R) = (v66 R) := rfl
private theorem r65 (R : Reading) : R.op (v6 R) (v2 R) = (v67 R) := rfl
private theorem r66 (R : Reading) : R.op (v6 R) (v3 R) = (v68 R) := rfl
private theorem r67 (R : Reading) : R.op (v6 R) (v4 R) = (v69 R) := rfl
private theorem r68 (R : Reading) : R.op (v6 R) (v5 R) = (v70 R) := rfl
private theorem r69 (R : Reading) : R.op (v6 R) (v9 R) = (v71 R) := rfl
private theorem r70 (R : Reading) : R.op (v6 R) (v10 R) = (v72 R) := rfl
private theorem r71 (R : Reading) : R.op (v6 R) (v11 R) = (v73 R) := rfl
private theorem r72 (R : Reading) : R.op (v6 R) (v13 R) = (v74 R) := rfl
private theorem r73 (R : Reading) : R.op (v6 R) (v14 R) = (v75 R) := rfl
private theorem r74 (R : Reading) : R.op (v6 R) (v15 R) = (v76 R) := rfl
private theorem r75 (R : Reading) : R.op (v7 R) (v1 R) = (v77 R) := rfl
private theorem r76 (R : Reading) : R.op (v7 R) (v2 R) = (v78 R) := rfl
private theorem r77 (R : Reading) : R.op (v7 R) (v3 R) = (v79 R) := rfl
private theorem r78 (R : Reading) : R.op (v7 R) (v4 R) = (v80 R) := rfl
private theorem r79 (R : Reading) : R.op (v7 R) (v5 R) = (v81 R) := rfl
private theorem r80 (R : Reading) : R.op (v7 R) (v9 R) = (v82 R) := rfl
private theorem r81 (R : Reading) : R.op (v7 R) (v10 R) = (v83 R) := rfl
private theorem r82 (R : Reading) : R.op (v7 R) (v11 R) = (v84 R) := rfl
private theorem r83 (R : Reading) : R.op (v7 R) (v13 R) = (v85 R) := rfl
private theorem r84 (R : Reading) : R.op (v7 R) (v14 R) = (v86 R) := rfl
private theorem r85 (R : Reading) : R.op (v7 R) (v15 R) = (v87 R) := rfl
private theorem r86 (R : Reading) : R.op (v8 R) (v1 R) = (v88 R) := rfl
private theorem r87 (R : Reading) : R.op (v8 R) (v2 R) = (v89 R) := rfl
private theorem r88 (R : Reading) : R.op (v8 R) (v3 R) = (v90 R) := rfl
private theorem r89 (R : Reading) : R.op (v8 R) (v4 R) = (v91 R) := rfl
private theorem r90 (R : Reading) : R.op (v8 R) (v5 R) = (v92 R) := rfl
private theorem r91 (R : Reading) : R.op (v8 R) (v9 R) = (v93 R) := rfl
private theorem r92 (R : Reading) : R.op (v8 R) (v10 R) = (v94 R) := rfl
private theorem r93 (R : Reading) : R.op (v8 R) (v11 R) = (v95 R) := rfl
private theorem r94 (R : Reading) : R.op (v8 R) (v13 R) = (v96 R) := rfl
private theorem r95 (R : Reading) : R.op (v8 R) (v14 R) = (v97 R) := rfl
private theorem r96 (R : Reading) : R.op (v8 R) (v15 R) = (v98 R) := rfl
private theorem r97 (R : Reading) : R.op (v9 R) (v0 R) = (v99 R) := rfl
private theorem r98 (R : Reading) : R.op (v9 R) (v2 R) = (v100 R) := rfl
private theorem r99 (R : Reading) : R.op (v9 R) (v3 R) = (v101 R) := rfl
private theorem r100 (R : Reading) : R.op (v9 R) (v6 R) = (v102 R) := rfl
private theorem r101 (R : Reading) : R.op (v9 R) (v7 R) = (v103 R) := rfl
private theorem r102 (R : Reading) : R.op (v9 R) (v8 R) = (v104 R) := rfl
private theorem r103 (R : Reading) : R.op (v9 R) (v10 R) = (v105 R) := rfl
private theorem r104 (R : Reading) : R.op (v9 R) (v11 R) = (v106 R) := rfl
private theorem r105 (R : Reading) : R.op (v9 R) (v12 R) = (v107 R) := rfl
private theorem r106 (R : Reading) : R.op (v9 R) (v14 R) = (v108 R) := rfl
private theorem r107 (R : Reading) : R.op (v9 R) (v15 R) = (v109 R) := rfl
private theorem r108 (R : Reading) : R.op (v10 R) (v0 R) = (v110 R) := rfl
private theorem r109 (R : Reading) : R.op (v10 R) (v1 R) = (v111 R) := rfl
private theorem r110 (R : Reading) : R.op (v10 R) (v4 R) = (v112 R) := rfl
private theorem r111 (R : Reading) : R.op (v10 R) (v5 R) = (v113 R) := rfl
private theorem r112 (R : Reading) : R.op (v10 R) (v6 R) = (v114 R) := rfl
private theorem r113 (R : Reading) : R.op (v10 R) (v7 R) = (v115 R) := rfl
private theorem r114 (R : Reading) : R.op (v10 R) (v8 R) = (v116 R) := rfl
private theorem r115 (R : Reading) : R.op (v10 R) (v9 R) = (v117 R) := rfl
private theorem r116 (R : Reading) : R.op (v10 R) (v12 R) = (v118 R) := rfl
private theorem r117 (R : Reading) : R.op (v10 R) (v13 R) = (v119 R) := rfl
private theorem r118 (R : Reading) : R.op (v11 R) (v0 R) = (v120 R) := rfl
private theorem r119 (R : Reading) : R.op (v11 R) (v1 R) = (v121 R) := rfl
private theorem r120 (R : Reading) : R.op (v11 R) (v4 R) = (v122 R) := rfl
private theorem r121 (R : Reading) : R.op (v11 R) (v5 R) = (v123 R) := rfl
private theorem r122 (R : Reading) : R.op (v11 R) (v6 R) = (v124 R) := rfl
private theorem r123 (R : Reading) : R.op (v11 R) (v7 R) = (v125 R) := rfl
private theorem r124 (R : Reading) : R.op (v11 R) (v8 R) = (v126 R) := rfl
private theorem r125 (R : Reading) : R.op (v11 R) (v9 R) = (v127 R) := rfl
private theorem r126 (R : Reading) : R.op (v11 R) (v12 R) = (v128 R) := rfl
private theorem r127 (R : Reading) : R.op (v11 R) (v13 R) = (v129 R) := rfl
private theorem r128 (R : Reading) : R.op (v12 R) (v1 R) = (v130 R) := rfl
private theorem r129 (R : Reading) : R.op (v12 R) (v2 R) = (v131 R) := rfl
private theorem r130 (R : Reading) : R.op (v12 R) (v3 R) = (v132 R) := rfl
private theorem r131 (R : Reading) : R.op (v12 R) (v4 R) = (v133 R) := rfl
private theorem r132 (R : Reading) : R.op (v12 R) (v5 R) = (v134 R) := rfl
private theorem r133 (R : Reading) : R.op (v12 R) (v9 R) = (v135 R) := rfl
private theorem r134 (R : Reading) : R.op (v12 R) (v10 R) = (v136 R) := rfl
private theorem r135 (R : Reading) : R.op (v12 R) (v11 R) = (v137 R) := rfl
private theorem r136 (R : Reading) : R.op (v12 R) (v13 R) = (v138 R) := rfl
private theorem r137 (R : Reading) : R.op (v12 R) (v14 R) = (v139 R) := rfl
private theorem r138 (R : Reading) : R.op (v12 R) (v15 R) = (v140 R) := rfl
private theorem r139 (R : Reading) : R.op (v13 R) (v0 R) = (v141 R) := rfl
private theorem r140 (R : Reading) : R.op (v13 R) (v2 R) = (v142 R) := rfl
private theorem r141 (R : Reading) : R.op (v13 R) (v3 R) = (v143 R) := rfl
private theorem r142 (R : Reading) : R.op (v13 R) (v6 R) = (v144 R) := rfl
private theorem r143 (R : Reading) : R.op (v13 R) (v7 R) = (v145 R) := rfl
private theorem r144 (R : Reading) : R.op (v13 R) (v8 R) = (v146 R) := rfl
private theorem r145 (R : Reading) : R.op (v13 R) (v10 R) = (v147 R) := rfl
private theorem r146 (R : Reading) : R.op (v13 R) (v11 R) = (v148 R) := rfl
private theorem r147 (R : Reading) : R.op (v13 R) (v12 R) = (v149 R) := rfl
private theorem r148 (R : Reading) : R.op (v13 R) (v14 R) = (v150 R) := rfl
private theorem r149 (R : Reading) : R.op (v13 R) (v15 R) = (v151 R) := rfl
private theorem r150 (R : Reading) : R.op (v14 R) (v0 R) = (v152 R) := rfl
private theorem r151 (R : Reading) : R.op (v14 R) (v1 R) = (v153 R) := rfl
private theorem r152 (R : Reading) : R.op (v14 R) (v4 R) = (v154 R) := rfl
private theorem r153 (R : Reading) : R.op (v14 R) (v5 R) = (v155 R) := rfl
private theorem r154 (R : Reading) : R.op (v14 R) (v6 R) = (v156 R) := rfl
private theorem r155 (R : Reading) : R.op (v14 R) (v7 R) = (v157 R) := rfl
private theorem r156 (R : Reading) : R.op (v14 R) (v8 R) = (v158 R) := rfl
private theorem r157 (R : Reading) : R.op (v14 R) (v9 R) = (v159 R) := rfl
private theorem r158 (R : Reading) : R.op (v14 R) (v12 R) = (v160 R) := rfl
private theorem r159 (R : Reading) : R.op (v14 R) (v13 R) = (v161 R) := rfl
private theorem r160 (R : Reading) : R.op (v15 R) (v0 R) = (v162 R) := rfl
private theorem r161 (R : Reading) : R.op (v15 R) (v1 R) = (v163 R) := rfl
private theorem r162 (R : Reading) : R.op (v15 R) (v4 R) = (v164 R) := rfl
private theorem r163 (R : Reading) : R.op (v15 R) (v5 R) = (v165 R) := rfl
private theorem r164 (R : Reading) : R.op (v15 R) (v6 R) = (v166 R) := rfl
private theorem r165 (R : Reading) : R.op (v15 R) (v7 R) = (v167 R) := rfl
private theorem r166 (R : Reading) : R.op (v15 R) (v8 R) = (v168 R) := rfl
private theorem r167 (R : Reading) : R.op (v15 R) (v9 R) = (v169 R) := rfl
private theorem r168 (R : Reading) : R.op (v15 R) (v12 R) = (v170 R) := rfl
private theorem r169 (R : Reading) : R.op (v15 R) (v13 R) = (v171 R) := rfl
private theorem e28 (R : Reading) (h0 : By R R.X) : (v28 R) = (v5 R) := (((r2 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m0 R) (m1 R) (by decide) (adjust R.op (r0 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (act (m2 R) (m0 R) (by decide) (r26 R))) rfl)).symm
private theorem e44 (R : Reading) (h0 : By R R.X) : (v44 R) = (v16 R) := (((r14 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m0 R) (m2 R) (by decide) (adjust R.op (r1 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (act (m4 R) (m0 R) (by decide) (r42 R))) rfl)).symm
private theorem e32 (R : Reading) (h1 : By R R.Y) : (v32 R) = (v4 R) := (((r30 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m0 R) (m2 R) (by decide) (adjust R.op (r1 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (hold (m4 R) (m1 R))) rfl))
private theorem e55 (R : Reading) (h0 : By R R.X) : (v55 R) = (v17 R) := (((r15 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m0 R) (m3 R) (by decide) (adjust R.op (r2 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (act (m5 R) (m0 R) (by decide) (r53 R))) rfl)).symm
private theorem r170 (R : Reading) (h1 : By R R.Y) : R.op (v2 R) (v36 R) = (v5 R) := (exchange h1 (m0 R) (m3 R) (by decide) (adjust R.op (r2 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m3 R) (m1 R) (by decide) (r34 R))).trans (hold (m5 R) (m1 R))
private theorem r171 (R : Reading) (h0 : By R R.X) : R.op (v0 R) (v16 R) = (v110 R) := (exchange h0 (m0 R) (m4 R) (by decide) (adjust R.op (r3 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (act (m10 R) (m0 R) (by decide) (r108 R))
private theorem e111 (R : Reading) (h1 : By R R.Y) : (v111 R) = (v12 R) := (((r9 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m0 R) (m4 R) (by decide) (adjust R.op (r3 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (hold (m4 R) (m1 R))).trans (act (m10 R) (m1 R) (by decide) (r109 R))) rfl)).symm
private theorem e36 (R : Reading) (h1 : By R R.Y) : (v36 R) = (v6 R) := (((r5 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m1 R) (m0 R) (by decide) (adjust R.op (r4 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (act (m3 R) (m1 R) (by decide) (r34 R))) rfl)).symm
private theorem e38 (R : Reading) (h0 : By R R.X) : (v38 R) = (v6 R) := (((r36 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m1 R) (m2 R) (by decide) (adjust R.op (r5 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (hold (m6 R) (m0 R))) rfl))
private theorem e66 (R : Reading) (h1 : By R R.Y) : (v66 R) = (v23 R) := (((r21 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m1 R) (m2 R) (by decide) (adjust R.op (r5 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (act (m6 R) (m1 R) (by decide) (r64 R))) rfl)).symm
private theorem e41 (R : Reading) (h0 : By R R.X) : (v41 R) = (v7 R) := (((r39 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m1 R) (m3 R) (by decide) (adjust R.op (r6 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (hold (m7 R) (m0 R))) rfl))
private theorem e77 (R : Reading) (h1 : By R R.Y) : (v77 R) = (v22 R) := (((r20 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m1 R) (m3 R) (by decide) (adjust R.op (r6 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).trans (act (m7 R) (m1 R) (by decide) (r75 R))) rfl)).symm
private theorem e120 (R : Reading) (h0 : By R R.X) : (v120 R) = (v13 R) := (((r11 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m1 R) (m7 R) (by decide) (adjust R.op (r7 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (hold (m7 R) (m0 R))).trans (act (m11 R) (m0 R) (by decide) (r118 R))) rfl)).symm
private theorem r172 (R : Reading) (h1 : By R R.Y) : R.op (v1 R) (v22 R) = (v121 R) := (exchange h1 (m1 R) (m7 R) (by decide) (adjust R.op (r7 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (act (m11 R) (m1 R) (by decide) (r119 R))
private theorem e57 (R : Reading) (h0 : By R R.X) : (v57 R) = (v8 R) := (((r55 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m2 R) (m1 R) (by decide) (adjust R.op (r8 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (hold (m8 R) (m0 R))) rfl))
private theorem r173 (R : Reading) (h0 : By R R.X) : R.op (v5 R) (v16 R) = (v12 R) := (exchange h0 (m2 R) (m4 R) (by decide) (adjust R.op (r9 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m12 R) (m0 R))
private theorem e130 (R : Reading) (h1 : By R R.Y) : (v130 R) = (v91 R) := (((r89 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m2 R) (m4 R) (by decide) (adjust R.op (r9 R) rfl rfl rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (hold (m4 R) (m1 R))).trans (act (m12 R) (m1 R) (by decide) (r128 R))) rfl)).symm
private theorem e67 (R : Reading) (h1 : By R R.Y) : (v67 R) = (v9 R) := (((r65 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m3 R) (m0 R) (by decide) (adjust R.op (r10 R) rfl rfl rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (hold (m9 R) (m1 R))) rfl))
private theorem e141 (R : Reading) (h0 : By R R.X) : (v141 R) = (v103 R) := (((r101 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m3 R) (m7 R) (by decide) (adjust R.op (r11 R) rfl rfl rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (hold (m7 R) (m0 R))).trans (act (m13 R) (m0 R) (by decide) (r139 R))) rfl)).symm
private theorem r174 (R : Reading) (h1 : By R R.Y) : R.op (v6 R) (v22 R) = (v13 R) := (exchange h1 (m3 R) (m7 R) (by decide) (adjust R.op (r11 R) rfl rfl rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m13 R) (m1 R))
private theorem r175 (R : Reading) (h0 : By R R.X) : R.op (v0 R) (v103 R) = (v152 R) := (exchange h0 (m0 R) (m13 R) (by decide) (adjust R.op (r12 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (act (m14 R) (m0 R) (by decide) (r150 R))
private theorem e153 (R : Reading) (h1 : By R R.Y) : (v153 R) = (v35 R) := (((r33 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m0 R) (m13 R) (by decide) (adjust R.op (r12 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (hold (m13 R) (m1 R))).trans (act (m14 R) (m1 R) (by decide) (r151 R))) rfl)).symm
private theorem e162 (R : Reading) (h0 : By R R.X) : (v162 R) = (v42 R) := (((r40 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m1 R) (m12 R) (by decide) (adjust R.op (r13 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (hold (m12 R) (m0 R))).trans (act (m15 R) (m0 R) (by decide) (r160 R))) rfl)).symm
private theorem r176 (R : Reading) (h1 : By R R.Y) : R.op (v1 R) (v91 R) = (v163 R) := (exchange h1 (m1 R) (m12 R) (by decide) (adjust R.op (r13 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))).trans (act (m15 R) (m1 R) (by decide) (r161 R))
private theorem r177 (R : Reading) (h1 : By R R.Y) : R.op (v16 R) (v1 R) = (v29 R) := (act (m16 R) (m1 R) (by decide) (Eq.refl (R.op (v16 R) (v1 R)))).symm.trans ((exchange h1 (m0 R) (m5 R) (by decide) (adjust R.op (r14 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (hold (m5 R) (m1 R))).symm.trans (r27 R))
private theorem r178 (R : Reading) (h1 : By R R.Y) : R.op (v17 R) (v1 R) = (v33 R) := (act (m17 R) (m1 R) (by decide) (Eq.refl (R.op (v17 R) (v1 R)))).symm.trans ((exchange h1 (m0 R) (m9 R) (by decide) (adjust R.op (r15 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (hold (m9 R) (m1 R))).symm.trans (r31 R))
private theorem e34 (R : Reading) (h1 : By R R.Y) : (v34 R) = (v18 R) := (((r32 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m0 R) (m10 R) (by decide) (adjust R.op (r16 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).trans (hold (m18 R) (m1 R))) rfl))
private theorem r179 (R : Reading) (h0 : By R R.X) : R.op (v19 R) (v0 R) = (v14 R) := (act (m19 R) (m0 R) (by decide) (Eq.refl (R.op (v19 R) (v0 R)))).symm.trans ((exchange h0 (m0 R) (m11 R) (by decide) (adjust R.op (r17 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).symm.trans (r12 R))
private theorem r180 (R : Reading) (h1 : By R R.Y) : R.op (v2 R) (v121 R) = (v19 R) := (exchange h1 (m0 R) (m11 R) (by decide) (adjust R.op (r17 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (hold (m19 R) (m1 R))
private theorem r182 (R : Reading) (h1 : By R R.Y) : R.op (v2 R) (v163 R) = (v21 R) := (exchange h1 (m0 R) (m15 R) (by decide) (adjust R.op (r19 R) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m15 R) (m1 R) (by decide) (r161 R))).trans (hold (m21 R) (m1 R))
private theorem r183 (R : Reading) (h0 : By R R.X) : R.op (v22 R) (v0 R) = (v39 R) := (act (m22 R) (m0 R) (by decide) (Eq.refl (R.op (v22 R) (v0 R)))).symm.trans ((exchange h0 (m1 R) (m6 R) (by decide) (adjust R.op (r20 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (hold (m6 R) (m0 R))).symm.trans (r37 R))
private theorem r184 (R : Reading) (h0 : By R R.X) : R.op (v23 R) (v0 R) = (v40 R) := (act (m23 R) (m0 R) (by decide) (Eq.refl (R.op (v23 R) (v0 R)))).symm.trans ((exchange h0 (m1 R) (m8 R) (by decide) (adjust R.op (r21 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (hold (m8 R) (m0 R))).symm.trans (r38 R))
private theorem r185 (R : Reading) (h0 : By R R.X) : R.op (v3 R) (v110 R) = (v24 R) := (exchange h0 (m1 R) (m10 R) (by decide) (adjust R.op (r22 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (hold (m24 R) (m0 R))
private theorem r186 (R : Reading) (h1 : By R R.Y) : R.op (v24 R) (v1 R) = (v15 R) := (act (m24 R) (m1 R) (by decide) (Eq.refl (R.op (v24 R) (v1 R)))).symm.trans ((exchange h1 (m1 R) (m10 R) (by decide) (adjust R.op (r22 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).symm.trans (r13 R))
private theorem e43 (R : Reading) (h0 : By R R.X) : (v43 R) = (v25 R) := (((r41 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m1 R) (m11 R) (by decide) (adjust R.op (r23 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).trans (hold (m25 R) (m0 R))) rfl))
private theorem r187 (R : Reading) (h0 : By R R.X) : R.op (v3 R) (v152 R) = (v26 R) := (exchange h0 (m1 R) (m14 R) (by decide) (adjust R.op (r24 R) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m14 R) (m0 R) (by decide) (r150 R))).trans (hold (m26 R) (m0 R))
private theorem e89 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v89 R) = (v5 R) := (((r87 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m2 R) (m0 R) (by decide) (adjust R.op (r26 R) rfl rfl (e28 R h0)) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (hold (m5 R) (m1 R))) rfl))
private theorem r189 (R : Reading) (h0 : By R R.X) : R.op (v5 R) (v17 R) = (v29 R) := (exchange h0 (m2 R) (m5 R) (by decide) (adjust R.op (r27 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m29 R) (m0 R))
private theorem r190 (R : Reading) (h1 : By R R.Y) : R.op (v29 R) (v1 R) = (v92 R) := (act (m29 R) (m1 R) (by decide) (Eq.refl (R.op (v29 R) (v1 R)))).symm.trans ((exchange h1 (m2 R) (m5 R) (by decide) (adjust R.op (r27 R) rfl rfl rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (hold (m5 R) (m1 R))).symm.trans (r90 R))
private theorem r191 (R : Reading) (h0 : By R R.X) : R.op (v30 R) (v0 R) = (v58 R) := (act (m30 R) (m0 R) (by decide) (Eq.refl (R.op (v30 R) (v0 R)))).symm.trans ((exchange h0 (m2 R) (m6 R) (by decide) (adjust R.op (r28 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (hold (m6 R) (m0 R))).symm.trans (r56 R))
private theorem r192 (R : Reading) (h1 : By R R.Y) : R.op (v8 R) (v23 R) = (v30 R) := (exchange h1 (m2 R) (m6 R) (by decide) (adjust R.op (r28 R) rfl rfl rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m30 R) (m1 R))
private theorem r194 (R : Reading) (h1 : By R R.Y) : R.op (v8 R) (v22 R) = (v31 R) := (exchange h1 (m2 R) (m7 R) (by decide) (adjust R.op (r29 R) rfl rfl rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m31 R) (m1 R))
private theorem e60 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v60 R) = (v16 R) := (((r58 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m2 R) (m8 R) (by decide) (adjust R.op (r30 R) rfl rfl (e32 R h1)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (hold (m8 R) (m0 R))).trans (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))) rfl))
private theorem r195 (R : Reading) (h1 : By R R.Y) : R.op (v8 R) (v88 R) = (v4 R) := (exchange h1 (m2 R) (m8 R) (by decide) (adjust R.op (r30 R) rfl rfl (e32 R h1)) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m8 R) (m1 R) (by decide) (r86 R))).trans (hold (m4 R) (m1 R))
private theorem r196 (R : Reading) (h0 : By R R.X) : R.op (v5 R) (v99 R) = (v33 R) := (exchange h0 (m2 R) (m9 R) (by decide) (adjust R.op (r31 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (act (m9 R) (m0 R) (by decide) (r97 R))).trans (hold (m33 R) (m0 R))
private theorem r197 (R : Reading) (h1 : By R R.Y) : R.op (v33 R) (v1 R) = (v93 R) := (act (m33 R) (m1 R) (by decide) (Eq.refl (R.op (v33 R) (v1 R)))).symm.trans ((exchange h1 (m2 R) (m9 R) (by decide) (adjust R.op (r31 R) rfl rfl rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (hold (m9 R) (m1 R))).symm.trans (r91 R))
private theorem r198 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v18 R) (v0 R) = (v63 R) := (act (m18 R) (m0 R) (by decide) (Eq.refl (R.op (v18 R) (v0 R)))).symm.trans ((exchange h0 (m2 R) (m12 R) (by decide) (adjust R.op (r32 R) rfl rfl (e34 R h1)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (hold (m12 R) (m0 R))).symm.trans (r61 R))
private theorem r199 (R : Reading) (h1 : By R R.Y) : R.op (v8 R) (v91 R) = (v18 R) := (exchange h1 (m2 R) (m12 R) (by decide) (adjust R.op (r32 R) rfl rfl (e34 R h1)) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))).trans (hold (m18 R) (m1 R))
private theorem r200 (R : Reading) (h0 : By R R.X) : R.op (v5 R) (v103 R) = (v35 R) := (exchange h0 (m2 R) (m13 R) (by decide) (adjust R.op (r33 R) rfl rfl rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (hold (m35 R) (m0 R))
private theorem e101 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v101 R) = (v6 R) := (((r99 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m3 R) (m1 R) (by decide) (adjust R.op (r34 R) rfl rfl (e36 R h1)) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (hold (m6 R) (m0 R))) rfl))
private theorem r202 (R : Reading) (h0 : By R R.X) : R.op (v9 R) (v16 R) = (v37 R) := (exchange h0 (m3 R) (m4 R) (by decide) (adjust R.op (r35 R) rfl rfl rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m37 R) (m0 R))
private theorem r203 (R : Reading) (h1 : By R R.Y) : R.op (v37 R) (v1 R) = (v69 R) := (act (m37 R) (m1 R) (by decide) (Eq.refl (R.op (v37 R) (v1 R)))).symm.trans ((exchange h1 (m3 R) (m4 R) (by decide) (adjust R.op (r35 R) rfl rfl rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (hold (m4 R) (m1 R))).symm.trans (r67 R))
private theorem r204 (R : Reading) (h0 : By R R.X) : R.op (v9 R) (v17 R) = (v6 R) := (exchange h0 (m3 R) (m5 R) (by decide) (adjust R.op (r36 R) rfl rfl (e38 R h0)) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m6 R) (m0 R))
private theorem e70 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v70 R) = (v23 R) := (((r68 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m3 R) (m5 R) (by decide) (adjust R.op (r36 R) rfl rfl (e38 R h0)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (hold (m5 R) (m1 R))).trans (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))) rfl))
private theorem r205 (R : Reading) (h0 : By R R.X) : R.op (v39 R) (v0 R) = (v102 R) := (act (m39 R) (m0 R) (by decide) (Eq.refl (R.op (v39 R) (v0 R)))).symm.trans ((exchange h0 (m3 R) (m6 R) (by decide) (adjust R.op (r37 R) rfl rfl rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (hold (m6 R) (m0 R))).symm.trans (r100 R))
private theorem r206 (R : Reading) (h1 : By R R.Y) : R.op (v6 R) (v23 R) = (v39 R) := (exchange h1 (m3 R) (m6 R) (by decide) (adjust R.op (r37 R) rfl rfl rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m39 R) (m1 R))
private theorem r207 (R : Reading) (h0 : By R R.X) : R.op (v40 R) (v0 R) = (v104 R) := (act (m40 R) (m0 R) (by decide) (Eq.refl (R.op (v40 R) (v0 R)))).symm.trans ((exchange h0 (m3 R) (m8 R) (by decide) (adjust R.op (r38 R) rfl rfl rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (hold (m8 R) (m0 R))).symm.trans (r102 R))
private theorem r208 (R : Reading) (h1 : By R R.Y) : R.op (v6 R) (v88 R) = (v40 R) := (exchange h1 (m3 R) (m8 R) (by decide) (adjust R.op (r38 R) rfl rfl rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (act (m8 R) (m1 R) (by decide) (r86 R))).trans (hold (m40 R) (m1 R))
private theorem r209 (R : Reading) (h0 : By R R.X) : R.op (v9 R) (v99 R) = (v7 R) := (exchange h0 (m3 R) (m9 R) (by decide) (adjust R.op (r39 R) rfl rfl (e41 R h0)) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m9 R) (m0 R) (by decide) (r97 R))).trans (hold (m7 R) (m0 R))
private theorem e71 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v71 R) = (v22 R) := (((r69 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m3 R) (m9 R) (by decide) (adjust R.op (r39 R) rfl rfl (e41 R h0)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (hold (m9 R) (m1 R))).trans (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))) rfl))
private theorem r212 (R : Reading) (h0 : By R R.X) : R.op (v9 R) (v103 R) = (v25 R) := (exchange h0 (m3 R) (m13 R) (by decide) (adjust R.op (r41 R) rfl rfl (e43 R h0)) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (hold (m25 R) (m0 R))
private theorem r213 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v25 R) (v1 R) = (v74 R) := (act (m25 R) (m1 R) (by decide) (Eq.refl (R.op (v25 R) (v1 R)))).symm.trans ((exchange h1 (m3 R) (m13 R) (by decide) (adjust R.op (r41 R) rfl rfl (e43 R h0)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (hold (m13 R) (m1 R))).symm.trans (r72 R))
private theorem e45 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v45 R) = (v29 R) := (((r43 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m4 R) (m0 R) (by decide) (adjust R.op (r42 R) rfl rfl (e44 R h0)) (hold (m4 R) (m1 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (act (m16 R) (m1 R) (by decide) (r177 R h1))) rfl))
private theorem e92 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v92 R) = (v49 R) := (((r47 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m4 R) (m2 R) (by decide) (adjust R.op (r43 R) rfl rfl (e45 R h0 h1)) (hold (m4 R) (m1 R)) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (act (m29 R) (m1 R) (by decide) (r190 R h1))) rfl)).symm
private theorem r217 (R : Reading) (h0 : By R R.X) : R.op (v16 R) (v110 R) = (v50 R) := (exchange h0 (m4 R) (m10 R) (by decide) (adjust R.op (r48 R) rfl rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0))) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (hold (m50 R) (m0 R))
private theorem r218 (R : Reading) (h1 : By R R.Y) : R.op (v50 R) (v1 R) = (v52 R) := (act (m50 R) (m1 R) (by decide) (Eq.refl (R.op (v50 R) (v1 R)))).symm.trans ((exchange h1 (m4 R) (m10 R) (by decide) (adjust R.op (r48 R) rfl rfl rfl) (hold (m4 R) (m1 R)) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).symm.trans (r50 R))
private theorem r219 (R : Reading) (h0 : By R R.X) : R.op (v16 R) (v13 R) = (v51 R) := (exchange h0 (m4 R) (m11 R) (by decide) (adjust R.op (r49 R) rfl rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0))) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).trans (hold (m51 R) (m0 R))
private theorem r220 (R : Reading) (h0 : By R R.X) : R.op (v16 R) (v152 R) = (v53 R) := (exchange h0 (m4 R) (m14 R) (by decide) (adjust R.op (r51 R) rfl rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0))) (act (m14 R) (m0 R) (by decide) (r150 R))).trans (hold (m53 R) (m0 R))
private theorem r221 (R : Reading) (h0 : By R R.X) : R.op (v16 R) (v42 R) = (v54 R) := (exchange h0 (m4 R) (m15 R) (by decide) (adjust R.op (r52 R) rfl rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0)))).trans (hold (m54 R) (m0 R))
private theorem e56 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v56 R) = (v33 R) := (((r54 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m5 R) (m0 R) (by decide) (adjust R.op (r53 R) rfl rfl (e55 R h0)) (hold (m5 R) (m1 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (act (m17 R) (m1 R) (by decide) (r178 R h1))) rfl))
private theorem r222 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v5 R) = (v33 R) := (exchange h0 (m5 R) (m2 R) (by decide) (adjust R.op (r54 R) rfl rfl (e56 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (hold (m33 R) (m0 R))
private theorem e93 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v93 R) = (v16 R) := (((r58 R).trans (e60 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m5 R) (m2 R) (by decide) (adjust R.op (r54 R) rfl rfl (e56 R h0 h1)) (hold (m5 R) (m1 R)) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (act (m33 R) (m1 R) (by decide) (r197 R h1))) rfl)).symm
private theorem r223 (R : Reading) (h0 : By R R.X) : R.op (v17 R) (v9 R) = (v8 R) := (exchange h0 (m5 R) (m3 R) (by decide) (adjust R.op (r55 R) rfl rfl (e57 R h0)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (hold (m8 R) (m0 R))
private theorem e88 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v88 R) = (v58 R) := (((r56 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m5 R) (m3 R) (by decide) (adjust R.op (r55 R) rfl rfl (e57 R h0)) (hold (m5 R) (m1 R)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).trans (act (m8 R) (m1 R) (by decide) (r86 R))) rfl)).symm
private theorem r225 (R : Reading) (h0 : By R R.X) : R.op (v17 R) (v110 R) = (v61 R) := (exchange h0 (m5 R) (m10 R) (by decide) (adjust R.op (r59 R) rfl rfl rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (hold (m61 R) (m0 R))
private theorem r226 (R : Reading) (h1 : By R R.Y) : R.op (v61 R) (v1 R) = (v63 R) := (act (m61 R) (m1 R) (by decide) (Eq.refl (R.op (v61 R) (v1 R)))).symm.trans ((exchange h1 (m5 R) (m10 R) (by decide) (adjust R.op (r59 R) rfl rfl rfl) (hold (m5 R) (m1 R)) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).symm.trans (r61 R))
private theorem r227 (R : Reading) (h0 : By R R.X) : R.op (v17 R) (v13 R) = (v62 R) := (exchange h0 (m5 R) (m11 R) (by decide) (adjust R.op (r60 R) rfl rfl rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).trans (hold (m62 R) (m0 R))
private theorem r228 (R : Reading) (h0 : By R R.X) : R.op (v17 R) (v152 R) = (v64 R) := (exchange h0 (m5 R) (m14 R) (by decide) (adjust R.op (r62 R) rfl rfl rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m14 R) (m0 R) (by decide) (r150 R))).trans (hold (m64 R) (m0 R))
private theorem r229 (R : Reading) (h0 : By R R.X) : R.op (v17 R) (v42 R) = (v65 R) := (exchange h0 (m5 R) (m15 R) (by decide) (adjust R.op (r63 R) rfl rfl rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0)))).trans (hold (m65 R) (m0 R))
private theorem e68 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v68 R) = (v40 R) := (((r66 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m6 R) (m1 R) (by decide) (adjust R.op (r64 R) rfl rfl (e66 R h1)) (hold (m6 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (act (m23 R) (m0 R) (by decide) (r184 R h0))) rfl))
private theorem e99 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v99 R) = (v23 R) := (((r68 R).trans (e70 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m6 R) (m2 R) (by decide) (adjust R.op (r65 R) rfl rfl (e67 R h1)) (hold (m6 R) (m0 R)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (act (m9 R) (m0 R) (by decide) (r97 R))) rfl)).symm
private theorem r230 (R : Reading) (h1 : By R R.Y) : R.op (v23 R) (v8 R) = (v9 R) := (exchange h1 (m6 R) (m2 R) (by decide) (adjust R.op (r65 R) rfl rfl (e67 R h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (hold (m9 R) (m1 R))
private theorem e104 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v104 R) = (v22 R) := (((r69 R).trans (e71 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m6 R) (m3 R) (by decide) (adjust R.op (r66 R) rfl rfl (e68 R h0 h1)) (hold (m6 R) (m0 R)) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (act (m40 R) (m0 R) (by decide) (r207 R h0))) rfl)).symm
private theorem r231 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v6 R) = (v40 R) := (exchange h1 (m6 R) (m3 R) (by decide) (adjust R.op (r66 R) rfl rfl (e68 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).trans (hold (m40 R) (m1 R))
private theorem r233 (R : Reading) (h1 : By R R.Y) : R.op (v23 R) (v12 R) = (v72 R) := (exchange h1 (m6 R) (m10 R) (by decide) (adjust R.op (r70 R) rfl rfl rfl) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).trans (hold (m72 R) (m1 R))
private theorem r234 (R : Reading) (h0 : By R R.X) : R.op (v73 R) (v0 R) = (v74 R) := (act (m73 R) (m0 R) (by decide) (Eq.refl (R.op (v73 R) (v0 R)))).symm.trans ((exchange h0 (m6 R) (m11 R) (by decide) (adjust R.op (r71 R) rfl rfl rfl) (hold (m6 R) (m0 R)) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).symm.trans (r72 R))
private theorem r235 (R : Reading) (h1 : By R R.Y) : R.op (v23 R) (v121 R) = (v73 R) := (exchange h1 (m6 R) (m11 R) (by decide) (adjust R.op (r71 R) rfl rfl rfl) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (hold (m73 R) (m1 R))
private theorem r236 (R : Reading) (h1 : By R R.Y) : R.op (v23 R) (v35 R) = (v75 R) := (exchange h1 (m6 R) (m14 R) (by decide) (adjust R.op (r73 R) rfl rfl rfl) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans (e153 R h1)))).trans (hold (m75 R) (m1 R))
private theorem r237 (R : Reading) (h1 : By R R.Y) : R.op (v23 R) (v163 R) = (v76 R) := (exchange h1 (m6 R) (m15 R) (by decide) (adjust R.op (r74 R) rfl rfl rfl) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m15 R) (m1 R) (by decide) (r161 R))).trans (hold (m76 R) (m1 R))
private theorem e79 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v79 R) = (v39 R) := (((r77 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m7 R) (m1 R) (by decide) (adjust R.op (r75 R) rfl rfl (e77 R h1)) (hold (m7 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (act (m22 R) (m0 R) (by decide) (r183 R h0))) rfl))
private theorem e102 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v102 R) = (v82 R) := (((r80 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m7 R) (m3 R) (by decide) (adjust R.op (r77 R) rfl rfl (e79 R h0 h1)) (hold (m7 R) (m0 R)) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (act (m39 R) (m0 R) (by decide) (r205 R h0))) rfl)).symm
private theorem r241 (R : Reading) (h1 : By R R.Y) : R.op (v22 R) (v12 R) = (v83 R) := (exchange h1 (m7 R) (m10 R) (by decide) (adjust R.op (r81 R) rfl rfl rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1))) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).trans (hold (m83 R) (m1 R))
private theorem r242 (R : Reading) (h0 : By R R.X) : R.op (v84 R) (v0 R) = (v85 R) := (act (m84 R) (m0 R) (by decide) (Eq.refl (R.op (v84 R) (v0 R)))).symm.trans ((exchange h0 (m7 R) (m11 R) (by decide) (adjust R.op (r82 R) rfl rfl rfl) (hold (m7 R) (m0 R)) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).symm.trans (r83 R))
private theorem r243 (R : Reading) (h1 : By R R.Y) : R.op (v22 R) (v121 R) = (v84 R) := (exchange h1 (m7 R) (m11 R) (by decide) (adjust R.op (r82 R) rfl rfl rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1))) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (hold (m84 R) (m1 R))
private theorem r245 (R : Reading) (h1 : By R R.Y) : R.op (v22 R) (v163 R) = (v87 R) := (exchange h1 (m7 R) (m15 R) (by decide) (adjust R.op (r85 R) rfl rfl rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1))) (act (m15 R) (m1 R) (by decide) (r161 R))).trans (hold (m87 R) (m1 R))
private theorem r246 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v0 R) = (v90 R) := (act (m58 R) (m0 R) (by decide) (Eq.refl (R.op (v58 R) (v0 R)))).symm.trans ((exchange h0 (m8 R) (m1 R) (by decide) (adjust R.op (r86 R) rfl rfl (e88 R h0 h1)) (hold (m8 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).symm.trans (r88 R))
private theorem e49 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v49 R) = (v17 R) := (((r90 R).trans (e92 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m8 R) (m2 R) (by decide) (adjust R.op (r87 R) rfl rfl (e89 R h0 h1)) (hold (m8 R) (m0 R)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))) rfl))
private theorem r247 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v8 R) = (v5 R) := (exchange h1 (m8 R) (m2 R) (by decide) (adjust R.op (r87 R) rfl rfl (e89 R h0 h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (hold (m5 R) (m1 R))
private theorem r249 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v6 R) = (v90 R) := (exchange h1 (m8 R) (m3 R) (by decide) (adjust R.op (r88 R) rfl rfl rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).trans (hold (m90 R) (m1 R))
private theorem r251 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v16 R) (v0 R) = (v30 R) := (act (m16 R) (m0 R) (by decide) (Eq.refl (R.op (v16 R) (v0 R)))).symm.trans ((exchange h0 (m8 R) (m9 R) (by decide) (adjust R.op (r91 R) rfl rfl (e93 R h0 h1)) (hold (m8 R) (m0 R)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).symm.trans (r192 R h1))
private theorem r252 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v9 R) = (v29 R) := (exchange h1 (m8 R) (m9 R) (by decide) (adjust R.op (r91 R) rfl rfl (e93 R h0 h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (hold (m9 R) (m1 R))).trans (act (m16 R) (m1 R) (by decide) (r177 R h1))
private theorem r253 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v12 R) = (v94 R) := (exchange h1 (m8 R) (m10 R) (by decide) (adjust R.op (r92 R) rfl rfl rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).trans (hold (m94 R) (m1 R))
private theorem r254 (R : Reading) (h0 : By R R.X) : R.op (v95 R) (v0 R) = (v96 R) := (act (m95 R) (m0 R) (by decide) (Eq.refl (R.op (v95 R) (v0 R)))).symm.trans ((exchange h0 (m8 R) (m11 R) (by decide) (adjust R.op (r93 R) rfl rfl rfl) (hold (m8 R) (m0 R)) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).symm.trans (r94 R))
private theorem r255 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v121 R) = (v95 R) := (exchange h1 (m8 R) (m11 R) (by decide) (adjust R.op (r93 R) rfl rfl rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (hold (m95 R) (m1 R))
private theorem r256 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v35 R) = (v97 R) := (exchange h1 (m8 R) (m14 R) (by decide) (adjust R.op (r95 R) rfl rfl rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans (e153 R h1)))).trans (hold (m97 R) (m1 R))
private theorem r257 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v58 R) (v163 R) = (v98 R) := (exchange h1 (m8 R) (m15 R) (by decide) (adjust R.op (r96 R) rfl rfl rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1))) (act (m15 R) (m1 R) (by decide) (r161 R))).trans (hold (m98 R) (m1 R))
private theorem r258 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v1 R) = (v100 R) := (act (m23 R) (m1 R) (by decide) (Eq.refl (R.op (v23 R) (v1 R)))).symm.trans ((exchange h1 (m9 R) (m0 R) (by decide) (adjust R.op (r97 R) rfl rfl (e99 R h0 h1)) (hold (m9 R) (m1 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).symm.trans (r98 R))
private theorem r259 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v5 R) = (v100 R) := (exchange h0 (m9 R) (m2 R) (by decide) (adjust R.op (r98 R) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).trans (hold (m100 R) (m0 R))
private theorem r261 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v9 R) = (v6 R) := (exchange h0 (m9 R) (m3 R) (by decide) (adjust R.op (r99 R) rfl rfl (e101 R h0 h1)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (hold (m6 R) (m0 R))
private theorem e82 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v82 R) = (v23 R) := (((r100 R).trans (e102 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m9 R) (m3 R) (by decide) (adjust R.op (r99 R) rfl rfl (e101 R h0 h1)) (hold (m9 R) (m1 R)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).trans (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))) rfl))
private theorem r262 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v9 R) (v23 R) = (v100 R) := (exchange h1 (m9 R) (m6 R) (by decide) (adjust R.op (r100 R) rfl rfl ((e102 R h0 h1).trans (e82 R h0 h1))) (hold (m9 R) (m1 R)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (act (m23 R) (m1 R) (by decide) (r258 R h0 h1))
private theorem e39 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v39 R) = (v9 R) := (((r230 R h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m9 R) (m8 R) (by decide) (adjust R.op (r102 R) rfl rfl (e104 R h0 h1)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (hold (m8 R) (m0 R))).trans (act (m22 R) (m0 R) (by decide) (r183 R h0))) rfl)).symm
private theorem r263 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v110 R) = (v105 R) := (exchange h0 (m9 R) (m10 R) (by decide) (adjust R.op (r103 R) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (hold (m105 R) (m0 R))
private theorem r264 (R : Reading) (h1 : By R R.Y) : R.op (v105 R) (v1 R) = (v107 R) := (act (m105 R) (m1 R) (by decide) (Eq.refl (R.op (v105 R) (v1 R)))).symm.trans ((exchange h1 (m9 R) (m10 R) (by decide) (adjust R.op (r103 R) rfl rfl rfl) (hold (m9 R) (m1 R)) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).symm.trans (r105 R))
private theorem r265 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v13 R) = (v106 R) := (exchange h0 (m9 R) (m11 R) (by decide) (adjust R.op (r104 R) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).trans (hold (m106 R) (m0 R))
private theorem r267 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v152 R) = (v108 R) := (exchange h0 (m9 R) (m14 R) (by decide) (adjust R.op (r106 R) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m14 R) (m0 R) (by decide) (r150 R))).trans (hold (m108 R) (m0 R))
private theorem r268 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v42 R) = (v109 R) := (exchange h0 (m9 R) (m15 R) (by decide) (adjust R.op (r107 R) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0)))).trans (hold (m109 R) (m0 R))
private theorem e131 (R : Reading) (h1 : By R R.Y) : (v131 R) = (v110 R) := (((r129 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m10 R) (m0 R) (by decide) (adjust R.op (r108 R) rfl rfl rfl) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1))) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (hold (m110 R) (m1 R))) rfl))
private theorem r269 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v110 R) (v3 R) = (v12 R) := (exchange h0 (m10 R) (m1 R) (by decide) (adjust R.op (r109 R) rfl rfl (e111 R h1)) (act (m10 R) (m0 R) (by decide) (r108 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (hold (m12 R) (m0 R))
private theorem r270 (R : Reading) (h0 : By R R.X) : R.op (v110 R) (v16 R) = (v112 R) := (exchange h0 (m10 R) (m4 R) (by decide) (adjust R.op (r110 R) rfl rfl rfl) (act (m10 R) (m0 R) (by decide) (r108 R)) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m112 R) (m0 R))
private theorem r272 (R : Reading) (h0 : By R R.X) : R.op (v110 R) (v17 R) = (v113 R) := (exchange h0 (m10 R) (m5 R) (by decide) (adjust R.op (r111 R) rfl rfl rfl) (act (m10 R) (m0 R) (by decide) (r108 R)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m113 R) (m0 R))
private theorem r274 (R : Reading) (h1 : By R R.Y) : R.op (v12 R) (v23 R) = (v114 R) := (exchange h1 (m10 R) (m6 R) (by decide) (adjust R.op (r112 R) rfl rfl rfl) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m114 R) (m1 R))
private theorem r275 (R : Reading) (h1 : By R R.Y) : R.op (v12 R) (v22 R) = (v115 R) := (exchange h1 (m10 R) (m7 R) (by decide) (adjust R.op (r113 R) rfl rfl rfl) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m115 R) (m1 R))
private theorem r276 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v12 R) (v58 R) = (v116 R) := (exchange h1 (m10 R) (m8 R) (by decide) (adjust R.op (r114 R) rfl rfl rfl) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1)))).trans (hold (m116 R) (m1 R))
private theorem r277 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v110 R) (v23 R) = (v117 R) := (exchange h0 (m10 R) (m9 R) (by decide) (adjust R.op (r115 R) rfl rfl rfl) (act (m10 R) (m0 R) (by decide) (r108 R)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m117 R) (m0 R))
private theorem r279 (R : Reading) (h1 : By R R.Y) : R.op (v12 R) (v91 R) = (v118 R) := (exchange h1 (m10 R) (m12 R) (by decide) (adjust R.op (r116 R) rfl rfl rfl) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1))) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))).trans (hold (m118 R) (m1 R))
private theorem r280 (R : Reading) (h0 : By R R.X) : R.op (v110 R) (v103 R) = (v119 R) := (exchange h0 (m10 R) (m13 R) (by decide) (adjust R.op (r117 R) rfl rfl rfl) (act (m10 R) (m0 R) (by decide) (r108 R)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (hold (m119 R) (m0 R))
private theorem r282 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v121 R) (v2 R) = (v13 R) := (exchange h1 (m11 R) (m0 R) (by decide) (adjust R.op (r118 R) rfl rfl (e120 R h0)) (act (m11 R) (m1 R) (by decide) (r119 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (hold (m13 R) (m1 R))
private theorem e143 (R : Reading) (h0 : By R R.X) : (v143 R) = (v121 R) := (((r141 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m11 R) (m1 R) (by decide) (adjust R.op (r119 R) rfl rfl rfl) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0))) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (hold (m121 R) (m0 R))) rfl))
private theorem r283 (R : Reading) (h0 : By R R.X) : R.op (v13 R) (v16 R) = (v122 R) := (exchange h0 (m11 R) (m4 R) (by decide) (adjust R.op (r120 R) rfl rfl rfl) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m122 R) (m0 R))
private theorem r284 (R : Reading) (h0 : By R R.X) : R.op (v13 R) (v17 R) = (v123 R) := (exchange h0 (m11 R) (m5 R) (by decide) (adjust R.op (r121 R) rfl rfl rfl) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m123 R) (m0 R))
private theorem r286 (R : Reading) (h1 : By R R.Y) : R.op (v121 R) (v23 R) = (v124 R) := (exchange h1 (m11 R) (m6 R) (by decide) (adjust R.op (r122 R) rfl rfl rfl) (act (m11 R) (m1 R) (by decide) (r119 R)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m124 R) (m1 R))
private theorem r288 (R : Reading) (h1 : By R R.Y) : R.op (v121 R) (v22 R) = (v125 R) := (exchange h1 (m11 R) (m7 R) (by decide) (adjust R.op (r123 R) rfl rfl rfl) (act (m11 R) (m1 R) (by decide) (r119 R)) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m125 R) (m1 R))
private theorem r290 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v121 R) (v58 R) = (v126 R) := (exchange h1 (m11 R) (m8 R) (by decide) (adjust R.op (r124 R) rfl rfl rfl) (act (m11 R) (m1 R) (by decide) (r119 R)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1)))).trans (hold (m126 R) (m1 R))
private theorem r291 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v13 R) (v23 R) = (v127 R) := (exchange h0 (m11 R) (m9 R) (by decide) (adjust R.op (r125 R) rfl rfl rfl) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m127 R) (m0 R))
private theorem r293 (R : Reading) (h1 : By R R.Y) : R.op (v121 R) (v91 R) = (v128 R) := (exchange h1 (m11 R) (m12 R) (by decide) (adjust R.op (r126 R) rfl rfl rfl) (act (m11 R) (m1 R) (by decide) (r119 R)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))).trans (hold (m128 R) (m1 R))
private theorem r294 (R : Reading) (h0 : By R R.X) : R.op (v13 R) (v103 R) = (v129 R) := (exchange h0 (m11 R) (m13 R) (by decide) (adjust R.op (r127 R) rfl rfl rfl) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0))) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (hold (m129 R) (m0 R))
private theorem r296 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v110 R) (v0 R) = (v134 R) := (act (m110 R) (m0 R) (by decide) (Eq.refl (R.op (v110 R) (v0 R)))).symm.trans ((exchange h0 (m12 R) (m2 R) (by decide) (adjust R.op (r129 R) rfl rfl (e131 R h1)) (hold (m12 R) (m0 R)) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0)))).symm.trans (r132 R))
private theorem r301 (R : Reading) (h1 : By R R.Y) : R.op (v91 R) (v12 R) = (v136 R) := (exchange h1 (m12 R) (m10 R) (by decide) (adjust R.op (r134 R) rfl rfl rfl) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1))) (act (m10 R) (m1 R) (by decide) ((r109 R).trans (e111 R h1)))).trans (hold (m136 R) (m1 R))
private theorem r303 (R : Reading) (h1 : By R R.Y) : R.op (v91 R) (v121 R) = (v137 R) := (exchange h1 (m12 R) (m11 R) (by decide) (adjust R.op (r135 R) rfl rfl rfl) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1))) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (hold (m137 R) (m1 R))
private theorem r305 (R : Reading) (h1 : By R R.Y) : R.op (v91 R) (v163 R) = (v140 R) := (exchange h1 (m12 R) (m15 R) (by decide) (adjust R.op (r138 R) rfl rfl rfl) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1))) (act (m15 R) (m1 R) (by decide) (r161 R))).trans (hold (m140 R) (m1 R))
private theorem r310 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v121 R) (v1 R) = (v144 R) := (act (m121 R) (m1 R) (by decide) (Eq.refl (R.op (v121 R) (v1 R)))).symm.trans ((exchange h1 (m13 R) (m3 R) (by decide) (adjust R.op (r141 R) rfl rfl (e143 R h0)) (hold (m13 R) (m1 R)) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1)))).symm.trans (r142 R))
private theorem r312 (R : Reading) (h0 : By R R.X) : R.op (v103 R) (v110 R) = (v147 R) := (exchange h0 (m13 R) (m10 R) (by decide) (adjust R.op (r145 R) rfl rfl rfl) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0))) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (hold (m147 R) (m0 R))
private theorem r314 (R : Reading) (h0 : By R R.X) : R.op (v103 R) (v13 R) = (v148 R) := (exchange h0 (m13 R) (m11 R) (by decide) (adjust R.op (r146 R) rfl rfl rfl) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0))) (act (m11 R) (m0 R) (by decide) ((r118 R).trans (e120 R h0)))).trans (hold (m148 R) (m0 R))
private theorem r315 (R : Reading) (h0 : By R R.X) : R.op (v103 R) (v152 R) = (v150 R) := (exchange h0 (m13 R) (m14 R) (by decide) (adjust R.op (r148 R) rfl rfl rfl) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0))) (act (m14 R) (m0 R) (by decide) (r150 R))).trans (hold (m150 R) (m0 R))
private theorem r319 (R : Reading) (h0 : By R R.X) : R.op (v152 R) (v16 R) = (v154 R) := (exchange h0 (m14 R) (m4 R) (by decide) (adjust R.op (r152 R) rfl rfl rfl) (act (m14 R) (m0 R) (by decide) (r150 R)) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m154 R) (m0 R))
private theorem r320 (R : Reading) (h0 : By R R.X) : R.op (v152 R) (v17 R) = (v155 R) := (exchange h0 (m14 R) (m5 R) (by decide) (adjust R.op (r153 R) rfl rfl rfl) (act (m14 R) (m0 R) (by decide) (r150 R)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m155 R) (m0 R))
private theorem r321 (R : Reading) (h1 : By R R.Y) : R.op (v35 R) (v23 R) = (v156 R) := (exchange h1 (m14 R) (m6 R) (by decide) (adjust R.op (r154 R) rfl rfl rfl) (act (m14 R) (m1 R) (by decide) ((r151 R).trans (e153 R h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m156 R) (m1 R))
private theorem r323 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v35 R) (v58 R) = (v158 R) := (exchange h1 (m14 R) (m8 R) (by decide) (adjust R.op (r156 R) rfl rfl rfl) (act (m14 R) (m1 R) (by decide) ((r151 R).trans (e153 R h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans (e88 R h0 h1)))).trans (hold (m158 R) (m1 R))
private theorem r326 (R : Reading) (h0 : By R R.X) : R.op (v152 R) (v103 R) = (v161 R) := (exchange h0 (m14 R) (m13 R) (by decide) (adjust R.op (r159 R) rfl rfl rfl) (act (m14 R) (m0 R) (by decide) (r150 R)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))).trans (hold (m161 R) (m0 R))
private theorem r330 (R : Reading) (h0 : By R R.X) : R.op (v42 R) (v17 R) = (v165 R) := (exchange h0 (m15 R) (m5 R) (by decide) (adjust R.op (r163 R) rfl rfl rfl) (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m165 R) (m0 R))
private theorem r331 (R : Reading) (h1 : By R R.Y) : R.op (v163 R) (v23 R) = (v166 R) := (exchange h1 (m15 R) (m6 R) (by decide) (adjust R.op (r164 R) rfl rfl rfl) (act (m15 R) (m1 R) (by decide) (r161 R)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m166 R) (m1 R))
private theorem r332 (R : Reading) (h1 : By R R.Y) : R.op (v163 R) (v22 R) = (v167 R) := (exchange h1 (m15 R) (m7 R) (by decide) (adjust R.op (r165 R) rfl rfl rfl) (act (m15 R) (m1 R) (by decide) (r161 R)) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m167 R) (m1 R))
private theorem r334 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v42 R) (v23 R) = (v169 R) := (exchange h0 (m15 R) (m9 R) (by decide) (adjust R.op (r167 R) rfl rfl rfl) (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m169 R) (m0 R))
private theorem r335 (R : Reading) (h1 : By R R.Y) : R.op (v163 R) (v91 R) = (v170 R) := (exchange h1 (m15 R) (m12 R) (by decide) (adjust R.op (r168 R) rfl rfl rfl) (act (m15 R) (m1 R) (by decide) (r161 R)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))).trans (hold (m170 R) (m1 R))
private theorem e30 (R : Reading) (h1 : By R R.Y) : (v30 R) = (v5 R) := (((r28 R).trans rfl).symm.trans (Eq.trans (adjust R.op (r170 R h1) rfl (e36 R h1) rfl) rfl))
private theorem e58 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v58 R) = (v17 R) := (((r53 R).trans (e55 R h0)).symm.trans (Eq.trans (adjust R.op (r191 R h0) (e30 R h1) rfl rfl) rfl)).symm
private theorem r337 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v8 R) (v17 R) = (v4 R) := adjust R.op (r195 R h1) rfl ((e88 R h0 h1).trans (e58 R h0 h1)) rfl
private theorem r338 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v5 R) (v23 R) = (v33 R) := adjust R.op (r196 R h0) rfl (e99 R h0 h1) rfl
private theorem e100 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v100 R) = (v7 R) := (((r262 R h0 h1).trans rfl).symm.trans (Eq.trans (adjust R.op (r209 R h0) rfl (e99 R h0 h1) rfl) rfl))
private theorem r339 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v0 R) = (v90 R) := adjust R.op (r246 R h0 h1) (e58 R h0 h1) rfl rfl
private theorem r341 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v6 R) = (v90 R) := adjust R.op (r249 R h0 h1) (e58 R h0 h1) rfl rfl
private theorem e29 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v29 R) = (v8 R) := (((r223 R h0).trans rfl).symm.trans (Eq.trans (adjust R.op (r252 R h0 h1) (e58 R h0 h1) rfl rfl) rfl)).symm
private theorem r342 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v12 R) = (v94 R) := adjust R.op (r253 R h0 h1) (e58 R h0 h1) rfl rfl
private theorem r344 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v35 R) = (v97 R) := adjust R.op (r256 R h0 h1) (e58 R h0 h1) rfl rfl
private theorem r346 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v12 R) (v17 R) = (v116 R) := adjust R.op (r276 R h0 h1) rfl (e58 R h0 h1) rfl
private theorem r352 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v0 R) (v110 R) = (v63 R) := (exchange h0 (m0 R) (m10 R) (by decide) (adjust R.op (r16 R) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m10 R) (m0 R) (by decide) (r108 R))).trans (act (m18 R) (m0 R) (by decide) (r198 R h0 h1))
private theorem r354 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v1 R) (v121 R) = (v74 R) := (exchange h1 (m1 R) (m11 R) (by decide) (adjust R.op (r23 R) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m11 R) (m1 R) (by decide) (r119 R))).trans (act (m25 R) (m1 R) (by decide) (r213 R h0 h1))
private theorem r356 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v4 R) (v17 R) = (v33 R) := (exchange h1 (m4 R) (m8 R) (by decide) (adjust R.op (r47 R) rfl rfl (e49 R h0 h1)) (hold (m4 R) (m1 R)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))).trans (act (m17 R) (m1 R) (by decide) (r178 R h1))
private theorem r358 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v22 R) (v1 R) = (v6 R) := (act (m22 R) (m1 R) (by decide) (Eq.refl (R.op (v22 R) (v1 R)))).symm.trans ((exchange h1 (m6 R) (m9 R) (by decide) (adjust R.op (r69 R) rfl rfl (e71 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (hold (m9 R) (m1 R))).symm.trans (r261 R h0 h1))
private theorem r360 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v7 R) (v23 R) = (v40 R) := (exchange h0 (m7 R) (m9 R) (by decide) (adjust R.op (r80 R) rfl rfl (e82 R h0 h1)) (hold (m7 R) (m0 R)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (act (m23 R) (m0 R) (by decide) (r184 R h0))
private theorem e90 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v90 R) = (v4 R) := (((r337 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m8 R) (m5 R) (by decide) (adjust R.op (r90 R) rfl rfl ((e92 R h0 h1).trans (e49 R h0 h1))) (hold (m8 R) (m0 R)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (act (m17 R) (m0 R) (by decide) (r339 R h0 h1))) rfl)).symm
private theorem e134 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v134 R) = (v16 R) := (((r14 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m0 R) (m16 R) (by decide) (adjust R.op (r171 R h0) rfl rfl rfl) (hold (m0 R) (m0 R)) (act (m16 R) (m0 R) (by decide) ((r251 R h0 h1).trans (e30 R h1)))).trans (act (m110 R) (m0 R) (by decide) (r296 R h0 h1))) rfl)).symm
private theorem e110 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v110 R) = (v4 R) := (((r30 R).trans (e32 R h1)).symm.trans (Eq.trans ((exchange h1 (m0 R) (m16 R) (by decide) (adjust R.op (r171 R h0) rfl rfl rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m16 R) (m1 R) (by decide) ((r177 R h1).trans (e29 R h0 h1)))).trans (hold (m110 R) (m1 R))) rfl)).symm
private theorem e121 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v121 R) = (v7 R) := (((r39 R).trans (e41 R h0)).symm.trans (Eq.trans ((exchange h0 (m1 R) (m22 R) (by decide) (adjust R.op (r172 R h1) rfl rfl rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m22 R) (m0 R) (by decide) ((r183 R h0).trans (e39 R h0 h1)))).trans (hold (m121 R) (m0 R))) rfl)).symm
private theorem e144 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v144 R) = (v22 R) := (((r20 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m1 R) (m22 R) (by decide) (adjust R.op (r172 R h1) rfl rfl rfl) (hold (m1 R) (m1 R)) (act (m22 R) (m1 R) (by decide) (r358 R h0 h1))).trans (act (m121 R) (m1 R) (by decide) (r310 R h0 h1))) rfl)).symm
private theorem e33 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v33 R) = (v12 R) := (((r222 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m5 R) (m16 R) (by decide) (adjust R.op (r173 R h0) rfl rfl rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m16 R) (m0 R) (by decide) ((r251 R h0 h1).trans (e30 R h1)))).trans (hold (m12 R) (m0 R))) rfl))
private theorem e91 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v91 R) = (v16 R) := (((r58 R).trans (e60 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m5 R) (m16 R) (by decide) (adjust R.op (r173 R h0) rfl rfl rfl) (hold (m5 R) (m1 R)) (act (m16 R) (m1 R) (by decide) ((r177 R h1).trans (e29 R h0 h1)))).trans (act (m12 R) (m1 R) (by decide) ((r128 R).trans (e130 R h1)))) rfl)).symm
private theorem e103 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v103 R) = (v22 R) := (((r69 R).trans (e71 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m6 R) (m22 R) (by decide) (adjust R.op (r174 R h1) rfl rfl rfl) (hold (m6 R) (m0 R)) (act (m22 R) (m0 R) (by decide) ((r183 R h0).trans (e39 R h0 h1)))).trans (act (m13 R) (m0 R) (by decide) ((r139 R).trans (e141 R h0)))) rfl)).symm
private theorem e40 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v40 R) = (v13 R) := (((r231 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m6 R) (m22 R) (by decide) (adjust R.op (r174 R h1) rfl rfl rfl) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m22 R) (m1 R) (by decide) (r358 R h0 h1))).trans (hold (m13 R) (m1 R))) rfl))
private theorem e152 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v152 R) = (v5 R) := (((r28 R).trans (e30 R h1)).symm.trans (Eq.trans ((exchange h1 (m0 R) (m22 R) (by decide) (adjust R.op (r175 R h0) rfl (e103 R h0 h1) rfl) (act (m0 R) (m1 R) (by decide) (r0 R)) (act (m22 R) (m1 R) (by decide) (r358 R h0 h1))).trans (hold (m152 R) (m1 R))) rfl)).symm
private theorem e163 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v163 R) = (v6 R) := (((r36 R).trans (e38 R h0)).symm.trans (Eq.trans ((exchange h0 (m1 R) (m16 R) (by decide) (adjust R.op (r176 R h1) rfl (e91 R h0 h1) rfl) (act (m1 R) (m0 R) (by decide) (r4 R)) (act (m16 R) (m0 R) (by decide) ((r251 R h0 h1).trans (e30 R h1)))).trans (hold (m163 R) (m0 R))) rfl)).symm
private theorem e46 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v46 R) = (v12 R) := (((r44 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m17 R) (m1 R) (by decide) (adjust R.op (r178 R h1) rfl rfl (e33 R h0 h1)) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (hold (m12 R) (m0 R))) rfl))
private theorem e59 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v59 R) = (v14 R) := (((r57 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m2 R) (m7 R) (by decide) (adjust R.op (r180 R h1) rfl (e121 R h0 h1) rfl) (act (m2 R) (m0 R) (by decide) ((r26 R).trans (e28 R h0))) (hold (m7 R) (m0 R))).trans (act (m19 R) (m0 R) (by decide) (r179 R h0))) rfl))
private theorem e31 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v31 R) = (v19 R) := (((r194 R h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m2 R) (m7 R) (by decide) (adjust R.op (r180 R h1) rfl (e121 R h0 h1) rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m7 R) (m1 R) (by decide) ((r75 R).trans (e77 R h1)))).trans (hold (m19 R) (m1 R))) rfl))
private theorem e21 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v21 R) = (v5 R) := (((r192 R h1).trans (e30 R h1)).symm.trans (Eq.trans ((exchange h1 (m2 R) (m6 R) (by decide) (adjust R.op (r182 R h1) rfl (e163 R h0 h1) rfl) (act (m2 R) (m1 R) (by decide) (r8 R)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m21 R) (m1 R))) rfl)).symm
private theorem e78 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v78 R) = (v13 R) := (((r76 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m0 R) (by decide) (adjust R.op (r184 R h0) rfl rfl (e40 R h0 h1)) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (hold (m13 R) (m1 R))) rfl))
private theorem e37 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v37 R) = (v24 R) := (((r202 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m3 R) (m4 R) (by decide) (adjust R.op (r185 R h0) rfl (e110 R h0 h1) rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m4 R) (m0 R) (by decide) ((r42 R).trans (e44 R h0)))).trans (hold (m24 R) (m0 R))) rfl))
private theorem e69 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v69 R) = (v15 R) := (((r67 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m3 R) (m4 R) (by decide) (adjust R.op (r185 R h0) rfl (e110 R h0 h1) rfl) (act (m3 R) (m1 R) (by decide) ((r34 R).trans (e36 R h1))) (hold (m4 R) (m1 R))).trans (act (m24 R) (m1 R) (by decide) (r186 R h1))) rfl))
private theorem e26 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v26 R) = (v6 R) := (((r204 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m3 R) (m5 R) (by decide) (adjust R.op (r187 R h0) rfl (e152 R h0 h1) rfl) (act (m3 R) (m0 R) (by decide) (r10 R)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m26 R) (m0 R))) rfl)).symm
private theorem r375 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v4 R) = (v8 R) := (exchange h0 (m5 R) (m17 R) (by decide) (adjust R.op (r189 R h0) rfl rfl (e29 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m8 R) (m0 R))
private theorem e63 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v63 R) = (v17 R) := (((r61 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m5 R) (m17 R) (by decide) (adjust R.op (r189 R h0) rfl rfl (e29 R h0 h1)) (hold (m5 R) (m1 R)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))) rfl))
private theorem e96 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v96 R) = (v17 R) := (((r94 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m8 R) (m23 R) (by decide) (adjust R.op (r192 R h1) rfl rfl (e30 R h1)) (hold (m8 R) (m0 R)) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))) rfl))
private theorem r376 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v17 R) (v7 R) = (v5 R) := (exchange h1 (m8 R) (m23 R) (by decide) (adjust R.op (r192 R h1) rfl rfl (e30 R h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m5 R) (m1 R))
private theorem e16 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v16 R) = (v14 R) := (((r91 R).trans (e93 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m8 R) (m22 R) (by decide) (adjust R.op (r194 R h1) rfl rfl (e31 R h0 h1)) (hold (m8 R) (m0 R)) (act (m22 R) (m0 R) (by decide) ((r183 R h0).trans (e39 R h0 h1)))).trans (act (m19 R) (m0 R) (by decide) (r179 R h0))) rfl))
private theorem e19 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v19 R) = (v4 R) := (((r341 R h0 h1).trans (e90 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m8 R) (m22 R) (by decide) (adjust R.op (r194 R h1) rfl rfl (e31 R h0 h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m22 R) (m1 R) (by decide) (r358 R h0 h1))).trans (hold (m19 R) (m1 R))) rfl)).symm
private theorem e94 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v94 R) = (v4 R) := (((r342 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m8 R) (m17 R) (by decide) (adjust R.op (r195 R h1) rfl ((e88 R h0 h1).trans (e58 R h0 h1)) rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (hold (m4 R) (m1 R))) rfl))
private theorem e62 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v62 R) = (v12 R) := (((r227 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m5 R) (m23 R) (by decide) (adjust R.op (r196 R h0) rfl (e99 R h0 h1) (e33 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (hold (m12 R) (m0 R))) rfl))
private theorem e132 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v132 R) = (v5 R) := (((r130 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m12 R) (m1 R) (by decide) (adjust R.op (r197 R h1) (e33 R h0 h1) rfl ((e93 R h0 h1).trans (e16 R h0 h1))) (hold (m12 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1)))) rfl))
private theorem e97 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v97 R) = (v18 R) := (((r344 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m8 R) (m14 R) (by decide) (adjust R.op (r199 R h1) rfl ((e91 R h0 h1).trans (e16 R h0 h1)) rfl) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans (e153 R h1)))).trans (hold (m18 R) (m1 R))) rfl))
private theorem e35 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v35 R) = (v8 R) := (((r223 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m5 R) (m22 R) (by decide) (adjust R.op (r200 R h0) rfl (e103 R h0 h1) rfl) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m22 R) (m0 R) (by decide) ((r183 R h0).trans (e39 R h0 h1)))).trans (hold (m35 R) (m0 R))) rfl)).symm
private theorem e24 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v24 R) = (v7 R) := (((r259 R h0 h1).trans (e100 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m9 R) (m14 R) (by decide) (adjust R.op (r202 R h0) rfl (e16 R h0 h1) (e37 R h0 h1)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1)))).trans (hold (m24 R) (m0 R))) rfl)).symm
private theorem e22 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v22 R) = (v15 R) := (((r102 R).trans (e104 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m9 R) (m14 R) (by decide) (adjust R.op (r202 R h0) rfl (e16 R h0 h1) (e37 R h0 h1)) (hold (m9 R) (m1 R)) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1))))).trans (act (m24 R) (m1 R) (by decide) (r186 R h1))) rfl))
private theorem e42 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v42 R) = (v9 R) := (((r77 R).trans ((e79 R h0 h1).trans (e39 R h0 h1))).symm.trans (Eq.trans ((exchange h0 (m7 R) (m1 R) (by decide) (adjust R.op (r203 R h1) ((e37 R h0 h1).trans (e24 R h0 h1)) rfl (e69 R h0 h1)) (hold (m7 R) (m0 R)) (act (m1 R) (m0 R) (by decide) (r4 R))).trans (act (m15 R) (m0 R) (by decide) ((r160 R).trans (e162 R h0)))) rfl)).symm
private theorem r378 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v4 R) = (v6 R) := (exchange h0 (m9 R) (m17 R) (by decide) (adjust R.op (r204 R h0) rfl rfl rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m6 R) (m0 R))
private theorem e107 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v107 R) = (v23 R) := (((r105 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m9 R) (m17 R) (by decide) (adjust R.op (r204 R h0) rfl rfl rfl) (hold (m9 R) (m1 R)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))) rfl))
private theorem e74 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v74 R) = (v23 R) := (((r72 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m6 R) (m23 R) (by decide) (adjust R.op (r206 R h1) rfl rfl (e39 R h0 h1)) (hold (m6 R) (m0 R)) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))) rfl))
private theorem r379 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v23 R) (v7 R) = (v9 R) := (exchange h1 (m6 R) (m23 R) (by decide) (adjust R.op (r206 R h1) rfl rfl (e39 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m9 R) (m1 R))
private theorem e142 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v142 R) = (v6 R) := (((r140 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m13 R) (m0 R) (by decide) (adjust R.op (r207 R h0) (e40 R h0 h1) rfl ((e104 R h0 h1).trans (e22 R h0 h1))) (hold (m13 R) (m1 R)) (act (m0 R) (m1 R) (by decide) (r0 R))).trans (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1)))) rfl))
private theorem e72 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v72 R) = (v13 R) := (((r233 R h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m6 R) (m17 R) (by decide) (adjust R.op (r208 R h1) rfl ((e88 R h0 h1).trans (e58 R h0 h1)) (e40 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (hold (m13 R) (m1 R))) rfl))
private theorem e106 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v106 R) = (v7 R) := (((r265 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m9 R) (m23 R) (by decide) (adjust R.op (r209 R h0) rfl (e99 R h0 h1) rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (hold (m7 R) (m0 R))) rfl))
private theorem e25 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v25 R) = (v6 R) := (((r261 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m9 R) (m15 R) (by decide) (adjust R.op (r212 R h0) rfl ((e103 R h0 h1).trans (e22 R h0 h1)) rfl) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1))))).trans (hold (m25 R) (m0 R))) rfl)).symm
private theorem e64 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v64 R) = (v50 R) := (((r62 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m14 R) (m4 R) (by decide) (adjust R.op (r217 R h0) (e16 R h0 h1) (e110 R h0 h1) rfl) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1))))).trans (hold (m50 R) (m0 R))) rfl))
private theorem e52 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v52 R) = (v14 R) := (((r89 R).trans ((e91 R h0 h1).trans (e16 R h0 h1))).symm.trans (Eq.trans ((exchange h1 (m14 R) (m4 R) (by decide) (adjust R.op (r217 R h0) (e16 R h0 h1) (e110 R h0 h1) rfl) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1)))) (hold (m4 R) (m1 R))).trans (act (m50 R) (m1 R) (by decide) (r218 R h1))) rfl)).symm
private theorem e65 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v65 R) = (v51 R) := (((r63 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m14 R) (m13 R) (by decide) (adjust R.op (r219 R h0) (e16 R h0 h1) rfl rfl) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1))) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1)))))).trans (hold (m51 R) (m0 R))) rfl))
private theorem e53 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v53 R) = (v8 R) := (((r189 R h0).trans (e29 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m14 R) (m5 R) (by decide) (adjust R.op (r220 R h0) (e16 R h0 h1) (e152 R h0 h1) rfl) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m53 R) (m0 R))) rfl)).symm
private theorem e54 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v54 R) = (v12 R) := (((r338 R h0 h1).trans (e33 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m14 R) (m9 R) (by decide) (adjust R.op (r221 R h0) (e16 R h0 h1) (e42 R h0 h1) rfl) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m54 R) (m0 R))) rfl)).symm
private theorem r386 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v4 R) (v23 R) = (v8 R) := (exchange h0 (m17 R) (m9 R) (by decide) (adjust R.op (r223 R h0) rfl rfl rfl) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m8 R) (m0 R))
private theorem e135 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v135 R) = (v17 R) := (((r133 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m9 R) (by decide) (adjust R.op (r223 R h0) rfl rfl rfl) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (hold (m9 R) (m1 R))).trans (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))) rfl))
private theorem e61 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v61 R) = (v8 R) := (((r51 R).trans (e53 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m17 R) (m4 R) (by decide) (adjust R.op (r225 R h0) rfl (e110 R h0 h1) rfl) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1))))).trans (hold (m61 R) (m0 R))) rfl)).symm
private theorem e133 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v133 R) = (v17 R) := (((r131 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m4 R) (by decide) (adjust R.op (r225 R h0) rfl (e110 R h0 h1) rfl) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (hold (m4 R) (m1 R))).trans (act (m61 R) (m1 R) (by decide) ((r226 R h1).trans (e63 R h0 h1)))) rfl))
private theorem e138 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v138 R) = (v14 R) := (((r136 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m13 R) (by decide) (adjust R.op (r227 R h0) rfl rfl (e62 R h0 h1)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (hold (m13 R) (m1 R))).trans (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1)))))) rfl))
private theorem e50 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v50 R) = (v12 R) := (((r356 R h0 h1).trans (e33 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m17 R) (m5 R) (by decide) (adjust R.op (r228 R h0) rfl (e152 R h0 h1) (e64 R h0 h1)) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m50 R) (m0 R))) rfl)).symm
private theorem e51 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v51 R) = (v8 R) := (((r386 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m17 R) (m9 R) (by decide) (adjust R.op (r229 R h0) rfl (e42 R h0 h1) (e65 R h0 h1)) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m51 R) (m0 R))) rfl)).symm
private theorem e146 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v146 R) = (v23 R) := (((r144 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m8 R) (by decide) (adjust R.op (r230 R h1) rfl rfl rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (hold (m8 R) (m0 R))).trans (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))) rfl))
private theorem r387 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : R.op (v7 R) (v17 R) = (v9 R) := (exchange h1 (m23 R) (m8 R) (by decide) (adjust R.op (r230 R h1) rfl rfl rfl) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))).trans (hold (m9 R) (m1 R))
private theorem e149 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v149 R) = (v15 R) := (((r147 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m12 R) (by decide) (adjust R.op (r233 R h1) rfl rfl (e72 R h0 h1)) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (hold (m12 R) (m0 R))).trans (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1)))))) rfl))
private theorem e86 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v86 R) = (v13 R) := (((r84 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m12 R) (by decide) (adjust R.op (r233 R h1) rfl rfl (e72 R h0 h1)) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1)))))).trans (hold (m13 R) (m1 R))) rfl))
private theorem e145 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v145 R) = (v23 R) := (((r143 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m7 R) (by decide) (adjust R.op (r235 R h1) rfl (e121 R h0 h1) rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (hold (m7 R) (m0 R))).trans (act (m73 R) (m0 R) (by decide) ((r234 R h0).trans (e74 R h0 h1)))) rfl))
private theorem e87 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v87 R) = (v73 R) := (((r85 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m7 R) (by decide) (adjust R.op (r235 R h1) rfl (e121 R h0 h1) rfl) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1))))).trans (hold (m73 R) (m1 R))) rfl))
private theorem e75 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v75 R) = (v9 R) := (((r387 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m8 R) (by decide) (adjust R.op (r236 R h1) rfl (e35 R h0 h1) rfl) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))).trans (hold (m75 R) (m1 R))) rfl)).symm
private theorem e76 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v76 R) = (v13 R) := (((r360 R h0 h1).trans (e40 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m23 R) (m6 R) (by decide) (adjust R.op (r237 R h1) rfl (e163 R h0 h1) rfl) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m76 R) (m1 R))) rfl)).symm
private theorem e83 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v83 R) = (v9 R) := (((r73 R).trans (e75 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m15 R) (m12 R) (by decide) (adjust R.op (r241 R h1) (e22 R h0 h1) rfl rfl) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1))) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1)))))).trans (hold (m83 R) (m1 R))) rfl)).symm
private theorem e85 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v85 R) = (v15 R) := (((r101 R).trans ((e103 R h0 h1).trans (e22 R h0 h1))).symm.trans (Eq.trans ((exchange h0 (m15 R) (m7 R) (by decide) (adjust R.op (r243 R h1) (e22 R h0 h1) (e121 R h0 h1) rfl) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1)))) (hold (m7 R) (m0 R))).trans (act (m84 R) (m0 R) (by decide) (r242 R h0))) rfl)).symm
private theorem e84 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v84 R) = (v13 R) := (((r74 R).trans (e76 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m15 R) (m7 R) (by decide) (adjust R.op (r243 R h1) (e22 R h0 h1) (e121 R h0 h1) rfl) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1))))).trans (hold (m84 R) (m1 R))) rfl)).symm
private theorem e73 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v73 R) = (v9 R) := (((r206 R h1).trans (e39 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m15 R) (m6 R) (by decide) (adjust R.op (r245 R h1) (e22 R h0 h1) (e163 R h0 h1) (e87 R h0 h1)) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m73 R) (m1 R))) rfl)).symm
private theorem e116 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v116 R) = (v5 R) := (((r346 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m8 R) (by decide) (adjust R.op (r247 R h0 h1) (e58 R h0 h1) rfl rfl) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))).trans (hold (m5 R) (m1 R))) rfl))
private theorem e47 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v47 R) = (v14 R) := (((r45 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m17 R) (m6 R) (by decide) (adjust R.op (r249 R h0 h1) (e58 R h0 h1) rfl (e90 R h0 h1)) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (hold (m6 R) (m0 R))).trans (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1))))) rfl))
private theorem e114 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v114 R) = (v4 R) := (((r274 R h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m6 R) (by decide) (adjust R.op (r249 R h0 h1) (e58 R h0 h1) rfl (e90 R h0 h1)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m4 R) (m1 R))) rfl))
private theorem e139 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v139 R) = (v4 R) := (((r137 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m12 R) (by decide) (adjust R.op (r253 R h0 h1) (e58 R h0 h1) rfl (e94 R h0 h1)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1)))))).trans (hold (m4 R) (m1 R))) rfl))
private theorem e48 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v48 R) = (v17 R) := (((r46 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m17 R) (m7 R) (by decide) (adjust R.op (r255 R h0 h1) (e58 R h0 h1) (e121 R h0 h1) rfl) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1))) (hold (m7 R) (m0 R))).trans (act (m95 R) (m0 R) (by decide) ((r254 R h0).trans (e96 R h0 h1)))) rfl))
private theorem e140 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v140 R) = (v95 R) := (((r138 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m17 R) (m7 R) (by decide) (adjust R.op (r255 R h0 h1) (e58 R h0 h1) (e121 R h0 h1) rfl) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1))))).trans (hold (m95 R) (m1 R))) rfl))
private theorem e18 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v18 R) = (v5 R) := (((r346 R h0 h1).trans (e116 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m17 R) (m8 R) (by decide) (adjust R.op (r256 R h0 h1) (e58 R h0 h1) (e35 R h0 h1) (e97 R h0 h1)) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1))))).trans (hold (m18 R) (m1 R))) rfl)).symm
private theorem e98 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v98 R) = (v4 R) := (((r274 R h1).trans (e114 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m17 R) (m6 R) (by decide) (adjust R.op (r257 R h0 h1) (e58 R h0 h1) (e163 R h0 h1) rfl) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m98 R) (m1 R))) rfl)).symm
private theorem e123 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v123 R) = (v7 R) := (((r284 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m5 R) (by decide) (adjust R.op (r259 R h0 h1) rfl rfl (e100 R h0 h1)) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m7 R) (m0 R))) rfl))
private theorem e81 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v81 R) = (v15 R) := (((r79 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m5 R) (by decide) (adjust R.op (r259 R h0 h1) rfl rfl (e100 R h0 h1)) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (hold (m5 R) (m1 R))).trans (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1))))) rfl))
private theorem e127 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v127 R) = (v6 R) := (((r291 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m9 R) (by decide) (adjust R.op (r261 R h0 h1) rfl rfl rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m6 R) (m0 R))) rfl))
private theorem e150 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v150 R) = (v105 R) := (((r148 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m4 R) (by decide) (adjust R.op (r263 R h0 h1) rfl (e110 R h0 h1) rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1))))).trans (hold (m105 R) (m0 R))) rfl))
private theorem e80 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v80 R) = (v23 R) := (((r78 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m23 R) (m4 R) (by decide) (adjust R.op (r263 R h0 h1) rfl (e110 R h0 h1) rfl) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1))) (hold (m4 R) (m1 R))).trans (act (m105 R) (m1 R) (by decide) ((r264 R h1).trans (e107 R h0 h1)))) rfl))
private theorem e151 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v151 R) = (v7 R) := (((r149 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m23 R) (m13 R) (by decide) (adjust R.op (r265 R h0 h1) rfl rfl (e106 R h0 h1)) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1)))))).trans (hold (m7 R) (m0 R))) rfl))
private theorem e108 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v108 R) = (v7 R) := (((r284 R h0).trans (e123 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m23 R) (m5 R) (by decide) (adjust R.op (r267 R h0 h1) rfl (e152 R h0 h1) rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m108 R) (m0 R))) rfl)).symm
private theorem e109 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v109 R) = (v6 R) := (((r291 R h0 h1).trans (e127 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m23 R) (m9 R) (by decide) (adjust R.op (r268 R h0 h1) rfl (e42 R h0 h1) rfl) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1))) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1)))).trans (hold (m109 R) (m0 R))) rfl)).symm
private theorem e159 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v159 R) = (v12 R) := (((r157 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m4 R) (m3 R) (by decide) (adjust R.op (r269 R h0 h1) (e110 R h0 h1) rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))) (act (m3 R) (m0 R) (by decide) (r10 R))).trans (hold (m12 R) (m0 R))) rfl))
private theorem e155 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v155 R) = (v112 R) := (((r153 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m4 R) (m14 R) (by decide) (adjust R.op (r270 R h0) (e110 R h0 h1) (e16 R h0 h1) rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1)))).trans (hold (m112 R) (m0 R))) rfl))
private theorem e154 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v154 R) = (v113 R) := (((r152 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m4 R) (m17 R) (by decide) (adjust R.op (r272 R h0) (e110 R h0 h1) rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m113 R) (m0 R))) rfl))
private theorem e157 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v157 R) = (v4 R) := (((r155 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m12 R) (m23 R) (by decide) (adjust R.op (r274 R h1) rfl rfl (e114 R h0 h1)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1))))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m4 R) (m1 R))) rfl))
private theorem e156 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v156 R) = (v115 R) := (((r154 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m12 R) (m15 R) (by decide) (adjust R.op (r275 R h1) rfl (e22 R h0 h1) rfl) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1))))) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1)))).trans (hold (m115 R) (m1 R))) rfl))
private theorem e160 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v160 R) = (v5 R) := (((r158 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m12 R) (m17 R) (by decide) (adjust R.op (r276 R h0 h1) rfl (e58 R h0 h1) (e116 R h0 h1)) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1))))) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (hold (m5 R) (m1 R))) rfl))
private theorem e161 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v161 R) = (v117 R) := (((r159 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m4 R) (m23 R) (by decide) (adjust R.op (r277 R h0 h1) (e110 R h0 h1) rfl rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (hold (m117 R) (m0 R))) rfl))
private theorem e158 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v158 R) = (v118 R) := (((r156 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m12 R) (m14 R) (by decide) (adjust R.op (r279 R h1) rfl ((e91 R h0 h1).trans (e16 R h0 h1)) rfl) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1))))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1))))).trans (hold (m118 R) (m1 R))) rfl))
private theorem e119 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v119 R) = (v12 R) := (((r157 R).trans (e159 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m4 R) (m15 R) (by decide) (adjust R.op (r280 R h0) (e110 R h0 h1) ((e103 R h0 h1).trans (e22 R h0 h1)) rfl) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1))))).trans (hold (m119 R) (m0 R))) rfl)).symm
private theorem e168 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v168 R) = (v13 R) := (((r166 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m7 R) (m2 R) (by decide) (adjust R.op (r282 R h0 h1) (e121 R h0 h1) rfl rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))) (act (m2 R) (m1 R) (by decide) (r8 R))).trans (hold (m13 R) (m1 R))) rfl))
private theorem e165 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v165 R) = (v122 R) := (((r163 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m13 R) (m14 R) (by decide) (adjust R.op (r283 R h0) rfl (e16 R h0 h1) rfl) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1))))) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1)))).trans (hold (m122 R) (m0 R))) rfl))
private theorem e164 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v164 R) = (v7 R) := (((r162 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m13 R) (m17 R) (by decide) (adjust R.op (r284 R h0) rfl rfl (e123 R h0 h1)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1))))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m7 R) (m0 R))) rfl))
private theorem e167 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v167 R) = (v124 R) := (((r165 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m7 R) (m23 R) (by decide) (adjust R.op (r286 R h1) (e121 R h0 h1) rfl rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m124 R) (m1 R))) rfl))
private theorem e166 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v166 R) = (v125 R) := (((r164 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m7 R) (m15 R) (by decide) (adjust R.op (r288 R h1) (e121 R h0 h1) (e22 R h0 h1) rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1)))).trans (hold (m125 R) (m1 R))) rfl))
private theorem e170 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v170 R) = (v126 R) := (((r168 R).trans rfl).symm.trans (Eq.trans ((exchange h1 (m7 R) (m17 R) (by decide) (adjust R.op (r290 R h0 h1) (e121 R h0 h1) (e58 R h0 h1) rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (hold (m126 R) (m1 R))) rfl))
private theorem e171 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v171 R) = (v6 R) := (((r169 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m13 R) (m23 R) (by decide) (adjust R.op (r291 R h0 h1) rfl rfl (e127 R h0 h1)) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1))))) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (hold (m6 R) (m0 R))) rfl))
private theorem e128 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v128 R) = (v13 R) := (((r166 R).trans (e168 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m7 R) (m14 R) (by decide) (adjust R.op (r293 R h1) (e121 R h0 h1) ((e91 R h0 h1).trans (e16 R h0 h1)) rfl) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1))))).trans (hold (m128 R) (m1 R))) rfl)).symm
private theorem e169 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v169 R) = (v129 R) := (((r167 R).trans rfl).symm.trans (Eq.trans ((exchange h0 (m13 R) (m15 R) (by decide) (adjust R.op (r294 R h0) rfl ((e103 R h0 h1).trans (e22 R h0 h1)) rfl) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1))))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1))))).trans (hold (m129 R) (m0 R))) rfl))
private theorem e136 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v136 R) = (v5 R) := (((r95 R).trans ((e97 R h0 h1).trans (e18 R h0 h1))).symm.trans (Eq.trans ((exchange h1 (m14 R) (m12 R) (by decide) (adjust R.op (r301 R h1) ((e91 R h0 h1).trans (e16 R h0 h1)) rfl rfl) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1)))) (act (m12 R) (m1 R) (by decide) ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1)))))).trans (hold (m136 R) (m1 R))) rfl)).symm
private theorem e137 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v137 R) = (v4 R) := (((r96 R).trans (e98 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m14 R) (m7 R) (by decide) (adjust R.op (r303 R h1) ((e91 R h0 h1).trans (e16 R h0 h1)) (e121 R h0 h1) rfl) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1)))) (act (m7 R) (m1 R) (by decide) ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1))))).trans (hold (m137 R) (m1 R))) rfl)).symm
private theorem e95 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v95 R) = (v5 R) := (((r192 R h1).trans (e30 R h1)).symm.trans (Eq.trans ((exchange h1 (m14 R) (m6 R) (by decide) (adjust R.op (r305 R h1) ((e91 R h0 h1).trans (e16 R h0 h1)) (e163 R h0 h1) (e140 R h0 h1)) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1)))) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1)))).trans (hold (m95 R) (m1 R))) rfl)).symm
private theorem e147 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v147 R) = (v7 R) := (((r106 R).trans (e108 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m15 R) (m4 R) (by decide) (adjust R.op (r312 R h0) ((e103 R h0 h1).trans (e22 R h0 h1)) (e110 R h0 h1) rfl) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1)))) (act (m4 R) (m0 R) (by decide) ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1))))).trans (hold (m147 R) (m0 R))) rfl)).symm
private theorem e148 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v148 R) = (v6 R) := (((r107 R).trans (e109 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m15 R) (m13 R) (by decide) (adjust R.op (r314 R h0) ((e103 R h0 h1).trans (e22 R h0 h1)) rfl rfl) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1)))) (act (m13 R) (m0 R) (by decide) ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1)))))).trans (hold (m148 R) (m0 R))) rfl)).symm
private theorem e105 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v105 R) = (v6 R) := (((r204 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m15 R) (m5 R) (by decide) (adjust R.op (r315 R h0) ((e103 R h0 h1).trans (e22 R h0 h1)) (e152 R h0 h1) (e150 R h0 h1)) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1)))) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0)))).trans (hold (m105 R) (m0 R))) rfl)).symm
private theorem e113 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v113 R) = (v12 R) := (((r222 R h0 h1).trans (e33 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m5 R) (m14 R) (by decide) (adjust R.op (r319 R h0) (e152 R h0 h1) (e16 R h0 h1) (e154 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m14 R) (m0 R) (by decide) ((r150 R).trans (e152 R h0 h1)))).trans (hold (m113 R) (m0 R))) rfl)).symm
private theorem e112 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v112 R) = (v8 R) := (((r375 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m5 R) (m17 R) (by decide) (adjust R.op (r320 R h0) (e152 R h0 h1) rfl (e155 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m112 R) (m0 R))) rfl)).symm
private theorem e115 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v115 R) = (v5 R) := (((r376 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m8 R) (m23 R) (by decide) (adjust R.op (r321 R h1) (e35 R h0 h1) rfl (e156 R h0 h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m115 R) (m1 R))) rfl)).symm
private theorem e118 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v118 R) = (v4 R) := (((r342 R h0 h1).trans (e94 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m8 R) (m17 R) (by decide) (adjust R.op (r323 R h0 h1) (e35 R h0 h1) (e58 R h0 h1) (e158 R h0 h1)) (act (m8 R) (m1 R) (by decide) ((r86 R).trans ((e88 R h0 h1).trans (e58 R h0 h1)))) (act (m17 R) (m1 R) (by decide) ((r178 R h1).trans (e33 R h0 h1)))).trans (hold (m118 R) (m1 R))) rfl)).symm
private theorem e117 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v117 R) = (v8 R) := (((r223 R h0).trans rfl).symm.trans (Eq.trans ((exchange h0 (m5 R) (m15 R) (by decide) (adjust R.op (r326 R h0) (e152 R h0 h1) ((e103 R h0 h1).trans (e22 R h0 h1)) (e161 R h0 h1)) (act (m5 R) (m0 R) (by decide) ((r53 R).trans (e55 R h0))) (act (m15 R) (m0 R) (by decide) ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1))))).trans (hold (m117 R) (m0 R))) rfl)).symm
private theorem e122 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v122 R) = (v6 R) := (((r378 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h0 (m9 R) (m17 R) (by decide) (adjust R.op (r330 R h0) (e42 R h0 h1) rfl (e165 R h0 h1)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m17 R) (m0 R) (by decide) ((r339 R h0 h1).trans (e90 R h0 h1)))).trans (hold (m122 R) (m0 R))) rfl)).symm
private theorem e125 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v125 R) = (v9 R) := (((r379 R h0 h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m6 R) (m23 R) (by decide) (adjust R.op (r331 R h1) (e163 R h0 h1) rfl (e166 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m23 R) (m1 R) (by decide) ((r258 R h0 h1).trans (e100 R h0 h1)))).trans (hold (m125 R) (m1 R))) rfl)).symm
private theorem e124 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v124 R) = (v13 R) := (((r231 R h0 h1).trans (e40 R h0 h1)).symm.trans (Eq.trans ((exchange h1 (m6 R) (m15 R) (by decide) (adjust R.op (r332 R h1) (e163 R h0 h1) (e22 R h0 h1) (e167 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m15 R) (m1 R) (by decide) ((r161 R).trans (e163 R h0 h1)))).trans (hold (m124 R) (m1 R))) rfl)).symm
private theorem e129 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v129 R) = (v7 R) := (((r265 R h0 h1).trans (e106 R h0 h1)).symm.trans (Eq.trans ((exchange h0 (m9 R) (m23 R) (by decide) (adjust R.op (r334 R h0 h1) (e42 R h0 h1) rfl (e169 R h0 h1)) (act (m9 R) (m0 R) (by decide) ((r97 R).trans (e99 R h0 h1))) (act (m23 R) (m0 R) (by decide) ((r184 R h0).trans (e40 R h0 h1)))).trans (hold (m129 R) (m0 R))) rfl)).symm
private theorem e126 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v126 R) = (v9 R) := (((r230 R h1).trans rfl).symm.trans (Eq.trans ((exchange h1 (m6 R) (m14 R) (by decide) (adjust R.op (r335 R h1) (e163 R h0 h1) ((e91 R h0 h1).trans (e16 R h0 h1)) (e170 R h0 h1)) (act (m6 R) (m1 R) (by decide) ((r64 R).trans (e66 R h1))) (act (m14 R) (m1 R) (by decide) ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1))))).trans (hold (m126 R) (m1 R))) rfl)).symm
private theorem e20 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v20 R) = (v4 R) := (((r18 R).trans rfl).symm.trans (Eq.trans (adjust R.op (r171 R h0) rfl (e16 R h0 h1) (e110 R h0 h1)) rfl))
private theorem e27 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v27 R) = (v7 R) := (((r25 R).trans rfl).symm.trans (Eq.trans (adjust R.op (r172 R h1) rfl (e22 R h0 h1) (e121 R h0 h1)) rfl))
private theorem e17 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v17 R) = (v10 R) := (((r3 R).trans rfl).symm.trans (Eq.trans (adjust R.op (r352 R h0 h1) rfl (e110 R h0 h1) (e63 R h0 h1)) rfl)).symm
private theorem e23 (R : Reading) (h0 : By R R.X) (h1 : By R R.Y) : (v23 R) = (v11 R) := (((r7 R).trans rfl).symm.trans (Eq.trans (adjust R.op (r354 R h0 h1) rfl (e121 R h0 h1) (e74 R h0 h1)) rfl)).symm

theorem table {R : Reading} (h0 : By R R.X) (h1 : By R R.Y) :
    ∀ a b : S, read.m a ≠ read.m b →
      R.op (value R a) (value R b) = value R (read.op a b) := by
  intro a b
  cases a <;> (try rename_i i; cases i) <;> cases b <;> (try rename_i j; cases j)
  · exact fun o => (o rfl).elim
  · exact fun _ => (r0 R)
  · exact fun _ => ((r18 R).trans (e20 R h0 h1))
  · exact fun _ => ((r19 R).trans (e21 R h0 h1))
  · exact fun _ => (r3 R)
  · exact fun _ => ((r14 R).trans (e16 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r15 R).trans (e17 R h0 h1))
  · exact fun _ => ((r16 R).trans (e18 R h0 h1))
  · exact fun _ => ((r17 R).trans (e19 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => (r12 R)
  · exact fun _ => (r1 R)
  · exact fun _ => (r2 R)
  · exact fun _ => (r4 R)
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r24 R).trans (e26 R h0 h1))
  · exact fun _ => ((r25 R).trans (e27 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r20 R).trans (e22 R h0 h1))
  · exact fun _ => (r7 R)
  · exact fun _ => ((r21 R).trans (e23 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r22 R).trans (e24 R h0 h1))
  · exact fun _ => ((r23 R).trans (e25 R h0 h1))
  · exact fun _ => (r13 R)
  · exact fun o => (o rfl).elim
  · exact fun _ => (r5 R)
  · exact fun _ => (r6 R)
  · exact fun _ => ((r150 R).trans (e152 R h0 h1))
  · exact fun _ => ((r151 R).trans ((e153 R h1).trans (e35 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r152 R).trans ((e154 R h0 h1).trans (e113 R h0 h1)))
  · exact fun _ => ((r153 R).trans ((e155 R h0 h1).trans (e112 R h0 h1)))
  · exact fun _ => ((r154 R).trans ((e156 R h0 h1).trans (e115 R h0 h1)))
  · exact fun _ => ((r155 R).trans (e157 R h0 h1))
  · exact fun _ => ((r156 R).trans ((e158 R h0 h1).trans (e118 R h0 h1)))
  · exact fun _ => ((r157 R).trans (e159 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r158 R).trans (e160 R h0 h1))
  · exact fun _ => ((r159 R).trans ((e161 R h0 h1).trans (e117 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r160 R).trans ((e162 R h0).trans (e42 R h0 h1)))
  · exact fun _ => ((r161 R).trans (e163 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r162 R).trans (e164 R h0 h1))
  · exact fun _ => ((r163 R).trans ((e165 R h0 h1).trans (e122 R h0 h1)))
  · exact fun _ => ((r164 R).trans ((e166 R h0 h1).trans (e125 R h0 h1)))
  · exact fun _ => ((r165 R).trans ((e167 R h0 h1).trans (e124 R h0 h1)))
  · exact fun _ => ((r166 R).trans (e168 R h0 h1))
  · exact fun _ => ((r167 R).trans ((e169 R h0 h1).trans (e129 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r168 R).trans ((e170 R h0 h1).trans (e126 R h0 h1)))
  · exact fun _ => ((r169 R).trans (e171 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r42 R).trans ((e44 R h0).trans (e16 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r51 R).trans (e53 R h0 h1))
  · exact fun _ => ((r52 R).trans (e54 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r45 R).trans (e47 R h0 h1))
  · exact fun _ => ((r46 R).trans ((e48 R h0 h1).trans (e17 R h0 h1)))
  · exact fun _ => ((r47 R).trans ((e49 R h0 h1).trans (e17 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r48 R).trans (e50 R h0 h1))
  · exact fun _ => ((r49 R).trans (e51 R h0 h1))
  · exact fun _ => ((r50 R).trans (e52 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r43 R).trans ((e45 R h0 h1).trans (e29 R h0 h1)))
  · exact fun _ => ((r44 R).trans (e46 R h0 h1))
  · exact fun _ => ((r53 R).trans ((e55 R h0).trans (e17 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r62 R).trans ((e64 R h0 h1).trans (e50 R h0 h1)))
  · exact fun _ => ((r63 R).trans ((e65 R h0 h1).trans (e51 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r56 R).trans ((e58 R h0 h1).trans (e17 R h0 h1)))
  · exact fun _ => ((r57 R).trans (e59 R h0 h1))
  · exact fun _ => ((r58 R).trans ((e60 R h0 h1).trans (e16 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r59 R).trans (e61 R h0 h1))
  · exact fun _ => ((r60 R).trans (e62 R h0 h1))
  · exact fun _ => ((r61 R).trans ((e63 R h0 h1).trans (e17 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r54 R).trans ((e56 R h0 h1).trans (e33 R h0 h1)))
  · exact fun _ => ((r55 R).trans (e57 R h0))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r64 R).trans ((e66 R h1).trans (e23 R h0 h1)))
  · exact fun _ => ((r73 R).trans (e75 R h0 h1))
  · exact fun _ => ((r74 R).trans (e76 R h0 h1))
  · exact fun _ => ((r67 R).trans (e69 R h0 h1))
  · exact fun _ => ((r68 R).trans ((e70 R h0 h1).trans (e23 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r69 R).trans ((e71 R h0 h1).trans (e22 R h0 h1)))
  · exact fun _ => ((r70 R).trans (e72 R h0 h1))
  · exact fun _ => ((r71 R).trans (e73 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r72 R).trans ((e74 R h0 h1).trans (e23 R h0 h1)))
  · exact fun _ => ((r65 R).trans (e67 R h1))
  · exact fun _ => ((r66 R).trans ((e68 R h0 h1).trans (e40 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r75 R).trans ((e77 R h1).trans (e22 R h0 h1)))
  · exact fun _ => ((r84 R).trans (e86 R h0 h1))
  · exact fun _ => ((r85 R).trans ((e87 R h0 h1).trans (e73 R h0 h1)))
  · exact fun _ => ((r78 R).trans ((e80 R h0 h1).trans (e23 R h0 h1)))
  · exact fun _ => ((r79 R).trans (e81 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r80 R).trans ((e82 R h0 h1).trans (e23 R h0 h1)))
  · exact fun _ => ((r81 R).trans (e83 R h0 h1))
  · exact fun _ => ((r82 R).trans (e84 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r83 R).trans (e85 R h0 h1))
  · exact fun _ => ((r76 R).trans (e78 R h0 h1))
  · exact fun _ => ((r77 R).trans ((e79 R h0 h1).trans (e39 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r86 R).trans ((e88 R h0 h1).trans ((e58 R h0 h1).trans (e17 R h0 h1))))
  · exact fun _ => ((r95 R).trans ((e97 R h0 h1).trans (e18 R h0 h1)))
  · exact fun _ => ((r96 R).trans (e98 R h0 h1))
  · exact fun _ => ((r89 R).trans ((e91 R h0 h1).trans (e16 R h0 h1)))
  · exact fun _ => ((r90 R).trans ((e92 R h0 h1).trans ((e49 R h0 h1).trans (e17 R h0 h1))))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r91 R).trans ((e93 R h0 h1).trans (e16 R h0 h1)))
  · exact fun _ => ((r92 R).trans (e94 R h0 h1))
  · exact fun _ => ((r93 R).trans (e95 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r94 R).trans ((e96 R h0 h1).trans (e17 R h0 h1)))
  · exact fun _ => ((r87 R).trans (e89 R h0 h1))
  · exact fun _ => ((r88 R).trans (e90 R h0 h1))
  · exact fun _ => ((r97 R).trans ((e99 R h0 h1).trans (e23 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r106 R).trans (e108 R h0 h1))
  · exact fun _ => ((r107 R).trans (e109 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r100 R).trans ((e102 R h0 h1).trans ((e82 R h0 h1).trans (e23 R h0 h1))))
  · exact fun _ => ((r101 R).trans ((e103 R h0 h1).trans (e22 R h0 h1)))
  · exact fun _ => ((r102 R).trans ((e104 R h0 h1).trans (e22 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r103 R).trans (e105 R h0 h1))
  · exact fun _ => ((r104 R).trans (e106 R h0 h1))
  · exact fun _ => ((r105 R).trans ((e107 R h0 h1).trans (e23 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r98 R).trans (e100 R h0 h1))
  · exact fun _ => ((r99 R).trans (e101 R h0 h1))
  · exact fun _ => ((r108 R).trans (e110 R h0 h1))
  · exact fun _ => ((r109 R).trans (e111 R h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r110 R).trans (e112 R h0 h1))
  · exact fun _ => ((r111 R).trans (e113 R h0 h1))
  · exact fun _ => ((r112 R).trans (e114 R h0 h1))
  · exact fun _ => ((r113 R).trans (e115 R h0 h1))
  · exact fun _ => ((r114 R).trans (e116 R h0 h1))
  · exact fun _ => ((r115 R).trans (e117 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r116 R).trans (e118 R h0 h1))
  · exact fun _ => ((r117 R).trans (e119 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r118 R).trans (e120 R h0))
  · exact fun _ => ((r119 R).trans (e121 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r120 R).trans (e122 R h0 h1))
  · exact fun _ => ((r121 R).trans (e123 R h0 h1))
  · exact fun _ => ((r122 R).trans (e124 R h0 h1))
  · exact fun _ => ((r123 R).trans (e125 R h0 h1))
  · exact fun _ => ((r124 R).trans (e126 R h0 h1))
  · exact fun _ => ((r125 R).trans (e127 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r126 R).trans (e128 R h0 h1))
  · exact fun _ => ((r127 R).trans (e129 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r128 R).trans ((e130 R h1).trans ((e91 R h0 h1).trans (e16 R h0 h1))))
  · exact fun _ => ((r137 R).trans (e139 R h0 h1))
  · exact fun _ => ((r138 R).trans ((e140 R h0 h1).trans (e95 R h0 h1)))
  · exact fun _ => ((r131 R).trans ((e133 R h0 h1).trans (e17 R h0 h1)))
  · exact fun _ => ((r132 R).trans ((e134 R h0 h1).trans (e16 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r133 R).trans ((e135 R h0 h1).trans (e17 R h0 h1)))
  · exact fun _ => ((r134 R).trans (e136 R h0 h1))
  · exact fun _ => ((r135 R).trans (e137 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r136 R).trans (e138 R h0 h1))
  · exact fun _ => ((r129 R).trans ((e131 R h1).trans (e110 R h0 h1)))
  · exact fun _ => ((r130 R).trans (e132 R h0 h1))
  · exact fun _ => ((r139 R).trans ((e141 R h0).trans ((e103 R h0 h1).trans (e22 R h0 h1))))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r148 R).trans ((e150 R h0 h1).trans (e105 R h0 h1)))
  · exact fun _ => ((r149 R).trans (e151 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r142 R).trans ((e144 R h0 h1).trans (e22 R h0 h1)))
  · exact fun _ => ((r143 R).trans ((e145 R h0 h1).trans (e23 R h0 h1)))
  · exact fun _ => ((r144 R).trans ((e146 R h0 h1).trans (e23 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r145 R).trans (e147 R h0 h1))
  · exact fun _ => ((r146 R).trans (e148 R h0 h1))
  · exact fun _ => ((r147 R).trans (e149 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r140 R).trans (e142 R h0 h1))
  · exact fun _ => ((r141 R).trans ((e143 R h0).trans (e121 R h0 h1)))
  · exact fun _ => ((r26 R).trans (e28 R h0))
  · exact fun _ => (r8 R)
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => (r9 R)
  · exact fun _ => ((r27 R).trans (e29 R h0 h1))
  · exact fun _ => ((r28 R).trans (e30 R h1))
  · exact fun _ => ((r29 R).trans ((e31 R h0 h1).trans (e19 R h0 h1)))
  · exact fun _ => ((r30 R).trans (e32 R h1))
  · exact fun _ => ((r31 R).trans (e33 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r32 R).trans ((e34 R h1).trans (e18 R h0 h1)))
  · exact fun _ => ((r33 R).trans (e35 R h0 h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => (r10 R)
  · exact fun _ => ((r34 R).trans (e36 R h1))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r35 R).trans ((e37 R h0 h1).trans (e24 R h0 h1)))
  · exact fun _ => ((r36 R).trans (e38 R h0))
  · exact fun _ => ((r37 R).trans (e39 R h0 h1))
  · exact fun _ => (r11 R)
  · exact fun _ => ((r38 R).trans (e40 R h0 h1))
  · exact fun _ => ((r39 R).trans (e41 R h0))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim
  · exact fun _ => ((r40 R).trans (e42 R h0 h1))
  · exact fun _ => ((r41 R).trans ((e43 R h0).trans (e25 R h0 h1)))
  · exact fun o => (o rfl).elim
  · exact fun o => (o rfl).elim

#print axioms table
end SeedSteps
