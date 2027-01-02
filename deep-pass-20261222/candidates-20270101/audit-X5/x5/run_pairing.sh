#!/bin/bash
cd .
cat pairing_jobs.txt | xargs -P 4 -L 1 bash -c 'python3 t08_pairing.py $0 $1 $2 $3 > logs_pairing/$0_n$1_s$3.log 2>&1'
echo ALLDONE > logs_pairing/ALLDONE
