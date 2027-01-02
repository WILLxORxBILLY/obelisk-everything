#!/bin/bash
# the proofs and the program of run 86, parts side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w86" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
sed -i 's/    rw \[← sum_product'"'"', ← univ_product_univ\]; refine sum_subset (subset_univ _) fun p _ hp => by rw \[out p hp\]; simp/    rw [← sum_product'"'"']; exact sum_subset (fun p _ => mem_product.2 ⟨mem_univ _, mem_univ _⟩) fun p _ hp => by rw [out p hp]; simp/' Grain.lean
bash lean1.sh > lean1.out &
(lean -c kg.c grain.lean < /dev/null 2>&1 | grep -A6 error | head -40
 leanc -O3 kg.c -o grain.bin || exit 1
 ulimit -s unlimited
 timeout 60 ./grain.bin count > count.log &
 timeout 60 ./grain.bin law > law.log &
 (timeout 30 ./grain.bin test 3 3 12 30; timeout 40 ./grain.bin test 3 3 16 4) > t3.log &
 (timeout 30 ./grain.bin test 1 20 12 30; timeout 40 ./grain.bin test 1 20 16 4) > t1.log &
 wait) &
wait
cat lean1.out count.log law.log t3.log t1.log
